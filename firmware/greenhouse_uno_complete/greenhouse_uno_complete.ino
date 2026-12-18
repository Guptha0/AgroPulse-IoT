/*
 * AgroPulse Arduino Uno Automated Greenhouse & Water-Tank Controller
 * Production Dual-MCU Firmware (Arduino Uno <-> ESP32 Serial2 @ 9600 baud)
 *
 * Pin Map:
 *   A0        -> Capacitive Analog Soil Moisture Sensor (0-1023 -> 0-100%, NO DHT22)
 *   A1        -> Analog Water Tank Level Sensor (0-1023)
 *   D2        -> Optional Physical Push-Button 1 (INPUT_PULLUP -> GND: Toggle Pump 1 Manual)
 *   D3        -> Optional Physical Push-Button 2 (INPUT_PULLUP -> GND: Short = Toggle Pump 2, Hold 1.5s = AUTO)
 *   D7        -> Relay 1: Soil Irrigation Pump (Active-LOW, JD-VCC isolated external supply)
 *   D8        -> Relay 2: Tank Refill Pump (Active-LOW, JD-VCC isolated external supply)
 *   A4 / A5   -> SSD1306 128x64 I2C OLED Display (0x3C)
 *   D10 / D11 -> SoftwareSerial (9600 baud) to ESP32 Serial2 (GPIO17 / GPIO16)
 *                IMPORTANT: Put a 1k/2k voltage divider on Uno TX (D11) -> ESP32 RX2 (GPIO16).
 */

#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>
#include <EEPROM.h>
#include <SoftwareSerial.h>
#include <Wire.h>
#include <avr/wdt.h>
#include <limits.h>
#include <stdlib.h>
#include <string.h>

// Set to 1 if using hardware Serial (D0/D1) instead of SoftwareSerial (D10/D11).
#define USE_HARDWARE_SERIAL 0

// Set to 1 to enable debounced physical override buttons on D2 & D3 (INPUT_PULLUP).
#define ENABLE_PHYSICAL_BUTTONS 1

// Active-LOW relay polarity: HIGH = pump OFF, LOW = pump ON.
#define RELAY_ACTIVE_LOW 1
#if RELAY_ACTIVE_LOW
  #define RELAY_ON_LEVEL  LOW
  #define RELAY_OFF_LEVEL HIGH
#else
  #define RELAY_ON_LEVEL  HIGH
  #define RELAY_OFF_LEVEL LOW
#endif

#if USE_HARDWARE_SERIAL
  #define BT_SERIAL Serial
#else
  SoftwareSerial btSerial(10, 11); // D10=RX (<- ESP32 TX2), D11=TX (-> 1k/2k divider -> ESP32 RX2)
  #define BT_SERIAL btSerial
#endif

// OLED Configuration (I2C 0x3C)
#define OLED_WIDTH    128
#define OLED_HEIGHT   64
#define OLED_RESET    -1
#define OLED_I2C_ADDR 0x3C
Adafruit_SSD1306 display(OLED_WIDTH, OLED_HEIGHT, &Wire, OLED_RESET);
bool oledReady = false;

// Hardware Pins
const uint8_t PIN_SOIL_SENSOR   = A0;
const uint8_t PIN_TANK_SENSOR   = A1;
const uint8_t PIN_BTN_PUMP1     = 2;
const uint8_t PIN_BTN_PUMP2_MOD = 3;
const uint8_t PIN_PUMP1_RELAY   = 7;
const uint8_t PIN_PUMP2_RELAY   = 8;

// Safety Cutoff (hysteresis prevents ADC chatter around 100 from toggling Pump 1)
const int TANK_DRY_RUN_RAW       = 100;
const int TANK_DRY_RUN_CLEAR_RAW = 120;

// Configurable Thresholds & Calibration (defaults match mobile app)
int cfgSoilStartPct = 40;
int cfgSoilStopPct  = 75;
int cfgSoilDryRaw   = 1023;
int cfgSoilWetRaw   = 300;
int cfgTankLowRaw   = 300;
int cfgTankFullRaw  = 600;

// EEPROM Persistence
const uint16_t EEPROM_MAGIC   = 0xA650;
const uint8_t  EEPROM_VERSION = 1;

struct PersistedConfig {
  uint16_t magic;
  uint8_t  version;
  int16_t  soilStartPct;
  int16_t  soilStopPct;
  int16_t  soilDryRaw;
  int16_t  soilWetRaw;
  int16_t  tankLowRaw;
  int16_t  tankFullRaw;
  uint16_t checksum;
};

