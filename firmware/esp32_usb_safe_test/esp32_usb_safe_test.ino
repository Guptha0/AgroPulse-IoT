/*
 * AgroPulse ESP32 Safe USB Test Sketch (BLE + Wi-Fi SoftAP, Simulated Sensors)
 *
 * No external sensors, relays, or Arduino Uno wiring needed — plug only the
 * ESP32 into your PC USB port to bench-test the AgroPulse mobile app over
 * Bluetooth LE (AgroPulse-ESP32), Wi-Fi SoftAP (AgroPulse-AP @ 192.168.4.1:8888),
 * connect/disconnect events, and instant REFRESH / Auto-Reconnect!
 *
 * Arduino IDE Board Settings (IMPORTANT — Wi-Fi + BLE exceeds 1.25MB default):
 *   - Board:            ESP32 Dev Module (esp32 by Espressif 3.x / 2.x)
 *   - Partition Scheme: Huge APP (3MB No OTA/1MB SPIFFS)
 *   - Serial Monitor:   115200 baud
 */

#include <WiFi.h>
#include <BLEDevice.h>
#include <BLEServer.h>
#include <BLEUtils.h>
#include <BLE2902.h>
#include <esp_gap_ble_api.h>

// ==========================================
// 1. WIFI SOFTAP CONFIG (Matches AgroPulse App)
// ==========================================
const char* AP_SSID = "AgroPulse-AP";
const char* AP_PASS = "12345678";
const uint16_t TCP_PORT = 8888;
const uint8_t MAX_TCP_CLIENTS = 4;

WiFiServer tcpServer(TCP_PORT);
struct TcpSlot {
  WiFiClient client;
  bool active;
  String rxAccum;
};
TcpSlot tcpSlots[MAX_TCP_CLIENTS];
uint8_t nextEvictSlot = 0;

// ==========================================
// 2. BLE NORDIC UART CONFIG (Matches BluetoothSerialBridge.kt)
// ==========================================
#define BLE_DEVICE_NAME     "AgroPulse-ESP32"
#define SERVICE_UUID        "6E400001-B5A3-F393-E0A9-E50E24DCCA9E"
#define CHARACTERISTIC_RX   "6E400002-B5A3-F393-E0A9-E50E24DCCA9E"
#define CHARACTERISTIC_TX   "6E400003-B5A3-F393-E0A9-E50E24DCCA9E"

BLEServer* pServer = nullptr;
BLECharacteristic* pTxChar = nullptr;

portMUX_TYPE bleMux = portMUX_INITIALIZER_UNLOCKED;
volatile bool bleConnected = false;
volatile bool bleJustConnected = false;
volatile bool bleJustDisconnected = false;
volatile bool bleNeedsRestartAdv = false;
volatile unsigned long bleAdvRestartAtMs = 0;
volatile uint16_t blePeerMtu = 23;

const uint8_t BLE_QUEUE_SIZE = 12;
String bleCmdQueue[BLE_QUEUE_SIZE];
volatile uint8_t bleQueueHead = 0;
volatile uint8_t bleQueueTail = 0;
String bleRxAccum;

// ==========================================
// 3. SIMULATED STATE (Safe test, no hardware pins used)
// ==========================================
bool isManual = false;
bool pump1On = false;
bool pump2On = false;
int cfgSoilStartPct = 40;
int cfgSoilStopPct = 75;
int cfgSoilDryRaw = 1023;
int cfgSoilWetRaw = 300;
int cfgTankLowRaw = 300;
int cfgTankFullRaw = 600;

int fakeSoilPct = 48;
int fakeTankRaw = 520;
unsigned long lastSendMs = 0;

void notifyBleFramed(const String& msg) {
  bool connected = false;
  uint16_t mtu = 23;
  portENTER_CRITICAL(&bleMux);
  connected = bleConnected;
  mtu = blePeerMtu;
  portEXIT_CRITICAL(&bleMux);

  if (!connected || pTxChar == nullptr) return;

  size_t chunkLimit = (mtu > 3) ? (size_t)(mtu - 3) : 20;
  if (chunkLimit < 20) chunkLimit = 20;

  const size_t totalLen = msg.length();
  const char* raw = msg.c_str();
  for (size_t offset = 0; offset < totalLen; offset += chunkLimit) {
    size_t chunkLen = totalLen - offset;
    if (chunkLen > chunkLimit) chunkLen = chunkLimit;
    pTxChar->setValue((uint8_t*)(raw + offset), chunkLen);
    pTxChar->notify();
  }
}

