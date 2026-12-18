/*
 * AgroPulse ESP32 Hybrid Wireless Bridge (BLE UART + Local Wi-Fi TCP + Cloud MQTT)
 * ---------------------------------------------------------------------------------
 * Hardware Connections:
 *   ESP32 GPIO16 (RX2) <- Arduino Uno D11 (TX) via 1k / 2k voltage divider (5V -> 3.3V!)
 *   ESP32 GPIO17 (TX2) -> Arduino Uno D10 (RX)
 *   ESP32 GND          <-> Arduino Uno GND
 *
 * Short-Range Offline Interfaces:
 *   1. BLE GATT Nordic UART Service advertised as "AgroPulse-ESP32"
 *      - Service UUID: 6E400001-B5A3-F393-E0A9-E50E24DCCA9E
 *      - RX Char UUID: 6E400002-B5A3-F393-E0A9-E50E24DCCA9E (App -> ESP32 -> Uno)
 *      - TX Char UUID: 6E400003-B5A3-F393-E0A9-E50E24DCCA9E (Uno -> ESP32 -> App)
 *   2. Wi-Fi SoftAP + Station Local TCP Server
 *      - SoftAP SSID: "AgroPulse-AP" / Pass: "12345678" (IP 192.168.4.1:8888)
 *
 * Long-Range Cloud Internet Interface (Wi-Fi Station + PubSubClient MQTT):
 *   - Library dependencies (Arduino Library Manager / PlatformIO):
 *       PubSubClient (Nick O'Leary)
 *   - Topics (per deviceId in Preferences/NVS, default "agropulse-01"):
 *       Publish telemetry (QoS 0, retained): agropulse/{deviceId}/telemetry
 *       Publish events    (ACK / ERR)     : agropulse/{deviceId}/events
 *       Publish LWT/state (QoS 1, retained): agropulse/{deviceId}/status ("ONLINE" / "OFFLINE")
 *       Subscribe cmd     (QoS 1)         : agropulse/{deviceId}/cmd
 *   - Runtime Provisioning Command (over BLE or Local TCP, saved to NVS Preferences):
 *       WIFI:SSID=<ssid>,PASS=<pass>,BROKER=<host>,PORT=<8883|1883>,USER=<u>,PWD=<p>,ID=<id>\n
 *
 * USB Serial Monitor (115200 baud) prints bridge status & last forwarded frames.
 */

#include <BLE2902.h>
#include <BLEDevice.h>
#include <BLEServer.h>
#include <BLEUtils.h>
#include <Preferences.h>
#include <PubSubClient.h>
#include <WiFi.h>
#include <WiFiClientSecure.h>

// UART2 link to Arduino Uno
#define UNO_RX_PIN 16
#define UNO_TX_PIN 17
#define UNO_BAUD   9600

// BLE Nordic UART Service UUIDs (must match BluetoothSerialBridge.kt)
#define BLE_DEVICE_NAME  "AgroPulse-ESP32"
#define NUS_SERVICE_UUID "6E400001-B5A3-F393-E0A9-E50E24DCCA9E"
#define NUS_RX_CHAR_UUID "6E400002-B5A3-F393-E0A9-E50E24DCCA9E"
#define NUS_TX_CHAR_UUID "6E400003-B5A3-F393-E0A9-E50E24DCCA9E"

// Local Wi-Fi SoftAP & TCP Bridge Defaults
const char* AP_SSID = "AgroPulse-AP";
const char* AP_PASS = "12345678";
const uint16_t TCP_PORT = 8888;
const uint8_t MAX_TCP_CLIENTS = 4;

// Thread-safe BLE RX -> loop() queue & oversized line buffer (accommodates long WIFI: strings)
const uint16_t BLE_CMD_QUEUE_SLOTS = 16;
const uint16_t LINE_BUF_SIZE = 512;
const uint16_t MAX_TCP_BYTES_PER_POLL = 1024;
const uint16_t BLE_TX_QUEUE_SLOTS = 6;
const unsigned long BLE_TX_CHUNK_INTERVAL_MS = 4UL;

// NVS Persisted Wi-Fi Station & Cloud MQTT Settings
Preferences nvsPrefs;
char staSsid[64] = "";
char staPass[64] = "";
char mqttBroker[96] = "broker.hivemq.com";
uint16_t mqttPort = 8883;
char mqttUser[64] = "";
char mqttPass[64] = "";
char deviceId[40] = "agropulse-01";

char topicTelemetry[96];
char topicEvents[96];
char topicCmd[96];
char topicStatus[96];