// Controller Runtime State
bool isManualMode      = false;
bool pump1State        = false;
bool pump2State        = false;
bool dryRunLockLatched = false;
bool forceTelemetryNow = false;

// Debounced Physical Button State (non-blocking)
struct DebouncedButton {
  uint8_t pin;
  bool lastRaw;
  bool stableState;
  unsigned long lastBounceMs;
  unsigned long pressedAtMs;
  bool longHandled;
};

const unsigned long BTN_DEBOUNCE_MS   = 50UL;
const unsigned long BTN_LONG_PRESS_MS = 1500UL;
DebouncedButton btnPump1 = {PIN_BTN_PUMP1, HIGH, HIGH, 0, 0, false};
DebouncedButton btnPump2 = {PIN_BTN_PUMP2_MOD, HIGH, HIGH, 0, 0, false};

// Non-Blocking Rolling ADC Filter (8 samples, sampled every 50 ms)
const uint8_t ADC_WINDOW = 8;
int soilSamples[ADC_WINDOW];
int tankSamples[ADC_WINDOW];
uint8_t sampleIndex = 0;
unsigned long lastSampleMs = 0;
const unsigned long SAMPLE_INTERVAL_MS = 50UL;

// Non-Blocking Serial Line Buffer & 1 Hz Telemetry/OLED Cadence
const uint8_t RX_BUF_SIZE = 84;
char rxBuffer[RX_BUF_SIZE];
uint8_t rxIndex = 0;
bool rxOverflow = false;
unsigned long lastTelemetryMs = 0;
const unsigned long TELEMETRY_INTERVAL_MS = 1000UL;

uint16_t computeConfigChecksum(const PersistedConfig& cfg) {
  uint16_t sum = cfg.magic ^ cfg.version;
  sum ^= (uint16_t)cfg.soilStartPct;
  sum ^= (uint16_t)(((uint16_t)cfg.soilStopPct) << 1);
  sum ^= (uint16_t)cfg.soilDryRaw;
  sum ^= (uint16_t)(((uint16_t)cfg.soilWetRaw) << 1);
  sum ^= (uint16_t)cfg.tankLowRaw;
  sum ^= (uint16_t)(((uint16_t)cfg.tankFullRaw) << 1);
  return sum;
}

void enforceConfigGuardrails() {
  cfgSoilWetRaw = constrain(cfgSoilWetRaw, 0, 973);
  cfgSoilDryRaw = constrain(cfgSoilDryRaw, 50, 1023);
  if (cfgSoilDryRaw < cfgSoilWetRaw + 50) {
    if (cfgSoilWetRaw <= 1023 - 50) {
      cfgSoilDryRaw = cfgSoilWetRaw + 50;
    } else {
      cfgSoilDryRaw = 1023;
      cfgSoilWetRaw = 1023 - 50;
    }
  }

  cfgSoilStartPct = constrain(cfgSoilStartPct, 5, 93);
  cfgSoilStopPct  = constrain(cfgSoilStopPct, 10, 98);
  if (cfgSoilStopPct < cfgSoilStartPct + 5) {
    cfgSoilStopPct = cfgSoilStartPct + 5;
  }

  cfgTankLowRaw  = constrain(cfgTankLowRaw, TANK_DRY_RUN_RAW + 1, 973);
  cfgTankFullRaw = constrain(cfgTankFullRaw, TANK_DRY_RUN_RAW + 51, 1023);
  if (cfgTankFullRaw < cfgTankLowRaw + 50) {
    if (cfgTankLowRaw <= 1023 - 50) {
      cfgTankFullRaw = cfgTankLowRaw + 50;
    } else {
      cfgTankFullRaw = 1023;
      cfgTankLowRaw  = 1023 - 50;
    }
  }
}

void saveConfigToEeprom() {
  PersistedConfig cfg;
  cfg.magic        = EEPROM_MAGIC;
  cfg.version      = EEPROM_VERSION;
  cfg.soilStartPct = (int16_t)cfgSoilStartPct;
  cfg.soilStopPct  = (int16_t)cfgSoilStopPct;
  cfg.soilDryRaw   = (int16_t)cfgSoilDryRaw;
  cfg.soilWetRaw   = (int16_t)cfgSoilWetRaw;
  cfg.tankLowRaw   = (int16_t)cfgTankLowRaw;
  cfg.tankFullRaw  = (int16_t)cfgTankFullRaw;
  cfg.checksum     = computeConfigChecksum(cfg);

  PersistedConfig existing;
  EEPROM.get(0, existing);
  if (memcmp(&existing, &cfg, sizeof(PersistedConfig)) != 0) {
    EEPROM.put(0, cfg);
  }
}