void sendLineToTcpSlot(uint8_t slotIdx, const String& line) {
  if (slotIdx >= MAX_TCP_CLIENTS || !tcpSlots[slotIdx].active) return;
  if (!tcpSlots[slotIdx].client.connected()) return;
  String msg = line + "\n";
  tcpSlots[slotIdx].client.print(msg);
}

void sendLine(const String& line) {
  String msg = line + "\n";

  // Send over BLE if connected
  notifyBleFramed(msg);

  // Send over all active Wi-Fi TCP clients
  for (uint8_t i = 0; i < MAX_TCP_CLIENTS; i++) {
    if (!tcpSlots[i].active) continue;
    if (tcpSlots[i].client.connected()) {
      tcpSlots[i].client.print(msg);
    }
  }

  Serial.print("TX -> APP: ");
  Serial.print(msg);
}

String buildDataFrame() {
  int rawSpan = cfgSoilDryRaw - cfgSoilWetRaw;
  int fakeSoilRaw = cfgSoilDryRaw - (int)((long)fakeSoilPct * rawSpan / 100L);
  if (fakeSoilRaw < 0) fakeSoilRaw = 0;
  if (fakeSoilRaw > 1023) fakeSoilRaw = 1023;

  const char* soilStat = (fakeSoilPct < cfgSoilStartPct)
                             ? "DRY"
                             : (fakeSoilPct > cfgSoilStopPct ? "WET" : "OPTIMAL");
  const char* tankStat = (fakeTankRaw <= 100)
                             ? "EMPTY"
                             : (fakeTankRaw < cfgTankLowRaw
                                    ? "LOW"
                                    : (fakeTankRaw < cfgTankFullRaw ? "MEDIUM" : "FULL"));

  return "DATA,soilPct:" + String(fakeSoilPct) +
         ",soilRaw:" + String(fakeSoilRaw) +
         ",soilStat:" + String(soilStat) +
         ",tankRaw:" + String(fakeTankRaw) +
         ",tankStat:" + String(tankStat) +
         ",pump1:" + String(pump1On ? 1 : 0) +
         ",pump2:" + String(pump2On ? 1 : 0) +
         ",mode:" + String(isManual ? "MANUAL" : "AUTO");
}

void applyKeyValueSettings(const String& body, bool isCal) {
  int startIdx = 0;
  while (startIdx < (int)body.length()) {
    int commaIdx = body.indexOf(',', startIdx);
    String token = (commaIdx < 0) ? body.substring(startIdx) : body.substring(startIdx, commaIdx);
    int eqIdx = token.indexOf('=');
    if (eqIdx > 0) {
      String key = token.substring(0, eqIdx);
      key.trim();
      int val = token.substring(eqIdx + 1).toInt();
      if (!isCal) {
        if (key == "SOIL_START") cfgSoilStartPct = constrain(val, 5, 90);
        else if (key == "SOIL_STOP") cfgSoilStopPct = constrain(val, 10, 95);
        else if (key == "TANK_LOW") cfgTankLowRaw = constrain(val, 50, 900);
        else if (key == "TANK_FULL") cfgTankFullRaw = constrain(val, 150, 1023);
      } else {
        if (key == "DRY_RAW") cfgSoilDryRaw = constrain(val, 100, 1023);
        else if (key == "WET_RAW") cfgSoilWetRaw = constrain(val, 0, 950);
      }
    }
    if (commaIdx < 0) break;
    startIdx = commaIdx + 1;
  }

  if (cfgSoilStopPct < cfgSoilStartPct + 5) {
    cfgSoilStopPct = min(95, cfgSoilStartPct + 5);
  }
  if (cfgSoilDryRaw < cfgSoilWetRaw + 50) {
    cfgSoilDryRaw = min(1023, cfgSoilWetRaw + 50);
  }
  if (cfgTankFullRaw < cfgTankLowRaw + 50) {
    cfgTankFullRaw = min(1023, cfgTankLowRaw + 50);
  }
}