WiFiClient plainWifiClient;
WiFiClientSecure secureWifiClient;
PubSubClient mqttClient(secureWifiClient);

unsigned long lastMqttReconnectAttemptMs = 0;
unsigned long lastWifiReconnectAttemptMs = 0;
const unsigned long MQTT_RETRY_INTERVAL_MS = 10000UL;
const unsigned long WIFI_RETRY_INTERVAL_MS = 60000UL;

portMUX_TYPE bleMux = portMUX_INITIALIZER_UNLOCKED;
char bleRxAccum[LINE_BUF_SIZE];
uint16_t bleRxAccumIdx = 0;
bool bleRxOverflow = false;
char bleReadyLines[BLE_CMD_QUEUE_SLOTS][LINE_BUF_SIZE];
volatile uint8_t bleQueueHead = 0;
volatile uint8_t bleQueueTail = 0;

// Non-blocking BLE TX pacer queue (avoids blocking loop() with delay())
struct BleTxFrame {
  char data[LINE_BUF_SIZE];
  size_t len;
  size_t offset;
};
BleTxFrame bleTxQueue[BLE_TX_QUEUE_SLOTS];
uint8_t bleTxHead = 0;
uint8_t bleTxTail = 0;
unsigned long lastBleTxChunkMs = 0;

BLEServer* bleServer = nullptr;
BLECharacteristic* bleTxChar = nullptr;
volatile bool bleClientConnected = false;
volatile bool bleNeedsRestartAdv = false;
volatile uint16_t blePeerMtu = 23;
volatile unsigned long bleAdvRestartAtMs = 0;

// Wi-Fi TCP Server & Per-Client Line Buffers
WiFiServer tcpServer(TCP_PORT);
struct TcpSlot {
  WiFiClient client;
  bool active;
  char rxBuf[LINE_BUF_SIZE];
  uint16_t rxIdx;
  bool rxOverflow;
};
TcpSlot tcpSlots[MAX_TCP_CLIENTS];
uint8_t nextTcpEvictSlot = 0;
bool staConnectedLogged = false;

// Uno -> Bridge Line Buffer & Latest Telemetry Cache
char unoLineBuf[LINE_BUF_SIZE];
uint16_t unoLineIdx = 0;
bool unoLineOverflow = false;
char lastTelemetryFrame[LINE_BUF_SIZE] = "";
size_t lastTelemetryLen = 0;
volatile bool bleJustConnected = false;
volatile bool bleJustDisconnected = false;

void sanitizeDeviceId(const char* raw, char* dest, size_t destSize) {
  size_t out = 0;
  for (size_t i = 0; raw != nullptr && raw[i] != '\0' && out < destSize - 1 && out < 32; i++) {
    char c = raw[i];
    bool valid = (c >= 'a' && c <= 'z') ||
                 (c >= 'A' && c <= 'Z') ||
                 (c >= '0' && c <= '9') ||
                 c == '-' ||
                 c == '_';
    if (valid) {
      dest[out++] = c;
    }
  }
  if (out == 0) {
    strncpy(dest, "agropulse-01", destSize - 1);
    dest[destSize - 1] = '\0';
  } else {
    dest[out] = '\0';
  }
}

void rebuildMqttTopics() {
  snprintf(topicTelemetry, sizeof(topicTelemetry), "agropulse/%s/telemetry", deviceId);
  snprintf(topicEvents, sizeof(topicEvents), "agropulse/%s/events", deviceId);
  snprintf(topicCmd, sizeof(topicCmd), "agropulse/%s/cmd", deviceId);
  snprintf(topicStatus, sizeof(topicStatus), "agropulse/%s/status", deviceId);
}

void bindMqttClientTransport() {
  bool useTls = (mqttPort == 8883 || mqttPort == 8884);
  if (useTls) {
    // Allow public/cloud TLS brokers without hardcoding rotating CA certs on embedded flash
    secureWifiClient.setInsecure();
    secureWifiClient.setTimeout(1);
    mqttClient.setClient(secureWifiClient);
  } else {
    plainWifiClient.setTimeout(1);
    mqttClient.setClient(plainWifiClient);
  }
  mqttClient.setServer(mqttBroker, mqttPort);
  mqttClient.setSocketTimeout(1);
  mqttClient.setBufferSize(512);
}

void enqueueBleLineFromIsrTask(const char* line) {
  uint8_t nextHead = (uint8_t)((bleQueueHead + 1) % BLE_CMD_QUEUE_SLOTS);
  if (nextHead == bleQueueTail) {
    return;
  }
  strncpy(bleReadyLines[bleQueueHead], line, LINE_BUF_SIZE - 1);
  bleReadyLines[bleQueueHead][LINE_BUF_SIZE - 1] = '\0';
  bleQueueHead = nextHead;
}