void loadConfigFromEeprom() {
  PersistedConfig cfg;
  EEPROM.get(0, cfg);
  if (cfg.magic == EEPROM_MAGIC &&
      cfg.version == EEPROM_VERSION &&
      cfg.checksum == computeConfigChecksum(cfg)) {
    cfgSoilStartPct = cfg.soilStartPct;
    cfgSoilStopPct  = cfg.soilStopPct;
    cfgSoilDryRaw   = cfg.soilDryRaw;
    cfgSoilWetRaw   = cfg.soilWetRaw;
    cfgTankLowRaw   = cfg.tankLowRaw;
    cfgTankFullRaw  = cfg.tankFullRaw;
    enforceConfigGuardrails();
  } else {
    enforceConfigGuardrails();
    saveConfigToEeprom();
  }
}

void applyRelayPin(uint8_t pin, bool on) {
  digitalWrite(pin, on ? RELAY_ON_LEVEL : RELAY_OFF_LEVEL);
}

void seedAdcFilters() {
  // Discard first multiplexed ADC sample on each channel to stabilize S/H capacitor
  (void)analogRead(PIN_SOIL_SENSOR);
  for (uint8_t i = 0; i < ADC_WINDOW; i++) {
    soilSamples[i] = analogRead(PIN_SOIL_SENSOR);
  }
  (void)analogRead(PIN_TANK_SENSOR);
  for (uint8_t i = 0; i < ADC_WINDOW; i++) {
    tankSamples[i] = analogRead(PIN_TANK_SENSOR);
  }
}

void pollAdcIfDue() {
  unsigned long now = millis();
  if (now - lastSampleMs < SAMPLE_INTERVAL_MS) return;
  lastSampleMs = now;

  soilSamples[sampleIndex] = analogRead(PIN_SOIL_SENSOR);
  tankSamples[sampleIndex] = analogRead(PIN_TANK_SENSOR);
  sampleIndex = (uint8_t)((sampleIndex + 1) % ADC_WINDOW);
}

int getFilteredSoilRaw() {
  long sum = 0;
  for (uint8_t i = 0; i < ADC_WINDOW; i++) sum += soilSamples[i];
  return (int)(sum / ADC_WINDOW);
}

int getFilteredTankRaw() {
  long sum = 0;
  for (uint8_t i = 0; i < ADC_WINDOW; i++) sum += tankSamples[i];
  return (int)(sum / ADC_WINDOW);
}

int computeSoilPct(int rawAdc) {
  long span = (long)(cfgSoilDryRaw - cfgSoilWetRaw);
  if (span <= 0) return 0;
  long pct = ((long)(cfgSoilDryRaw - rawAdc) * 100L) / span;
  if (pct < 0) return 0;
  if (pct > 100) return 100;
  return (int)pct;
}

void setPump1(bool requestedOn, int tankRaw) {
  bool dryLocked = (tankRaw <= TANK_DRY_RUN_RAW) ||
                   (dryRunLockLatched && tankRaw < TANK_DRY_RUN_CLEAR_RAW);
  if (requestedOn && dryLocked) {
    pump1State = false;
    dryRunLockLatched = true;
    applyRelayPin(PIN_PUMP1_RELAY, false);
    BT_SERIAL.println(F("ERR:DRY_RUN_LOCKOUT"));
    return;
  }
  pump1State = requestedOn;
  applyRelayPin(PIN_PUMP1_RELAY, pump1State);
}

void setPump2(bool requestedOn) {
  pump2State = requestedOn;
  applyRelayPin(PIN_PUMP2_RELAY, pump2State);
}

const char* classifySoilStatus(int soilPct) {
  if (soilPct < cfgSoilStartPct) return "DRY";
  if (soilPct > 80) return "WET";
  return "OPTIMAL";
}

const char* classifyTankStatus(int tankRaw) {
  if (tankRaw <= TANK_DRY_RUN_RAW) return "EMPTY";
  if (tankRaw < cfgTankLowRaw)     return "LOW";
  if (tankRaw < cfgTankFullRaw)    return "MEDIUM";
  return "FULL";
}

