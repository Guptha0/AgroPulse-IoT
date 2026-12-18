<div align="center">

<img src="assets/branding/agropulse_logo.png" alt="AgroPulse IoT Logo" width="132" />

# AgroPulse IoT

**End-to-End Automated Greenhouse & Water-Tank Telemetry, Control & Agronomy Platform**

*Deterministic Edge Control (`Arduino Uno`) · Tri-Path Wireless Bridge (`ESP32`) · Multilingual Offline-First Mobile Client (`Flutter`)*

<p>
  <img src="https://img.shields.io/badge/Flutter-3.41.2-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter 3.41.2" />
  <img src="https://img.shields.io/badge/Dart-3.11.0-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart 3.11.0" />
  <img src="https://img.shields.io/badge/Arduino_Uno-ATmega328P-00979D?style=for-the-badge&logo=arduino&logoColor=white" alt="Arduino Uno" />
  <img src="https://img.shields.io/badge/ESP32-BLE_%7C_TCP_%7C_MQTT-E7352C?style=for-the-badge&logo=espressif&logoColor=white" alt="ESP32 Bridge" />
  <img src="https://img.shields.io/badge/MQTT-TLS_8883_%2B_LWT-660066?style=for-the-badge&logo=eclipse-mosquitto&logoColor=white" alt="MQTT TLS 8883" />
  <img src="https://img.shields.io/badge/L10n-EN_%7C_KN_%7C_HI_%7C_TE_(773_keys)-10B981?style=for-the-badge" alt="Multilingual 773 Keys" />
  <img src="https://img.shields.io/badge/APK_arm64--v8a-19.1_MB_(R8)-3DDC84?style=for-the-badge&logo=android&logoColor=black" alt="Release APK 19.1 MB" />
</p>