class BridgeServerCallbacks : public BLEServerCallbacks {
  void onConnect(BLEServer* server) override {
    uint16_t mtu = server->getPeerMTU(server->getConnId());
    portENTER_CRITICAL(&bleMux);
    bleClientConnected = true;
    bleJustConnected = true;
    bleNeedsRestartAdv = false;
    blePeerMtu = (mtu >= 23 && mtu <= 247) ? mtu : 23;
    portEXIT_CRITICAL(&bleMux);
    Serial.printf("[BLE] Client connected (connId=%u, mtu=%u)\n", server->getConnId(), mtu);
  }

  void onDisconnect(BLEServer* server) override {
    portENTER_CRITICAL(&bleMux);
    bleClientConnected = false;
    bleJustDisconnected = true;
    blePeerMtu = 23;
    bleNeedsRestartAdv = true;
    bleAdvRestartAtMs = millis() + 250UL;
    bleRxAccumIdx = 0;
    bleRxOverflow = false;
    portEXIT_CRITICAL(&bleMux);
    Serial.println(F("[BLE] Client disconnected; scheduling advertising restart"));
  }

  void onMtuChanged(BLEServer* server, esp_ble_gatts_cb_param_t* param) override {
    if (param != nullptr && param->mtu.mtu >= 23) {
      uint16_t clamped = (param->mtu.mtu <= 247) ? param->mtu.mtu : 247;
      portENTER_CRITICAL(&bleMux);
      blePeerMtu = clamped;
      portEXIT_CRITICAL(&bleMux);
    }
  }
};

class BridgeRxCallbacks : public BLECharacteristicCallbacks {
  void onWrite(BLECharacteristic* characteristic) override {
    const uint8_t* data = characteristic->getData();
    size_t len = characteristic->getLength();
    if (data == nullptr || len == 0) return;

    portENTER_CRITICAL(&bleMux);
    for (size_t i = 0; i < len; i++) {
      char ch = (char)data[i];
      if (ch == '\r') continue;
      if (ch == '\n') {
        if (bleRxOverflow) {
          bleRxOverflow = false;
          bleRxAccumIdx = 0;
          continue;
        }
        bleRxAccum[bleRxAccumIdx] = '\0';
        if (bleRxAccumIdx > 0) {
          enqueueBleLineFromIsrTask(bleRxAccum);
        }
        bleRxAccumIdx = 0;
      } else if (bleRxOverflow) {
        continue;
      } else if (bleRxAccumIdx < LINE_BUF_SIZE - 1) {
        bleRxAccum[bleRxAccumIdx++] = ch;
      } else {
        bleRxOverflow = true;
        bleRxAccumIdx = 0;
      }
    }
    portEXIT_CRITICAL(&bleMux);
  }
};

void sendLineOverBle(const char* framedLine, size_t totalLen) {
  if (totalLen == 0 || bleTxChar == nullptr) return;

  bool connected = false;
  uint16_t safeMtu = 23;
  portENTER_CRITICAL(&bleMux);
  connected = bleClientConnected;
  safeMtu = blePeerMtu;
  portEXIT_CRITICAL(&bleMux);
  if (!connected) return;

  size_t chunkLimit = (safeMtu > 3) ? (size_t)(safeMtu - 3) : 20;
  if (chunkLimit < 20) chunkLimit = 20;

  // Fast path: send single-MTU packets immediately without queuing
  if (totalLen <= chunkLimit && bleTxTail == bleTxHead) {
    bleTxChar->setValue((uint8_t*)framedLine, totalLen);
    bleTxChar->notify();
    return;
  }

  // Enqueue multi-chunk payloads for non-blocking paced TX in loop()
  size_t cappedLen = (totalLen < LINE_BUF_SIZE) ? totalLen : (LINE_BUF_SIZE - 1);
  uint8_t nextHead = (uint8_t)((bleTxHead + 1) % BLE_TX_QUEUE_SLOTS);
  if (nextHead == bleTxTail) {
    // Drop oldest queued TX notification so fresh telemetry wins
    bleTxTail = (uint8_t)((bleTxTail + 1) % BLE_TX_QUEUE_SLOTS);
  }
  memcpy(bleTxQueue[bleTxHead].data, framedLine, cappedLen);
  bleTxQueue[bleTxHead].data[cappedLen] = '\0';
  bleTxQueue[bleTxHead].len = cappedLen;
  bleTxQueue[bleTxHead].offset = 0;
  bleTxHead = nextHead;
}