bool parseStrictInt(const char* str, int* outVal) {
  if (str == NULL) return false;
  while (*str == ' ' || *str == '\t') str++;
  if (*str == '\0') return false;
  char* endPtr = NULL;
  long parsed = strtol(str, &endPtr, 10);
  if (endPtr == str) return false;
  while (*endPtr == ' ' || *endPtr == '\t') endPtr++;
  if (*endPtr != '\0') return false;
  if (parsed < -32768L || parsed > 32767L) return false;
  *outVal = (int)parsed;
  return true;
}

void parseKeyValuePairs(char* body, bool isCalibration) {
  char* token = strtok(body, ",");
  while (token != NULL) {
    char* eq = strchr(token, '=');
    if (eq != NULL) {
      *eq = '\0';
      const char* key = token;
      int val = 0;
      if (parseStrictInt(eq + 1, &val)) {
        if (!isCalibration) {
          if (strcmp(key, "SOIL_START") == 0) cfgSoilStartPct = val;
          else if (strcmp(key, "SOIL_STOP") == 0) cfgSoilStopPct = val;
          else if (strcmp(key, "TANK_LOW") == 0) cfgTankLowRaw = val;
          else if (strcmp(key, "TANK_FULL") == 0) cfgTankFullRaw = val;
        } else {
          if (strcmp(key, "DRY_RAW") == 0) cfgSoilDryRaw = val;
          else if (strcmp(key, "WET_RAW") == 0) cfgSoilWetRaw = val;
        }
      }
    }
    token = strtok(NULL, ",");
  }

  enforceConfigGuardrails();
  saveConfigToEeprom();
}

void processSerialCommand(char* cmd, int currentTankRaw) {
  if (strcmp(cmd, "MODE:AUTO") == 0) {
    isManualMode = false;
    BT_SERIAL.println(F("ACK:MODE=AUTO"));
  } else if (strcmp(cmd, "MODE:MANUAL") == 0) {
    isManualMode = true;
    BT_SERIAL.println(F("ACK:MODE=MANUAL"));
  } else if (strcmp(cmd, "PUMP1:1") == 0) {
    if (isManualMode) {
      setPump1(true, currentTankRaw);
      if (pump1State) BT_SERIAL.println(F("ACK:PUMP1=1"));
    } else {
      BT_SERIAL.println(F("ERR:IGNORED_IN_AUTO"));
    }
  } else if (strcmp(cmd, "PUMP1:0") == 0) {
    if (isManualMode) {
      setPump1(false, currentTankRaw);
      BT_SERIAL.println(F("ACK:PUMP1=0"));
    } else {
      BT_SERIAL.println(F("ERR:IGNORED_IN_AUTO"));
    }
  } else if (strcmp(cmd, "PUMP2:1") == 0) {
    if (isManualMode) {
      setPump2(true);
      BT_SERIAL.println(F("ACK:PUMP2=1"));
    } else {
      BT_SERIAL.println(F("ERR:IGNORED_IN_AUTO"));
    }
  } else if (strcmp(cmd, "PUMP2:0") == 0) {
    if (isManualMode) {
      setPump2(false);
      BT_SERIAL.println(F("ACK:PUMP2=0"));
    } else {
      BT_SERIAL.println(F("ERR:IGNORED_IN_AUTO"));
    }
  } else if (strncmp(cmd, "CFG:", 4) == 0) {
    parseKeyValuePairs(cmd + 4, false);
    BT_SERIAL.println(F("ACK:CFG_UPDATED"));
  } else if (strncmp(cmd, "CAL:", 4) == 0) {
    parseKeyValuePairs(cmd + 4, true);
    BT_SERIAL.println(F("ACK:CAL_UPDATED"));
  } else if (strcmp(cmd, "REFRESH") == 0) {
    BT_SERIAL.println(F("ACK:REFRESH"));
    forceTelemetryNow = true;
  } else if (strcmp(cmd, "PING") == 0) {
    BT_SERIAL.println(F("ACK:PONG"));
    forceTelemetryNow = true;
  } else if (cmd[0] != '\0') {
    BT_SERIAL.println(F("ERR:UNKNOWN_CMD"));
  }
}

void pollSerialCommands(int currentTankRaw) {
  while (BT_SERIAL.available() > 0) {
    char ch = (char)BT_SERIAL.read();
    if (ch == '\r') continue;
    if (ch == '\n') {
      if (rxOverflow) {
        rxOverflow = false;
        rxIndex = 0;
        BT_SERIAL.println(F("ERR:CMD_TOO_LONG"));
        continue;
      }
      rxBuffer[rxIndex] = '\0';
      if (rxIndex > 0) {
        processSerialCommand(rxBuffer, currentTankRaw);
      }
      rxIndex = 0;
    } else if (rxOverflow) {
      // Discard remaining bytes of oversized command until newline delimiter
      continue;
    } else if (rxIndex < RX_BUF_SIZE - 1) {
      rxBuffer[rxIndex++] = ch;
    } else {
      rxOverflow = true;
      rxIndex = 0;
    }
  }
}