[Architecture](#system-architecture) · [Transport Matrix](#transport--control-planes) · [Wire Protocol](#wire-protocol--command-contract) · [Hardware & BOM](#hardware-pinout--protection-bom) · [Mobile Platform](#mobile-platform--agronomy-engine) · [Build & Release](#devops-build-test--release-runbook) · [Repository Map](#repository-structure)

</div>

---

## Overview

**AgroPulse IoT** is a resilient, field-hardened irrigation automation stack engineered across three coordinated tiers:

| Layer | Runtime Target | Core Responsibilities |
| --- | --- | --- |
| **Edge Real-Time Controller** | Arduino Uno (`ATmega328P`) | Non-blocking `millis()` ADC averaging, Active-LOW relay control (`D7`/`D8`), continuous dry-run interlock, `2s` AVR watchdog (`WDTO_2S`), EEPROM persistence (`0xA650`), `1 Hz` SSD1306 OLED status |
| **Hybrid Wireless Gateway** | ESP32 DevKit (`Serial2 @ 9600`) | Transparent `\n`-framed bridge across **BLE Nordic UART**, **Wi-Fi SoftAP TCP (`8888`)**, and **Cloud MQTT (`8883` TLS / `1883`)** with LWT (`OFFLINE`) and NVS credential provisioning (`WIFI:...`) |
| **Farmer Mobile Client** | Flutter (`Android`, `minSdk 21`) | Tri-transport switcher, `4s` stale-telemetry watchdog + auto-recovery, live `Open-Meteo` FAO-56 $ET_0$ rain-skip advisories, `15` crop guides + Custom Crop DB, `System/Light/Dark` themes, `en`/`kn`/`hi`/`te` runtime switching |

---

## System Architecture

```mermaid
flowchart LR
    subgraph EDGE["Edge Real-Time Layer (Arduino Uno)"]
        direction TB
        SOIL["A0: Capacitive Soil Sensor"] --> UNO["ATmega328P Control Loop (WDT 2s + EEPROM 0xA650)"]
        TANK["A1: Water Tank Level Sensor"] --> UNO
        BTNS["D2 / D3: Physical Override Buttons"] --> UNO
        UNO --> OLED["A4 / A5: SSD1306 OLED 0x3C"]
        UNO --> RELAY["D7 / D8: Active-LOW Relays + JD-VCC PSU + 1N4007"]
    end

    UNO -- "D11 TX → 1k/2k Divider (5V→3.3V) → GPIO16 RX2" --> ESP["ESP32 Wireless Bridge (Serial2 9600 baud)"]
    ESP -- "GPIO17 TX2 → D10 RX" --> UNO

    subgraph GATEWAY["ESP32 Tri-Path Transport Plane"]
        direction TB
        ESP --> BLE["BLE Nordic UART (AgroPulse-ESP32)"]
        ESP --> TCP["Wi-Fi SoftAP TCP (AgroPulse-AP 192.168.4.1:8888)"]
        ESP --> MQTT["Wi-Fi STA → Cloud MQTT (TLS 8883 + LWT)"]
    end

    subgraph MOBILE["Flutter Client (AgroPulse IoT)"]
        direction TB
        BLE --> APP["GreenhouseController (Stale 4s Watchdog + Auto-Heal)"]
        TCP --> APP
        MQTT --> APP
        APP --> UI["4-Tab Material 3 UI (EN / KN / HI / TE + ThemeMode)"]
        APP --> CACHE["SharedPreferences + Telemetry History Ring Buffer"]
    end

    subgraph CLOUD["External Intelligence (Online Mode)"]
        direction TB
        METEO["Open-Meteo API (Live Weather + FAO-56 ET0)"] --> APP
        WIKI["Wikipedia REST Summary + Live Agronomy"] --> APP
    end
```

---

## Transport & Control Planes

`GreenhouseController` abstracts hardware communication behind a unified `GreenhouseTransport` interface with `LineFramingDecoder` (`1024`-char guard against unterminated serial noise):

| Mode | Range | Default Endpoint / Identifiers | Framing & Direction | Best For |
| --- | --- | --- | --- | --- |
| **Internet Cloud (MQTT)** | Global (`4G/5G/Wi-Fi`) | Broker `broker.hivemq.com:8883` (`TLS`), Device ID `agropulse-01` | `agropulse/{id}/telemetry`, `/events`, `/status`, `/cmd` | Off-site monitoring & remote pump actuation |
| **Local Wi-Fi (TCP)** | Short-Range LAN / AP | SoftAP `AgroPulse-AP` (`12345678`), `192.168.4.1:8888` | Raw `\n`-delimited socket stream (`MAX_TCP_CLIENTS = 4`) | Direct field access with `WifiNetworkBinder` LAN routing |
| **Bluetooth (BLE GATT)** | Short-Range Direct | Advertised Name `AgroPulse-ESP32`, Service `6E400001-...` | Nordic UART RX `6E400002-...` / TX `6E400003-...` | Zero-Wi-Fi greenhouse bench & box commissioning |
| **Demo Simulator** | Offline In-App | `SimulatedGreenhouseTransport` (`4` farm scenarios) | Synthesized `1 Hz` telemetry + full safety interlock parity | UI verification, farmer training, hardware-free QA |

<details>
<summary><strong>Reliability, Self-Healing & Diagnostics Mechanics (Verified Constants)</strong></summary>

* **Stale Telemetry Watchdog (`staleTelemetryTimeout = 4s`):** Marks telemetry stale if no valid `DATA,` frame arrives within `4 seconds` and surfaces a recovery alert.
* **Automatic Self-Heal (`selfHealCooldown = 8s`):** Emits `REFRESH\n` / `PING\n` recovery probes automatically on transport hiccups or stale streams without tearing down healthy UI state.
* **Bounded Auto-Reconnect (`reconnectBaseDelay = 3s`, `maxReconnectAttempts = 5`):** Retries unexpected disconnects cleanly and logs every transition.
* **Contextual Error Help (`ErrorHelpSheet`):** Dedicated 3-step localized remediation guides for `wifiUnreachable`, `bluetoothDisconnected`, `dryRunLockout`, `staleTelemetry`, `commandTimeout`, and `malformedFrame`.
* **In-App Bug Reporter (`BugReportSheet`):** Packages active transport, last error, `20` recent serial/log lines, active locale/theme, and OS info with 1-tap clipboard copy and native Android `ACTION_SEND` (`com.greenhouse.iot/diagnostics`).

</details>

---

## Wire Protocol & Command Contract

All transports carry the identical newline-terminated (`\n`) ASCII protocol at `9600` baud on the `Arduino Uno <-> ESP32` link:

### 1. Telemetry & Event Stream (`Controller -> App`)

```text
DATA,soilPct:<0..100>,soilRaw:<0..1023>,soilStat:<DRY|OPTIMAL|WET>,tankRaw:<0..1023>,tankStat:<EMPTY|LOW|MEDIUM|FULL>,pump1:<0|1>,pump2:<0|1>,mode:<AUTO|MANUAL>\n
```

| Prefix / Event | Origin | Meaning |
| --- | --- | --- |
| `DATA,...` | Uno (`1000 ms` cadence) | Full state snapshot (`soilPct`, `soilRaw`, `soilStat`, `tankRaw`, `tankStat`, `pump1`, `pump2`, `mode`) |
| `ACK:MODE=AUTO\|MANUAL` | Uno | Mode transition confirmed |
| `ACK:PUMP1=0\|1` / `ACK:PUMP2=0\|1` | Uno | Relay actuation confirmed (`MANUAL` mode) |
| `ACK:CFG_UPDATED` / `ACK:CAL_UPDATED` | Uno | Thresholds or ADC calibration validated & committed to EEPROM (`0xA650`) |
| `ACK:REFRESH` / `ACK:PONG` | Uno | Immediate out-of-band `DATA,` emission triggered |
| `ACK:WIFI_SAVED` | ESP32 | NVS Wi-Fi & MQTT credentials persisted; Station/MQTT reconnect initiated |
| `ERR:DRY_RUN_LOCKOUT` | Uno | Hardware interlock shut Pump 1 off (`tankRaw <= 100`, clear hysteresis `>= 120`) |
| `ERR:IGNORED_IN_AUTO` | Uno | Manual `PUMP1:` / `PUMP2:` rejected while controller is in `AUTO` mode |
| `ERR:CMD_TOO_LONG` / `ERR:UNKNOWN_CMD` | Uno | Frame overflow guard (`RX_BUF_SIZE` / unparseable token) |

### 2. App Commands & ESP32 Provisioning (`App -> Controller`)

| Command Frame | Target | Validation / Behavior |
| --- | --- | --- |
| `MODE:AUTO\n` / `MODE:MANUAL\n` | Uno | Switches automation state machine |
| `PUMP1:1\n` / `PUMP1:0\n` | Uno | Actuates Irrigation Relay `D7` (blocked by dry-run lockout if `tankRaw <= 100`) |
| `PUMP2:1\n` / `PUMP2:0\n` | Uno | Actuates Tank Refill Relay `D8` in `MANUAL` mode |
| `CFG:SOIL_START=<int>,SOIL_STOP=<int>,TANK_LOW=<int>,TANK_FULL=<int>\n` | Uno | Updates automation bounds + saves to EEPROM |
| `CAL:DRY_RAW=<int>,WET_RAW=<int>\n` | Uno | Updates ADC soil calibration + saves to EEPROM |
| `REFRESH\n` / `PING\n` | Uno | Requests immediate `DATA,` telemetry emission |
| `WIFI:SSID=<ssid>,PASS=<pass>,BROKER=<host>,PORT=<port>,USER=<user>,PWD=<pwd>,ID=<id>\n` | ESP32 | Intercepted by ESP32 (`Preferences` NVS) — configures long-range Wi-Fi STA + MQTT |

### 3. Cloud MQTT Topic Namespace (`agropulse/{deviceId}/...`)

| Topic | Direction | QoS | Retained | Payload |
| --- | --- | --- | --- | --- |
| `agropulse/{deviceId}/telemetry` | ESP32 -> App | `0` | `true` | Latest `DATA,...` snapshot |
| `agropulse/{deviceId}/events` | ESP32 -> App | `0` | `false` | `ACK:*` and `ERR:*` control events |
| `agropulse/{deviceId}/status` | ESP32 -> App | `1` | `true` | `"ONLINE"` on connect / `"OFFLINE"` via MQTT LWT |
| `agropulse/{deviceId}/cmd` | App -> ESP32 | `1` | `false` | Outbound command lines forwarded verbatim to `Serial2` |

---

## Hardware Pinout & Protection BOM

> [!WARNING]
> **Voltage Level & Inductive Back-EMF Protection:** Never wire Arduino Uno `D11` (`5V TX`) directly into ESP32 `GPIO16` (`3.3V RX2`) without a **`1 kΩ` / `2 kΩ` resistor divider**. Power pumps and relay coils (`JD-VCC`, jumper removed) from a **dedicated external `5V–12V` PSU**—never from the Uno `5V` pin.

> [!IMPORTANT]
> **Clean Boot & Continuous Dry-Run Interlock:** `firmware/greenhouse_uno_complete/greenhouse_uno_complete.ino` latches `digitalWrite(pin, HIGH)` (`RELAY_OFF_LEVEL`) **before** `pinMode(pin, OUTPUT)` on boot, checks `tankRaw <= 100` (`clear >= 120`) on **every** loop iteration in both `AUTO` and `MANUAL` modes, and runs an AVR `2s` watchdog (`WDTO_2S`).

### Pin Mapping (`Arduino Uno <-> ESP32 <-> Peripherals`)

| Uno Pin | Function / Connected Hardware | Electrical & Firmware Notes |
| --- | --- | --- |
| `A0` | Capacitive Soil Moisture Sensor (`AO`) | `8`-sample rolling ADC average (`0–1023`, default `Dry: 1023`, `Wet: 300`); waterproof upper PCB |
| `A1` | Analog Water Tank Level Sensor (`S`) | `0–1023` ADC; `<= 100` triggers hardware `EMPTY` dry-run lockout (clears at `>= 120`) |
| `D2` | Physical Push-Button 1 *(Optional)* | `INPUT_PULLUP` to `GND` (`50 ms` debounce) — toggles Pump 1 manually |
| `D3` | Physical Push-Button 2 *(Optional)* | `INPUT_PULLUP` to `GND` — short press toggles Pump 2; `1.5s` hold restores `AUTO` |
| `D7` | Relay 1 `IN` — Soil Irrigation Pump | Active-LOW (`JD-VCC` isolated); place `1N4007` diode + `100µF–470µF` & `0.1µF` caps across pump |
| `D8` | Relay 2 `IN` — Tank Refill Pump | Active-LOW (`JD-VCC` isolated); place `1N4007` diode + `100µF–470µF` & `0.1µF` caps across pump |
| `A4` / `A5` | SSD1306 `128x64` I2C OLED (`0x3C`) | `400 kHz` I2C with `25 ms` Wire timeout; refreshed at `1000 ms` with UART drain guards |
| `D10` (`RX`) | ESP32 `GPIO17` (`TX2`) | `9600` baud `SoftwareSerial` link from ESP32 |
| `D11` (`TX`) | ESP32 `GPIO16` (`RX2`) | **Through `1 kΩ / 2 kΩ` voltage divider (`5V -> 3.3V`)** |

---

## Mobile Platform & Agronomy Engine

- **Multilingual Zero-Restart Runtime Switching (`773` ARB Keys):** Complete UI, diagnostics, pump alerts, and crop agronomy localized across **English (`en`)**, **Kannada (`ಕನ್ನಡ`, `kn`)**, **Hindi (`हिन्दी`, `hi`)**, and **Telugu (`తెలుగు`, `te`)** via a persistent header Language Pill.
- **Sun-Readable Light, Dark & System Themes:** `ThemeMode` switcher (`System Default` / `Light` / `Dark`) in Settings backed by semantic `AgroThemeTokens` and `SharedPreferences`.
- **15 Built-in Irrigated Crops + Custom Crop Creator:**
  - *Vegetables & Roots:* `Tomato`, `Chili`, `Okra`, `Brinjal`, `Cucumber`, `Onion`, `Potato`, `Cauliflower`, `Carrot`
  - *Leafy Greens:* `Spinach`, `Cabbage`
  - *Fruits & Field Crops:* `Banana`, `Papaya`, `Sugarcane`, `Maize`
  - *Custom Crops:* User-defined crops with category, Start/Stop `%` (`stop >= start + 5` hysteresis guard), persistent JSON storage, full `CropDetailScreen` view, and 1-tap **"Apply to My Controller"**.
- **FAO-56 CROPWAT & Offline Visual Media:**
  - Enriched by [tools/fetch_crop_agronomy.py](tools/fetch_crop_agronomy.py) (FAO-56 Tables `12`/`22`/`23`, OpenPlantbook, Trefle) into [tools/crop_agronomy_enriched.json](tools/crop_agronomy_enriched.json).
  - Real compressed WebP media pipeline ([tools/fetch_crop_photos.py](tools/fetch_crop_photos.py)): `15` crop photos (`193.6 KB`) + `18` zoomable disease symptom photos (`252.9 KB`) + app branding (`379.6 KB`), **`845,802` bytes (`~826 KB`) total** across `34` assets.
  - Built-in **Field Water & Pump Runtime Calculator** computing daily $ET_c$, liters/day, cycle runtime (minutes), and irrigation interval (days) from live Open-Meteo $ET_0$ (default presets: `Bengaluru`, `Mysuru`, `Hyderabad`, `Pune`, `New Delhi`) with automated rain-skip alerts when `next12hRainProb > 60%` or `rain > 5.0 mm`.

---

## DevOps Build, Test & Release Runbook

### 1. Firmware Flashing Checklist

| Sketch | Board Target | Required Libraries & Critical IDE Settings |
| --- | --- | --- |
| [greenhouse_uno_complete.ino](firmware/greenhouse_uno_complete/greenhouse_uno_complete.ino) | `Arduino Uno` | `Adafruit GFX Library`, `Adafruit SSD1306`, built-in `Wire`, `EEPROM`, `SoftwareSerial`, `<avr/wdt.h>` |
| [esp32_bridge.ino](firmware/esp32_bridge/esp32_bridge.ino) | `ESP32 Dev Module` | `PubSubClient` (Nick O'Leary) + Espressif `WiFi`, `WiFiClientSecure`, `Preferences`, `BLE*` · **Partition Scheme: `Huge APP (3MB No OTA/1MB SPIFFS)`** · Serial `115200` baud |
| [esp32_usb_safe_test.ino](firmware/esp32_usb_safe_test/esp32_usb_safe_test.ino) | `ESP32 Dev Module` | USB-only bench simulator (`BLE` + `SoftAP TCP`) — **Partition Scheme: `Huge APP (3MB No OTA/1MB SPIFFS)`** |

> [!TIP]
> The ESP32 BLE + Wi-Fi + TLS stack exceeds the default `1.25 MB` app partition. Always select **`Huge APP (3MB No OTA/1MB SPIFFS)`** in Arduino IDE / PlatformIO before compiling either ESP32 sketch.

### 2. Local Verification & CI Pipeline (`Flutter 3.41.2` / `Dart 3.11.0`)

```powershell
# 1. Resolve Dart/Flutter dependencies & regenerate 4-locale localizations
flutter pub get
flutter gen-l10n

# 2. Validate ARB key & placeholder parity across en / kn / hi / te (optional Python sanity check)
python -c "import json; langs=['en','kn','hi','te']; d={l:{k for k in json.load(open(f'lib/l10n/app_{l}.arb',encoding='utf-8')) if not k.startswith('@')} for l in langs}; print({l:len(d['en']^d[l]) for l in langs})"

# 3. Static analysis (must report zero issues)
flutter analyze

# 4. Run full automated unit & widget test suite (25 tests)
flutter test -r expanded

# 5. Build R8-shrunk, obfuscated split-ABI Android release APKs
flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/app/outputs/symbols
```

*(Note: If an HTTP proxy is active on Windows without `NO_PROXY`, set `$env:NO_PROXY="localhost,127.0.0.1,::1"` before running `flutter test`.)*

### 3. Release Build Optimization & Artifact Matrix

Configured in [android/app/build.gradle.kts](android/app/build.gradle.kts) & [android/app/proguard-rules.pro](android/app/proguard-rules.pro) with `isMinifyEnabled = true`, `isShrinkResources = true`, `resConfigs("en", "kn", "hi", "te")`, Dart `--obfuscate`, and `--split-per-abi`:

| Build Artifact | Architecture | Observed Size | Distribution Target |
| --- | --- | --- | --- |
| `app-debug.apk` | Universal (Debug) | `157.11 MB` | Unoptimized baseline (dev/emulator debugging) |
| **`app-arm64-v8a-release.apk`** | **64-bit ARM (`arm64-v8a`)** | **`19.1 MB`** | **Recommended for modern Android devices (`~87.8%` size reduction)** |
| `app-armeabi-v7a-release.apk` | 32-bit ARM (`armeabi-v7a`) | `16.81 MB` | Older 32-bit Android phones |
| `app-x86_64-release.apk` | `x86_64` | `20.48 MB` | Android `x86_64` emulators / Chromebooks |

<details>
<summary><strong>Test Suite Coverage (25 Passing Tests) & Android Manifest Permissions</strong></summary>

* **`test/serial_protocol_test.dart` (`7` tests)** — `LineFramingDecoder` chunk/CRLF reassembly, overflow drop guard, `DATA,` frame parsing, dry-run detection (`<= 100`), command encoding (`MODE`, `PUMP1`, `PUMP2`, `CFG`), hysteresis & safety bounds.
* **`test/bridge_and_staleness_test.dart` (`7` tests)** — `AgroPulse-ESP32` BLE classification, `WifiTcpTransport` fragmented frame reconnects, `ERR:DRY_RUN_LOCKOUT` & `ACK:` log surfacing, `>4s` stale telemetry watchdog, auto-reconnect & `REFRESH`, optimistic `setMode` + timeout self-heal, Custom Crop hysteresis & diagnostics.
* **`test/cloud_weather_cropwat_test.dart` (`5` tests)** — `MqttCloudTransport` QoS1/LWT routing, NVS `WIFI:...` command sanitization, `OpenMeteoService` FAO $ET_0$ + rain-skip thresholds (`>60%` / `>5 mm`), `TelemetryHistoryRepository` 24h/7d ring buffer, 15-crop WebP assets & 4-stage CROPWAT math.
* **`test/widget_test.dart` (`6` tests)** — Simulator dry-run enforcement, dual Wi-Fi/BT header, live `EN`/`KN`/`HI`/`TE` runtime translation, `ThemeMode` System/Light/Dark persistence on `360dp`, header refresh + auto-reconnect, connected mode/pump buttons, Error Help sheet, Custom Crop lifecycle, Bug Report copy.
* **Android Permissions (`minSdk 21`):**
  * Android `<= 11` (API `<= 30`): `BLUETOOTH`, `BLUETOOTH_ADMIN`, `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`
  * Android `12+` (API `31+`): `BLUETOOTH_SCAN` (`neverForLocation`), `BLUETOOTH_CONNECT`
  * Networking: `INTERNET`, `ACCESS_NETWORK_STATE`, `ACCESS_WIFI_STATE`, `CHANGE_NETWORK_STATE`, `android:usesCleartextTraffic="true"` (local `192.168.4.1:8888` TCP socket support)

</details>

---

## Repository Structure

```text
AgroPulse-IoT/
├── android/                        # Kotlin Method/EventChannel bridges (BLE/Classic BT, Wi-Fi binder, diagnostics share) + R8/ProGuard
├── assets/
│   ├── branding/                   # AgroPulse circular app logo & launcher source asset
│   ├── crops/                      # 15 compressed 480x320 WebP crop photos (193.6 KB)
│   └── diseases/                   # 18 compressed 480x320 WebP disease symptom photos (252.9 KB)
├── firmware/
│   ├── greenhouse_uno_complete/    # Production Arduino Uno firmware (OLED, EEPROM, WDT, D2/D3 buttons, dry-run lockout)
│   ├── esp32_bridge/               # Production ESP32 Tri-Path Bridge (BLE NUS + SoftAP TCP + Cloud MQTT TLS + NVS config)
│   ├── esp32_usb_safe_test/        # Hardware-free ESP32 USB bench simulator sketch
│   └── greenhouse_serial_parser_snippet.ino
├── lib/
│   ├── app/                        # MaterialApp bootstrap & light/dark AgroThemeTokens
│   ├── core/                       # Models (crop catalog, telemetry, MQTT, thresholds, weather) & serial framing/protocol
│   ├── l10n/                       # 4 ARB locales (en, kn, hi, te · 773 keys) + generated localizations
│   ├── services/                   # Transports (BLE, Wi-Fi TCP, Cloud MQTT, Demo), Open-Meteo ET0, online agronomy, storage
│   ├── state/                      # GreenhouseController (state machine, stale watchdog, auto-heal, custom crops)
│   └── ui/                         # 4 tabs (Home, Plant Guide, Settings, Activity/Help) + modular cards & diagnostic sheets
├── test/                           # Unit & widget test suites (25 passing tests)
├── tools/                          # Python agronomy scraper (FAO/OpenPlantbook/Trefle), WebP compressor & icon generator
├── l10n.yaml                       # Flutter gen-l10n configuration
└── pubspec.yaml                    # Dependencies & asset registry
```

<div align="center">

<sub>Built for field reliability — <strong>AgroPulse IoT</strong></sub>

</div>