void pollBleTxQueue() {
  bool connected = false;
  uint16_t safeMtu = 23;
  portENTER_CRITICAL(&bleMux);
  connected = bleClientConnected;
  safeMtu = blePeerMtu;
  portEXIT_CRITICAL(&bleMux);

  if (!connected || bleTxChar == nullptr) {
    bleTxTail = bleTxHead;
    return;
  }
  if (bleTxTail == bleTxHead) return;

  unsigned long now = millis();
  if ((unsigned long)(now - lastBleTxChunkMs) < BLE_TX_CHUNK_INTERVAL_MS) {
    return;
  }
  lastBleTxChunkMs = now;

  BleTxFrame& frame = bleTxQueue[bleTxTail];
  size_t chunkLimit = (safeMtu > 3) ? (size_t)(safeMtu - 3) : 20;
  if (chunkLimit < 20) chunkLimit = 20;

  size_t chunkLen = frame.len - frame.offset;
  if (chunkLen > chunkLimit) chunkLen = chunkLimit;
  if (chunkLen > 0) {
    bleTxChar->setValue((uint8_t*)(frame.data + frame.offset), chunkLen);
    bleTxChar->notify();
    frame.offset += chunkLen;
  }
  if (frame.offset >= frame.len) {
    bleTxTail = (uint8_t)((bleTxTail + 1) % BLE_TX_QUEUE_SLOTS);
  }
}

void sendLineOverTcp(const char* framedLine, size_t totalLen) {
  for (uint8_t i = 0; i < MAX_TCP_CLIENTS; i++) {
    if (!tcpSlots[i].active) continue;
    if (!tcpSlots[i].client.connected()) {
      tcpSlots[i].client.stop();
      tcpSlots[i].active = false;
      tcpSlots[i].rxIdx = 0;
      continue;
    }
    tcpSlots[i].client.write((const uint8_t*)framedLine, totalLen);
  }
}

void emitBridgeLocalFeedback(const char* line) {
  char framed[LINE_BUF_SIZE];
  int n = snprintf(framed, sizeof(framed), "%s\n", line);
  if (n > 0) {
    size_t len = (size_t)min(n, (int)(sizeof(framed) - 1));
    sendLineOverTcp(framed, len);
    sendLineOverBle(framed, len);
    if (mqttClient.connected()) {
      mqttClient.publish(topicEvents, line, false);
    }
    Serial.printf("[BRIDGE->APP] %s\n", line);
  }
}

void onWiFiBridgeEvent(WiFiEvent_t event, WiFiEventInfo_t info) {
#ifdef ARDUINO_EVENT_WIFI_AP_STACONNECTED
  if (event == ARDUINO_EVENT_WIFI_AP_STACONNECTED) {
    Serial.printf(
      "[WIFI AP] Station joined (MAC %02X:%02X:%02X:%02X:%02X:%02X) | Active stations: %d\n",
      info.wifi_ap_staconnected.mac[0], info.wifi_ap_staconnected.mac[1],
      info.wifi_ap_staconnected.mac[2], info.wifi_ap_staconnected.mac[3],
      info.wifi_ap_staconnected.mac[4], info.wifi_ap_staconnected.mac[5],
      WiFi.softAPgetStationNum()
    );
  } else if (event == ARDUINO_EVENT_WIFI_AP_STADISCONNECTED) {
    Serial.printf(
      "[WIFI AP] Station left (MAC %02X:%02X:%02X:%02X:%02X:%02X) | Active stations: %d\n",
      info.wifi_ap_stadisconnected.mac[0], info.wifi_ap_stadisconnected.mac[1],
      info.wifi_ap_stadisconnected.mac[2], info.wifi_ap_stadisconnected.mac[3],
      info.wifi_ap_stadisconnected.mac[4], info.wifi_ap_stadisconnected.mac[5],
      WiFi.softAPgetStationNum()
    );
  }
#endif
}

void copyTrimmedField(char* dest, size_t destSize, const char* src) {
  strncpy(dest, src, destSize - 1);
  dest[destSize - 1] = '\0';
}

void connectWifiStation() {
  if (staSsid[0] == '\0') return;
  const char* passArg = (staPass[0] != '\0') ? staPass : nullptr;
  WiFi.begin(staSsid, passArg);
  lastWifiReconnectAttemptMs = millis();
}

