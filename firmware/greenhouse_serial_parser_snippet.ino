/*
 * Drop-In Arduino Uno Serial Parser, EEPROM Persistence & 1 Hz Telemetry Snippet
 * --------------------------------------------------------------------------
 * Append this module to your existing Arduino Uno greenhouse sketch.
 * - Clean boot relay lockout (digitalWrite HIGH before pinMode OUTPUT).
 * - Fixed char buffers (zero dynamic String allocation on 2KB SRAM).
 * - Non-blocking UART reader + 1000 ms millis() telemetry cadence at 9600 baud.
 * - EEPROM persistence + calibration/hysteresis guardrails.
 */

#include <EEPROM.h>
#include <SoftwareSerial.h>
#include <stdlib.h>
#include <string.h>

#define USE_HARDWARE_SERIAL 0
#define RELAY_ACTIVE_LOW    1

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

const uint8_t PIN_SOIL_SENSOR = A0;
const uint8_t PIN_TANK_SENSOR = A1;
const uint8_t PIN_PUMP1_RELAY = 7; // D7: Soil Irrigation Pump
const uint8_t PIN_PUMP2_RELAY = 8; // D8: Tank Refill Pump
const int TANK_DRY_RUN_RAW = 100;

int cfgSoilStartPct = 40;
int cfgSoilStopPct  = 75;
int cfgSoilDryRaw   = 1023;
int cfgSoilWetRaw   = 300;
int cfgTankLowRaw   = 300;
int cfgTankFullRaw  = 600;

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

bool isManualMode      = false;
bool pump1State        = false;
bool pump2State        = false;
bool dryRunLockLatched = false;

const uint8_t RX_BUF_SIZE = 84;
char rxBuffer[RX_BUF_SIZE];
uint8_t rxIndex = 0;
unsigned long lastTelemetryMs = 0;
const unsigned long TELEMETRY_INTERVAL_MS = 1000UL;

uint16_t computeConfigChecksum(const PersistedConfig& cfg) {
  uint16_t sum = cfg.magic ^ cfg.version;
  sum ^= (uint16_t)cfg.soilStartPct;
  sum ^= (uint16_t)(cfg.soilStopPct << 1);
  sum ^= (uint16_t)cfg.soilDryRaw;
  sum ^= (uint16_t)(cfg.soilWetRaw << 1);
  sum ^= (uint16_t)cfg.tankLowRaw;
  sum ^= (uint16_t)(cfg.tankFullRaw << 1);
  return sum;
}

void enforceConfigGuardrails() {
  cfgSoilWetRaw = constrain(cfgSoilWetRaw, 0, 973);
  cfgSoilDryRaw = constrain(cfgSoilDryRaw, 50, 1023);
  if (cfgSoilDryRaw < cfgSoilWetRaw + 50) {
    if (cfgSoilWetRaw <= 1023 - 50) cfgSoilDryRaw = cfgSoilWetRaw + 50;
    else { cfgSoilDryRaw = 1023; cfgSoilWetRaw = 1023 - 50; }
  }

  cfgSoilStartPct = constrain(cfgSoilStartPct, 5, 93);
  cfgSoilStopPct  = constrain(cfgSoilStopPct, 10, 98);
  if (cfgSoilStopPct < cfgSoilStartPct + 5) cfgSoilStopPct = cfgSoilStartPct + 5;

  cfgTankLowRaw  = constrain(cfgTankLowRaw, TANK_DRY_RUN_RAW + 1, 973);
  cfgTankFullRaw = constrain(cfgTankFullRaw, TANK_DRY_RUN_RAW + 51, 1023);
  if (cfgTankFullRaw < cfgTankLowRaw + 50) {
    if (cfgTankLowRaw <= 1023 - 50) cfgTankFullRaw = cfgTankLowRaw + 50;
    else { cfgTankFullRaw = 1023; cfgTankLowRaw = 1023 - 50; }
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
  EEPROM.put(0, cfg);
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

void initRelayPinsSafe() {
  digitalWrite(PIN_PUMP1_RELAY, RELAY_OFF_LEVEL);
  digitalWrite(PIN_PUMP2_RELAY, RELAY_OFF_LEVEL);
  pinMode(PIN_PUMP1_RELAY, OUTPUT);
  pinMode(PIN_PUMP2_RELAY, OUTPUT);
}

void applyRelayPin(uint8_t pin, bool on) {
  digitalWrite(pin, on ? RELAY_ON_LEVEL : RELAY_OFF_LEVEL);
}

void setPump1(bool requestedOn, int tankRaw) {
  if (requestedOn && tankRaw <= TANK_DRY_RUN_RAW) {
    pump1State = false;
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

void enforceContinuousDryRunSafety(int tankRaw) {
  if (tankRaw <= TANK_DRY_RUN_RAW) {
    if (pump1State || !dryRunLockLatched) {
      pump1State = false;
      applyRelayPin(PIN_PUMP1_RELAY, false);
      dryRunLockLatched = true;
      BT_SERIAL.println(F("ERR:DRY_RUN_LOCKOUT"));
    }
  } else {
    dryRunLockLatched = false;
  }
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

void parseKeyValuePairs(char* body, bool isCalibration) {
  char* token = strtok(body, ",");
  while (token != NULL) {
    char* eq = strchr(token, '=');
    if (eq != NULL) {
      *eq = '\0';
      const char* key = token;
      int val = atoi(eq + 1);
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
  } else if (cmd[0] != '\0') {
    BT_SERIAL.println(F("ERR:UNKNOWN_CMD"));
  }
}

void pollSerialCommands(int currentTankRaw) {
  while (BT_SERIAL.available() > 0) {
    char ch = (char)BT_SERIAL.read();
    if (ch == '\r') continue;
    if (ch == '\n') {
      rxBuffer[rxIndex] = '\0';
      if (rxIndex > 0) processSerialCommand(rxBuffer, currentTankRaw);
      rxIndex = 0;
    } else if (rxIndex < RX_BUF_SIZE - 1) {
      rxBuffer[rxIndex++] = ch;
    } else {
      rxIndex = 0;
    }
  }
}

void emitTelemetryIfDue(int soilPct, int soilRaw, int tankRaw) {
  unsigned long now = millis();
  if (now - lastTelemetryMs < TELEMETRY_INTERVAL_MS) return;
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
}