void handleCommand(String cmd) {
  cmd.trim();
  if (cmd.length() == 0) return;

  Serial.print("RX <- APP: ");
  Serial.println(cmd);

  if (cmd == "MODE:AUTO") {
    isManual = false;
    sendLine("ACK:MODE=AUTO");
    sendLine(buildDataFrame());
  } else if (cmd == "MODE:MANUAL") {
    isManual = true;
    sendLine("ACK:MODE=MANUAL");
    sendLine(buildDataFrame());
  } else if (cmd == "PUMP1:1") {
    pump1On = true;
    sendLine("ACK:PUMP1=1");
    sendLine(buildDataFrame());
  } else if (cmd == "PUMP1:0") {
    pump1On = false;
    sendLine("ACK:PUMP1=0");
    sendLine(buildDataFrame());
  } else if (cmd == "PUMP2:1") {
    pump2On = true;
    sendLine("ACK:PUMP2=1");
    sendLine(buildDataFrame());
  } else if (cmd == "PUMP2:0") {
    pump2On = false;
    sendLine("ACK:PUMP2=0");
    sendLine(buildDataFrame());
  } else if (cmd.startsWith("CFG:")) {
    applyKeyValueSettings(cmd.substring(4), false);
    sendLine("ACK:CFG_UPDATED");
    sendLine(buildDataFrame());
  } else if (cmd.startsWith("CAL:")) {
    applyKeyValueSettings(cmd.substring(4), true);
    sendLine("ACK:CAL_UPDATED");
    sendLine(buildDataFrame());
  } else if (cmd == "REFRESH" || cmd == "PING") {
    sendLine(cmd == "PING" ? "ACK:PONG" : "ACK:REFRESH");
    sendLine(buildDataFrame());
    lastSendMs = millis();
  } else {
    sendLine("ERR:UNKNOWN_CMD");
  }
}

void onWiFiEvent(WiFiEvent_t event, WiFiEventInfo_t info) {
#ifdef ARDUINO_EVENT_WIFI_AP_STACONNECTED
  if (event == ARDUINO_EVENT_WIFI_AP_STACONNECTED) {
    Serial.printf(
      "[Wi-Fi AP] Phone joined hotspot (MAC %02X:%02X:%02X:%02X:%02X:%02X) | Active stations: %d\n",
      info.wifi_ap_staconnected.mac[0], info.wifi_ap_staconnected.mac[1],
      info.wifi_ap_staconnected.mac[2], info.wifi_ap_staconnected.mac[3],
      info.wifi_ap_staconnected.mac[4], info.wifi_ap_staconnected.mac[5],
      WiFi.softAPgetStationNum()
    );
  } else if (event == ARDUINO_EVENT_WIFI_AP_STADISCONNECTED) {
    Serial.printf(
      "[Wi-Fi AP] Phone left hotspot (MAC %02X:%02X:%02X:%02X:%02X:%02X) | Active stations: %d\n",
      info.wifi_ap_stadisconnected.mac[0], info.wifi_ap_stadisconnected.mac[1],
      info.wifi_ap_stadisconnected.mac[2], info.wifi_ap_stadisconnected.mac[3],
      info.wifi_ap_stadisconnected.mac[4], info.wifi_ap_stadisconnected.mac[5],
      WiFi.softAPgetStationNum()
    );
  }
#endif
}

class ServerCallbacks : public BLEServerCallbacks {
  void onConnect(BLEServer* s) override {
    uint16_t mtu = s->getPeerMTU(s->getConnId());
    portENTER_CRITICAL(&bleMux);
    bleConnected = true;
    bleJustConnected = true;
    bleNeedsRestartAdv = false;
    blePeerMtu = (mtu >= 23 && mtu <= 247) ? mtu : 23;
    portEXIT_CRITICAL(&bleMux);
    Serial.printf("[BLE] Phone connected (connId=%u, mtu=%u)\n", s->getConnId(), mtu);
  }

  void onDisconnect(BLEServer* s) override {
    portENTER_CRITICAL(&bleMux);
    bleConnected = false;
    bleJustDisconnected = true;
    blePeerMtu = 23;
    bleNeedsRestartAdv = true;
    bleAdvRestartAtMs = millis() + 250UL;
    bleRxAccum = "";
    portEXIT_CRITICAL(&bleMux);
    Serial.println("[BLE] Phone disconnected. Scheduling advertising restart...");
  }

  void onMtuChanged(BLEServer* s, esp_ble_gatts_cb_param_t* param) override {
    if (param != nullptr && param->mtu.mtu >= 23) {
      uint16_t clamped = (param->mtu.mtu <= 247) ? param->mtu.mtu : 247;
      portENTER_CRITICAL(&bleMux);
      blePeerMtu = clamped;
      portEXIT_CRITICAL(&bleMux);
    }
  }
};