bool handleWifiProvisioningCommand(const char* line) {
  if (strncmp(line, "WIFI:", 5) != 0) {
    return false;
  }

  char mutableBuf[LINE_BUF_SIZE];
  copyTrimmedField(mutableBuf, sizeof(mutableBuf), line + 5);

  bool ssidUpdated = false;
  bool mqttUpdated = false;

  char* savePtr = nullptr;
  char* token = strtok_r(mutableBuf, ",", &savePtr);
  while (token != nullptr) {
    char* eq = strchr(token, '=');
    if (eq != nullptr) {
      *eq = '\0';
      const char* key = token;
      const char* val = eq + 1;

      if (strcmp(key, "SSID") == 0) {
        if (strcmp(staSsid, val) != 0) {
          copyTrimmedField(staSsid, sizeof(staSsid), val);
          nvsPrefs.putString("sta_ssid", staSsid);
          ssidUpdated = true;
        }
      } else if (strcmp(key, "PASS") == 0) {
        if (strcmp(staPass, val) != 0) {
          copyTrimmedField(staPass, sizeof(staPass), val);
          nvsPrefs.putString("sta_pass", staPass);
          ssidUpdated = true;
        }
      } else if (strcmp(key, "BROKER") == 0) {
        if (strcmp(mqttBroker, val) != 0) {
          copyTrimmedField(mqttBroker, sizeof(mqttBroker), val);
          nvsPrefs.putString("mqtt_broker", mqttBroker);
          mqttUpdated = true;
        }
      } else if (strcmp(key, "PORT") == 0) {
        long p = strtol(val, nullptr, 10);
        if (p >= 1 && p <= 65535 && (uint16_t)p != mqttPort) {
          mqttPort = (uint16_t)p;
          nvsPrefs.putUShort("mqtt_port", mqttPort);
          mqttUpdated = true;
        }
      } else if (strcmp(key, "USER") == 0) {
        if (strcmp(mqttUser, val) != 0) {
          copyTrimmedField(mqttUser, sizeof(mqttUser), val);
          nvsPrefs.putString("mqtt_user", mqttUser);
          mqttUpdated = true;
        }
      } else if (strcmp(key, "PWD") == 0) {
        if (strcmp(mqttPass, val) != 0) {
          copyTrimmedField(mqttPass, sizeof(mqttPass), val);
          nvsPrefs.putString("mqtt_pass", mqttPass);
          mqttUpdated = true;
        }
      } else if (strcmp(key, "ID") == 0 && val[0] != '\0') {
        char sanitized[40];
        sanitizeDeviceId(val, sanitized, sizeof(sanitized));
        if (strcmp(deviceId, sanitized) != 0) {
          copyTrimmedField(deviceId, sizeof(deviceId), sanitized);
          nvsPrefs.putString("device_id", deviceId);
          mqttUpdated = true;
        }
      }
    }
    token = strtok_r(nullptr, ",", &savePtr);
  }

  Serial.printf(
    "[NVS] Provisioned SSID='%s', Broker='%s:%u', DeviceID='%s'\n",
    staSsid, mqttBroker, mqttPort, deviceId
  );

  if (ssidUpdated || mqttUpdated) {
    if (mqttClient.connected()) {
      mqttClient.publish(topicStatus, "OFFLINE", true);
      mqttClient.disconnect();
    }
  }

  if (ssidUpdated && staSsid[0] != '\0') {
    staConnectedLogged = false;
    WiFi.disconnect(false, false);
    connectWifiStation();
  }

  if (mqttUpdated) {
    rebuildMqttTopics();
    bindMqttClientTransport();
    lastMqttReconnectAttemptMs = 0; // Retry immediately once Wi-Fi STA is connected
  }

  emitBridgeLocalFeedback("ACK:WIFI_SAVED");
  return true;
}

void forwardCommandToUno(const char* sourceTag, const char* line) {
  if (line == nullptr || line[0] == '\0') return;

  // Reject remote WIFI: provisioning over MQTT so untrusted broker messages cannot hijack STA/broker creds
  if (strncmp(line, "WIFI:", 5) == 0) {
    if (strcmp(sourceTag, "MQTT") == 0) {
      Serial.println(F("[SEC] Ignored WIFI: provisioning command received via MQTT"));
      return;
    }
    handleWifiProvisioningCommand(line);
    return;
  }

  Serial2.print(line);
  Serial2.print('\n');
  Serial.printf("[TX->UNO via %s] %s\n", sourceTag, line);
}