#if ENABLE_PHYSICAL_BUTTONS
void updateDebouncedButton(DebouncedButton& btn, unsigned long now) {
  bool reading = digitalRead(btn.pin);
  if (reading != btn.lastRaw) {
    btn.lastBounceMs = now;
    btn.lastRaw = reading;
  }
  if ((now - btn.lastBounceMs) < BTN_DEBOUNCE_MS) return;

  if (reading != btn.stableState) {
    btn.stableState = reading;
    if (btn.stableState == LOW) {
      btn.pressedAtMs = now;
      btn.longHandled = false;
    }
  }
}

void pollPhysicalButtons(int currentTankRaw) {
  unsigned long now = millis();

  // Button 1 (D2): press toggles MANUAL Pump 1 (respecting dry-run lockout)
  bool prevStable1 = btnPump1.stableState;
  updateDebouncedButton(btnPump1, now);
  if (prevStable1 == HIGH && btnPump1.stableState == LOW) {
    if (!isManualMode) {
      isManualMode = true;
      BT_SERIAL.println(F("ACK:MODE=MANUAL"));
    }
    bool nextState = !pump1State;
    setPump1(nextState, currentTankRaw);
    if (pump1State == nextState) {
      BT_SERIAL.println(pump1State ? F("ACK:PUMP1=1") : F("ACK:PUMP1=0"));
    }
  }

  // Button 2 (D3): short press toggles Pump 2; hold >= 1.5s returns to AUTO mode
  bool prevStable2 = btnPump2.stableState;
  updateDebouncedButton(btnPump2, now);
  if (btnPump2.stableState == LOW && !btnPump2.longHandled &&
      (now - btnPump2.pressedAtMs) >= BTN_LONG_PRESS_MS) {
    btnPump2.longHandled = true;
    isManualMode = false;
    BT_SERIAL.println(F("ACK:MODE=AUTO"));
  } else if (prevStable2 == LOW && btnPump2.stableState == HIGH && !btnPump2.longHandled) {
    if (!isManualMode) {
      isManualMode = true;
      BT_SERIAL.println(F("ACK:MODE=MANUAL"));
    }
    setPump2(!pump2State);
    BT_SERIAL.println(pump2State ? F("ACK:PUMP2=1") : F("ACK:PUMP2=0"));
  }
}
#endif

void updateAutomationControl(int soilPct, int tankRaw) {
  // Continuous Dry-Run Safety Interlock with hysteresis across AUTO and MANUAL
  if (tankRaw <= TANK_DRY_RUN_RAW) {
    if (pump1State || !dryRunLockLatched) {
      pump1State = false;
      applyRelayPin(PIN_PUMP1_RELAY, false);
      dryRunLockLatched = true;
      BT_SERIAL.println(F("ERR:DRY_RUN_LOCKOUT"));
    }
  } else if (tankRaw >= TANK_DRY_RUN_CLEAR_RAW) {
    dryRunLockLatched = false;
  }

  if (dryRunLockLatched && pump1State) {
    pump1State = false;
    applyRelayPin(PIN_PUMP1_RELAY, false);
  }

  if (isManualMode) return;

  // Pump 1: Soil Irrigation hysteresis (locked out until tank rises >= 120 raw)
  if (!dryRunLockLatched) {
    if (!pump1State && soilPct < cfgSoilStartPct) {
      setPump1(true, tankRaw);
    } else if (pump1State && soilPct >= cfgSoilStopPct) {
      setPump1(false, tankRaw);
    }
  }

  // Pump 2: Tank Refill hysteresis
  if (!pump2State && tankRaw < cfgTankLowRaw) {
    setPump2(true);
  } else if (pump2State && tankRaw >= cfgTankFullRaw) {
    setPump2(false);
  }
}