class RxCallbacks : public BLECharacteristicCallbacks {
  void onWrite(BLECharacteristic* pChar) override {
    String val = pChar->getValue();
    if (val.length() == 0) return;

    portENTER_CRITICAL(&bleMux);
    for (size_t i = 0; i < val.length(); i++) {
      char ch = val[i];
      if (ch == '\r') continue;
      if (ch == '\n') {
        bleRxAccum.trim();
        if (bleRxAccum.length() > 0) {
          uint8_t nextHead = (uint8_t)((bleQueueHead + 1) % BLE_QUEUE_SIZE);
          if (nextHead != bleQueueTail) {
            bleCmdQueue[bleQueueHead] = bleRxAccum;
            bleQueueHead = nextHead;
          }
          bleRxAccum = "";
        }
      } else if (bleRxAccum.length() < 256) {
        bleRxAccum += ch;
      }
    }
    portEXIT_CRITICAL(&bleMux);
  }
};

void pollBleEventsAndCommands() {
  bool connectedEvent = false;
  bool disconnectedEvent = false;
  bool restartAdv = false;

  portENTER_CRITICAL(&bleMux);
  connectedEvent = bleJustConnected;
  bleJustConnected = false;
  disconnectedEvent = bleJustDisconnected;
  bleJustDisconnected = false;
  if (bleNeedsRestartAdv && (long)(millis() - bleAdvRestartAtMs) >= 0) {
    bleNeedsRestartAdv = false;
    restartAdv = true;
  }
  portEXIT_CRITICAL(&bleMux);

  if (connectedEvent) {
    sendLine("ACK:BLE_CONNECTED");
    sendLine(buildDataFrame());
    lastSendMs = millis();
  }
  if (disconnectedEvent) {
    sendLine("ACK:BLE_DISCONNECTED");
  }
  if (restartAdv) {
    BLEDevice::startAdvertising();
    Serial.println("[BLE] Advertising resumed");
  }

  while (true) {
    String queuedCmd;
    bool hasCmd = false;
    portENTER_CRITICAL(&bleMux);
    if (bleQueueTail != bleQueueHead) {
      queuedCmd = bleCmdQueue[bleQueueTail];
      bleQueueTail = (uint8_t)((bleQueueTail + 1) % BLE_QUEUE_SIZE);
      hasCmd = true;
    }
    portEXIT_CRITICAL(&bleMux);
    if (!hasCmd) break;
    handleCommand(queuedCmd);
  }
}

void acceptNewTcpClient() {
  if (!tcpServer.hasClient()) return;

#if defined(ESP_ARDUINO_VERSION_MAJOR) && ESP_ARDUINO_VERSION_MAJOR >= 3
  WiFiClient incoming = tcpServer.accept();
#else
  WiFiClient incoming = tcpServer.available();
#endif
  if (!incoming) return;
  incoming.setNoDelay(true);

  int chosenSlot = -1;
  for (uint8_t i = 0; i < MAX_TCP_CLIENTS; i++) {
    if (!tcpSlots[i].active || !tcpSlots[i].client.connected()) {
      chosenSlot = (int)i;
      break;
    }
  }
  // If all slots appear open (e.g., half-open stale phone sockets), evict oldest slot
  if (chosenSlot < 0) {
    chosenSlot = (int)nextEvictSlot;
    nextEvictSlot = (uint8_t)((nextEvictSlot + 1) % MAX_TCP_CLIENTS);
    Serial.printf("[Wi-Fi TCP] Evicting stale slot %d for reconnecting phone\n", chosenSlot);
  }

  if (tcpSlots[chosenSlot].active) {
    tcpSlots[chosenSlot].client.stop();
  }
  tcpSlots[chosenSlot].client = incoming;
  tcpSlots[chosenSlot].active = true;
  tcpSlots[chosenSlot].rxAccum = "";

  Serial.printf(
    "[Wi-Fi TCP] Phone connected on slot %d (%s)\n",
    chosenSlot,
    incoming.remoteIP().toString().c_str()
  );

  // Immediately welcome the connecting phone with live telemetry (no 1s delay)
  sendLine("ACK:WIFI_CONNECTED");
  sendLineToTcpSlot((uint8_t)chosenSlot, buildDataFrame());
}