void mqttCallback(char* topic, uint8_t* payload, unsigned int length) {
  if (payload == nullptr || length == 0) return;

  char cmdBuf[LINE_BUF_SIZE];
  unsigned int copyLen = (length < LINE_BUF_SIZE - 1) ? length : (LINE_BUF_SIZE - 1);
  memcpy(cmdBuf, payload, copyLen);
  cmdBuf[copyLen] = '\0';

  // Trim trailing CR/LF characters if present
  while (copyLen > 0 && (cmdBuf[copyLen - 1] == '\n' || cmdBuf[copyLen - 1] == '\r')) {
    cmdBuf[--copyLen] = '\0';
  }

  if (copyLen > 0) {
    forwardCommandToUno("MQTT", cmdBuf);
  }
}

void pollCloudMqtt() {
  if (staSsid[0] == '\0' || mqttBroker[0] == '\0') return;

  unsigned long now = millis();
  if (WiFi.status() != WL_CONNECTED) {
    staConnectedLogged = false;
    if ((unsigned long)(now - lastWifiReconnectAttemptMs) >= WIFI_RETRY_INTERVAL_MS) {
      connectWifiStation();
    }
    return;
  }

  if (!staConnectedLogged) {
    staConnectedLogged = true;
    Serial.printf("[WIFI] Station connected -> LAN IP %s:%u\n", WiFi.localIP().toString().c_str(), TCP_PORT);
  }

  if (!mqttClient.connected()) {
    if ((unsigned long)(now - lastMqttReconnectAttemptMs) >= MQTT_RETRY_INTERVAL_MS) {
      lastMqttReconnectAttemptMs = now;
      char clientId[64];
      snprintf(clientId, sizeof(clientId), "esp32-%s-%04X", deviceId, (unsigned int)(ESP.getEfuseMac() & 0xFFFF));

      bool connected = (mqttUser[0] != '\0')
        ? mqttClient.connect(clientId, mqttUser, mqttPass, topicStatus, 1, true, "OFFLINE")
        : mqttClient.connect(clientId, topicStatus, 1, true, "OFFLINE");

      if (connected) {
        mqttClient.publish(topicStatus, "ONLINE", true);
        mqttClient.subscribe(topicCmd, 1);
        Serial.printf("[MQTT] Connected to %s:%u | Subscribed: %s\n", mqttBroker, mqttPort, topicCmd);
      } else {
        Serial.printf("[MQTT] Connect failed rc=%d (retrying)\n", mqttClient.state());
      }
    }
    return;
  }

  mqttClient.loop();
}

void pollBleCommands() {
  char localLine[LINE_BUF_SIZE];
  while (true) {
    bool hasLine = false;
    portENTER_CRITICAL(&bleMux);
    if (bleQueueTail != bleQueueHead) {
      strncpy(localLine, bleReadyLines[bleQueueTail], LINE_BUF_SIZE);
      localLine[LINE_BUF_SIZE - 1] = '\0';
      bleQueueTail = (uint8_t)((bleQueueTail + 1) % BLE_CMD_QUEUE_SLOTS);
      hasLine = true;
    }
    portEXIT_CRITICAL(&bleMux);

    if (!hasLine) break;
    forwardCommandToUno("BLE", localLine);
  }

  bool bleConnEvt = false;
  bool bleDiscEvt = false;
  bool restartAdv = false;
  unsigned long restartAt = 0;
  portENTER_CRITICAL(&bleMux);
  bleConnEvt = bleJustConnected;
  bleJustConnected = false;
  bleDiscEvt = bleJustDisconnected;
  bleJustDisconnected = false;
  restartAdv = bleNeedsRestartAdv;
  restartAt = bleAdvRestartAtMs;
  if (restartAdv && (long)(millis() - restartAt) >= 0) {
    bleNeedsRestartAdv = false;
  } else {
    restartAdv = false;
  }
  portEXIT_CRITICAL(&bleMux);

  if (bleConnEvt) {
    emitBridgeLocalFeedback("ACK:BLE_CONNECTED");
    if (lastTelemetryLen > 0) {
      sendLineOverBle(lastTelemetryFrame, lastTelemetryLen);
    }
    Serial2.println(F("REFRESH"));
  }
  if (bleDiscEvt) {
    emitBridgeLocalFeedback("ACK:BLE_DISCONNECTED");
  }

  if (restartAdv) {
    BLEDevice::startAdvertising();
    Serial.println(F("[BLE] Advertising resumed"));
  }
}