void refreshOledDisplay(int soilPct, int soilRaw, int tankRaw) {
  if (!oledReady) return;

  char lineBuf[24];
  display.clearDisplay();
  display.setTextSize(1);
  display.setTextColor(SSD1306_WHITE);

  display.setCursor(0, 0);
  snprintf(lineBuf, sizeof(lineBuf), "AGROPULSE  [%s]", isManualMode ? "MANUAL" : "AUTO");
  display.println(lineBuf);
  display.drawFastHLine(0, 10, OLED_WIDTH, SSD1306_WHITE);

  display.setCursor(0, 15);
  snprintf(lineBuf, sizeof(lineBuf), "SOIL: %3d%% (%s)", soilPct, classifySoilStatus(soilPct));
  display.println(lineBuf);

  display.setCursor(0, 26);
  snprintf(lineBuf, sizeof(lineBuf), "A0 RAW:%4d [%d-%d]", soilRaw, cfgSoilStartPct, cfgSoilStopPct);
  display.println(lineBuf);

  display.setCursor(0, 38);
  snprintf(lineBuf, sizeof(lineBuf), "TANK: %-6s (%d)", classifyTankStatus(tankRaw), tankRaw);
  display.println(lineBuf);

  display.setCursor(0, 52);
  if (tankRaw <= TANK_DRY_RUN_RAW) {
    snprintf(lineBuf, sizeof(lineBuf), "P1:LOCK  P2:%s", pump2State ? "ON" : "OFF");
  } else {
    snprintf(lineBuf, sizeof(lineBuf), "P1:%-3s   P2:%-3s", pump1State ? "ON" : "OFF", pump2State ? "ON" : "OFF");
  }
  display.println(lineBuf);

  display.display();
}

void emitTelemetryAndRefreshIfDue(int soilPct, int soilRaw, int tankRaw) {
  unsigned long now = millis();
  if (!forceTelemetryNow && (now - lastTelemetryMs < TELEMETRY_INTERVAL_MS)) return;
  forceTelemetryNow = false;
  lastTelemetryMs = now;

  char outLine[112];
  snprintf(
    outLine,
    sizeof(outLine),
    "DATA,soilPct:%d,soilRaw:%d,soilStat:%s,tankRaw:%d,tankStat:%s,pump1:%d,pump2:%d,mode:%s",
    soilPct,
    soilRaw,
    classifySoilStatus(soilPct),
    tankRaw,
    classifyTankStatus(tankRaw),
    pump1State ? 1 : 0,
    pump2State ? 1 : 0,
    isManualMode ? "MANUAL" : "AUTO"
  );
  BT_SERIAL.println(outLine);

  // Drain UART right before and after I2C display update to protect SoftwareSerial RX
  pollSerialCommands(tankRaw);
  refreshOledDisplay(soilPct, soilRaw, tankRaw);
  pollSerialCommands(tankRaw);
}

void setup() {
  wdt_disable();

  // Clean Boot Relay Lockout: latch Active-LOW OFF BEFORE enabling OUTPUT mode
  digitalWrite(PIN_PUMP1_RELAY, RELAY_OFF_LEVEL);
  digitalWrite(PIN_PUMP2_RELAY, RELAY_OFF_LEVEL);
  pinMode(PIN_PUMP1_RELAY, OUTPUT);
  pinMode(PIN_PUMP2_RELAY, OUTPUT);

#if ENABLE_PHYSICAL_BUTTONS
  pinMode(PIN_BTN_PUMP1, INPUT_PULLUP);
  pinMode(PIN_BTN_PUMP2_MOD, INPUT_PULLUP);
#endif

  loadConfigFromEeprom();
  seedAdcFilters();

  BT_SERIAL.begin(9600);  // UART link to ESP32 Serial2 / HC-05

  Wire.begin();
#ifdef WIRE_HAS_TIMEOUT
  Wire.setWireTimeout(25000, true);
#endif
  if (display.begin(SSD1306_SWITCHCAPVCC, OLED_I2C_ADDR)) {
    Wire.setClock(400000L);
    oledReady = true;
    display.clearDisplay();
    display.setTextSize(1);
    display.setTextColor(SSD1306_WHITE);
    display.setCursor(0, 20);
    display.println(F("AgroPulse IoT Ready"));
    display.display();
  }

  wdt_enable(WDTO_2S);
}

void loop() {
  wdt_reset();
  pollAdcIfDue();

  int soilRaw = getFilteredSoilRaw();
  int soilPct = computeSoilPct(soilRaw);
  int tankRaw = getFilteredTankRaw();

  pollSerialCommands(tankRaw);
#if ENABLE_PHYSICAL_BUTTONS
  pollPhysicalButtons(tankRaw);
#endif
  updateAutomationControl(soilPct, tankRaw);
  emitTelemetryAndRefreshIfDue(soilPct, soilRaw, tankRaw);
  wdt_reset();
}