void pollTcpClients() {
  acceptNewTcpClient();

  for (uint8_t i = 0; i < MAX_TCP_CLIENTS; i++) {
    if (!tcpSlots[i].active) continue;
    WiFiClient& client = tcpSlots[i].client;

    if (!client.connected()) {
      client.stop();
      tcpSlots[i].active = false;
      tcpSlots[i].rxAccum = "";
      Serial.printf("[Wi-Fi TCP] Phone disconnected from slot %u\n", i);
      sendLine("ACK:WIFI_DISCONNECTED");
      continue;
    }

    while (client.available() > 0) {
      int byteVal = client.read();
      if (byteVal < 0) break;
      char ch = (char)byteVal;
      if (ch == '\r') continue;
      if (ch == '\n') {
        String cmd = tcpSlots[i].rxAccum;
        tcpSlots[i].rxAccum = "";
        handleCommand(cmd);
      } else if (tcpSlots[i].rxAccum.length() < 256) {
        tcpSlots[i].rxAccum += ch;
      }
    }
  }
}

void setup() {
  Serial.begin(115200);
  delay(300);
  Serial.println("\n=== AgroPulse ESP32 Safe Test (USB Only) ===");

  // 1. Start Wi-Fi SoftAP with fixed subnet (192.168.4.1/24) + TCP Server
  WiFi.onEvent(onWiFiEvent);
  WiFi.mode(WIFI_AP);
  WiFi.setSleep(false);
  IPAddress apIp(192, 168, 4, 1);
  IPAddress apMask(255, 255, 255, 0);
  WiFi.softAPConfig(apIp, apIp, apMask);
  WiFi.softAP(AP_SSID, AP_PASS, 1, 0, MAX_TCP_CLIENTS);

  for (uint8_t i = 0; i < MAX_TCP_CLIENTS; i++) {
    tcpSlots[i].active = false;
    tcpSlots[i].rxAccum = "";
  }
  tcpServer.begin();
  tcpServer.setNoDelay(true);

  Serial.print("[Wi-Fi] AP Started: ");
  Serial.print(AP_SSID);
  Serial.print(" | Password: ");
  Serial.print(AP_PASS);
  Serial.print(" | IP: ");
  Serial.print(WiFi.softAPIP());
  Serial.print(":");
  Serial.println(TCP_PORT);

  // 2. Start BLE Nordic UART Server
  BLEDevice::init(BLE_DEVICE_NAME);
  BLEDevice::setMTU(247);
  pServer = BLEDevice::createServer();
  pServer->setCallbacks(new ServerCallbacks());

  BLEService* pService = pServer->createService(SERVICE_UUID);
  pTxChar = pService->createCharacteristic(
    CHARACTERISTIC_TX,
    BLECharacteristic::PROPERTY_NOTIFY
  );
  pTxChar->addDescriptor(new BLE2902());

  BLECharacteristic* pRxChar = pService->createCharacteristic(
    CHARACTERISTIC_RX,
    BLECharacteristic::PROPERTY_WRITE | BLECharacteristic::PROPERTY_WRITE_NR
  );
  pRxChar->setCallbacks(new RxCallbacks());

  pService->start();
  BLEAdvertising* pAdvertising = BLEDevice::getAdvertising();
  pAdvertising->addServiceUUID(SERVICE_UUID);
  pAdvertising->setScanResponse(true);
  pAdvertising->setMinPreferred(0x06);
  pAdvertising->setMinPreferred(0x12);
  BLEDevice::startAdvertising();
  Serial.printf("[BLE] Advertising Nordic UART as '%s'\n", BLE_DEVICE_NAME);
}

void loop() {
  pollBleEventsAndCommands();
  pollTcpClients();

  // Send simulated DATA frame every 1 second
  if (millis() - lastSendMs >= 1000) {
    lastSendMs = millis();

    // Gently wiggle values & honor simulated AUTO/MANUAL pump dynamics
    if (!isManual) {
      if (fakeSoilPct < cfgSoilStartPct) pump1On = true;
      else if (fakeSoilPct >= cfgSoilStopPct) pump1On = false;
      if (fakeTankRaw < cfgTankLowRaw) pump2On = true;
      else if (fakeTankRaw >= cfgTankFullRaw) pump2On = false;
    }

    fakeSoilPct += (pump1On ? 2 : -1);
    fakeSoilPct = constrain(fakeSoilPct, 25, 85);

    fakeTankRaw += (pump2On ? 25 : (pump1On ? -10 : 0));
    fakeTankRaw = constrain(fakeTankRaw, 90, 900);

    sendLine(buildDataFrame());
  }
  yield();
}