void acceptNewTcpClients() {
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
  if (chosenSlot < 0) {
    chosenSlot = (int)nextTcpEvictSlot;
    nextTcpEvictSlot = (uint8_t)((nextTcpEvictSlot + 1) % MAX_TCP_CLIENTS);
    Serial.printf("[TCP] Evicting oldest slot %d for reconnecting client\n", chosenSlot);
  }

  if (tcpSlots[chosenSlot].active) {
    tcpSlots[chosenSlot].client.stop();
  }
  tcpSlots[chosenSlot].client = incoming;
  tcpSlots[chosenSlot].active = true;
  tcpSlots[chosenSlot].rxIdx = 0;
  tcpSlots[chosenSlot].rxOverflow = false;
  Serial.printf(
    "[TCP] Client connected on slot %d (%s)\n",
    chosenSlot,
    incoming.remoteIP().toString().c_str()
  );

  emitBridgeLocalFeedback("ACK:WIFI_CONNECTED");
  if (lastTelemetryLen > 0) {
    tcpSlots[chosenSlot].client.write((const uint8_t*)lastTelemetryFrame, lastTelemetryLen);
  }
  Serial2.println(F("REFRESH"));
}

void pollTcpCommands() {
  acceptNewTcpClients();

  for (uint8_t i = 0; i < MAX_TCP_CLIENTS; i++) {
    if (!tcpSlots[i].active) continue;
    WiFiClient& client = tcpSlots[i].client;

    if (!client.connected()) {
      client.stop();
      tcpSlots[i].active = false;
      tcpSlots[i].rxIdx = 0;
      tcpSlots[i].rxOverflow = false;
      Serial.printf("[TCP] Client slot %u closed\n", i);
      emitBridgeLocalFeedback("ACK:WIFI_DISCONNECTED");
      continue;
    }

    uint16_t budget = 0;
    while (client.available() > 0 && budget < MAX_TCP_BYTES_PER_POLL) {
      int byteVal = client.read();
      if (byteVal < 0) break;
      budget++;
      char ch = (char)byteVal;
      if (ch == '\r') continue;
      if (ch == '\n') {
        if (tcpSlots[i].rxOverflow) {
          tcpSlots[i].rxOverflow = false;
          tcpSlots[i].rxIdx = 0;
          continue;
        }
        tcpSlots[i].rxBuf[tcpSlots[i].rxIdx] = '\0';
        if (tcpSlots[i].rxIdx > 0) {
          forwardCommandToUno("TCP", tcpSlots[i].rxBuf);
        }
        tcpSlots[i].rxIdx = 0;
      } else if (tcpSlots[i].rxOverflow) {
        continue;
      } else if (tcpSlots[i].rxIdx < LINE_BUF_SIZE - 1) {
        tcpSlots[i].rxBuf[tcpSlots[i].rxIdx++] = ch;
      } else {
        tcpSlots[i].rxOverflow = true;
        tcpSlots[i].rxIdx = 0;
      }
    }
  }
}

void pollUnoTelemetry() {
  while (Serial2.available() > 0) {
    char ch = (char)Serial2.read();
    if (ch == '\r') continue;
    if (ch == '\n') {
      if (unoLineOverflow) {
        unoLineOverflow = false;
        unoLineIdx = 0;
        continue;
      }
      if (unoLineIdx > 0) {
        unoLineBuf[unoLineIdx] = '\n';
        unoLineBuf[unoLineIdx + 1] = '\0';
        size_t framedLen = (size_t)(unoLineIdx + 1);
        if (strncmp(unoLineBuf, "DATA,", 5) == 0 && framedLen < LINE_BUF_SIZE) {
          memcpy(lastTelemetryFrame, unoLineBuf, framedLen);
          lastTelemetryFrame[framedLen] = '\0';
          lastTelemetryLen = framedLen;
        }

        sendLineOverTcp(unoLineBuf, framedLen);
        sendLineOverBle(unoLineBuf, framedLen);

        unoLineBuf[unoLineIdx] = '\0';
        if (mqttClient.connected()) {
          if (strncmp(unoLineBuf, "DATA,", 5) == 0) {
            // Publish telemetry (QoS 0, retained = true for instant state when app opens)
            mqttClient.publish(topicTelemetry, unoLineBuf, true);
          } else {
            // Publish ACK / ERR notifications
            mqttClient.publish(topicEvents, unoLineBuf, false);
          }
        }
        Serial.printf("[RX<-UNO] %s\n", unoLineBuf);
      }
      unoLineIdx = 0;
    } else if (unoLineOverflow) {
      continue;
    } else if (unoLineIdx < LINE_BUF_SIZE - 2) {
      unoLineBuf[unoLineIdx++] = ch;
    } else {
      unoLineOverflow = true;
      unoLineIdx = 0;
    }
  }
}

void loadNvsConfiguration() {
  nvsPrefs.begin("agropulse", false);
  String sSsid = nvsPrefs.getString("sta_ssid", "");
  String sPass = nvsPrefs.getString("sta_pass", "");
  String sBroker = nvsPrefs.getString("mqtt_broker", "broker.hivemq.com");
  mqttPort = nvsPrefs.getUShort("mqtt_port", 8883);
  String sUser = nvsPrefs.getString("mqtt_user", "");
  String sPwd = nvsPrefs.getString("mqtt_pass", "");
  String sId = nvsPrefs.getString("device_id", "agropulse-01");

  copyTrimmedField(staSsid, sizeof(staSsid), sSsid.c_str());
  copyTrimmedField(staPass, sizeof(staPass), sPass.c_str());
  copyTrimmedField(mqttBroker, sizeof(mqttBroker), sBroker.c_str());
  copyTrimmedField(mqttUser, sizeof(mqttUser), sUser.c_str());
  copyTrimmedField(mqttPass, sizeof(mqttPass), sPwd.c_str());
  if (sId.length() > 0) {
    sanitizeDeviceId(sId.c_str(), deviceId, sizeof(deviceId));
  }

  rebuildMqttTopics();
}

void setupBleUart() {
  BLEDevice::init(BLE_DEVICE_NAME);
  BLEDevice::setMTU(247);

  bleServer = BLEDevice::createServer();
  bleServer->setCallbacks(new BridgeServerCallbacks());

  BLEService* service = bleServer->createService(NUS_SERVICE_UUID);
  bleTxChar = service->createCharacteristic(
    NUS_TX_CHAR_UUID,
    BLECharacteristic::PROPERTY_NOTIFY
  );
  bleTxChar->addDescriptor(new BLE2902());

  BLECharacteristic* rxChar = service->createCharacteristic(
    NUS_RX_CHAR_UUID,
    BLECharacteristic::PROPERTY_WRITE | BLECharacteristic::PROPERTY_WRITE_NR
  );
  rxChar->setCallbacks(new BridgeRxCallbacks());

  service->start();

  BLEAdvertising* advertising = BLEDevice::getAdvertising();
  advertising->addServiceUUID(NUS_SERVICE_UUID);
  advertising->setScanResponse(true);
  advertising->setMinPreferred(0x06);
  advertising->setMinPreferred(0x12);
  BLEDevice::startAdvertising();

  Serial.printf("[BLE] Advertising Nordic UART as '%s'\n", BLE_DEVICE_NAME);
}

void setupWifiAndCloud() {
  IPAddress apIp(192, 168, 4, 1);
  IPAddress apGateway(192, 168, 4, 1);
  IPAddress apMask(255, 255, 255, 0);

  WiFi.onEvent(onWiFiBridgeEvent);
  WiFi.mode(WIFI_AP_STA);
  WiFi.setSleep(false);
  WiFi.softAPConfig(apIp, apGateway, apMask);
  bool apOk = WiFi.softAP(AP_SSID, AP_PASS, 1, 0, MAX_TCP_CLIENTS);

  Serial.printf(
    "[WIFI] SoftAP '%s' %s -> IP %s:%u\n",
    AP_SSID,
    apOk ? "ready" : "failed",
    WiFi.softAPIP().toString().c_str(),
    TCP_PORT
  );

  if (staSsid[0] != '\0') {
    connectWifiStation();
    Serial.printf("[WIFI] Joining farm router '%s'...\n", staSsid);
  } else {
    Serial.println(F("[WIFI] Station SSID empty (provision over BLE/TCP via WIFI:SSID=...,BROKER=...,ID=...)"));
  }

  for (uint8_t i = 0; i < MAX_TCP_CLIENTS; i++) {
    tcpSlots[i].active = false;
    tcpSlots[i].rxIdx = 0;
    tcpSlots[i].rxOverflow = false;
  }

  tcpServer.begin();
  tcpServer.setNoDelay(true);

  mqttClient.setCallback(mqttCallback);
  bindMqttClientTransport();
}

void setup() {
  Serial.begin(115200);
  Serial2.setRxBufferSize(1024);
  Serial2.begin(UNO_BAUD, SERIAL_8N1, UNO_RX_PIN, UNO_TX_PIN);

  Serial.println(F("\n=== AgroPulse ESP32 Hybrid Wireless Bridge ==="));
  loadNvsConfiguration();
  setupBleUart();
  setupWifiAndCloud();
  Serial.println(F("[UART2] Bridging Arduino Uno on GPIO16(RX)/GPIO17(TX) @ 9600 baud"));
}

void loop() {
  pollBleCommands();
  pollTcpCommands();
  pollUnoTelemetry();
  pollBleTxQueue();
  pollCloudMqtt();
  yield();
}
