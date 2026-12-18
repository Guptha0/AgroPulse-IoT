# AgroPulse IoT — Multilingual Farmer Dashboard, Arduino Uno & ESP32 System

A production-ready, farmer-friendly Flutter mobile application (**English**, **ಕನ್ನಡ**, **हिन्दी**, **తెలుగు** with instant runtime switching), **ESP32 BLE + Wi-Fi TCP bridge**, and **Arduino Uno** firmware for automated greenhouse & water-tank control.

---

## Mobile App Highlights

- **Instant In-App Multilingual Support (`lib/l10n/`):**
  - Full ARB localization (`app_en.arb`, `app_kn.arb`, `app_hi.arb`, `app_te.arb`) with a one-tap **Language Selector Pill** (`English`, `ಕನ್ನಡ`, `हिन्दी`, `తెలుగు`) in the persistent header bar, persisted across launches in `SharedPreferences`.
- **4-Tab Accessible Farmer UI:**
  1. **Home:** Traffic-light farm status hero card, clear soil moisture & animated tank meters, giant (`>= 52dp`) one-tap irrigation/refill buttons with Dry-Run Protection lockouts, and a collapsible *Technical Details* card for raw ADC/pin diagnostics.
  2. **Plant Guide:** 100% offline searchable and category-filterable irrigation & disease guide (Tomato, Chili/Capsicum, Okra, Brinjal, Cucumber, Spinach, Marigold, Rose) with one-tap *"Apply Moisture Thresholds"*.
  3. **Settings:** Quick crop presets, simple Start/Stop & Tank sliders, and an expandable *Sensor Calibration (Raw Values)* section.
  4. **Activity & Help:** Localized plain-language pump history, collapsible *Raw Serial Monitor* for debugging, and an interactive **Hardware & Safety Checklist**.

---

## Complete Bill of Materials (Including Protection & Power Parts)

| Qty | Component | Purpose & Critical Safety Notes |
| --- | --- | --- |
| 1 | **Arduino Uno (ATmega328P)** | Real-time sensor sampling (`A0`, `A1`), relay control (`D7`, `D8`), OLED, EEPROM |
| 1 | **ESP32 DevKit** | BLE Nordic UART (`AgroPulse-ESP32`) + Wi-Fi SoftAP TCP (`192.168.4.1:8888`) bridge |
| 1 | **2-Channel 5V Optocoupler Relay Module** | Active-LOW (`D7`, `D8`); **remove `JD-VCC` jumper** to isolate relay coils |
| 2 | **DC Water Pumps (5V–12V)** | Pump 1: Field Irrigation (`D7`); Pump 2: Tank Refill (`D8`) |
| 1 | **Capacitive Soil Moisture Sensor** | Analog `A0` (`Dry: 1023`, `Wet: 300`); **waterproof upper PCB electronics** |
| 1 | **Analog Water Tank Level Sensor** | Analog `A1` (`<= 100` ADC triggers hardware dry-run lockout) |
| 1 | **SSD1306 128×64 I2C OLED (`0x3C`)** | Local readout on Uno `A4 (SDA)` / `A5 (SCL)` refreshed every `1000 ms` |
| **1 + 1** | **`1 kΩ` + `2 kΩ` Resistors (1/4W)** | **REQUIRED Voltage Divider** on Uno `D11 (5V TX)` -> ESP32 `GPIO16 (3.3V RX2)` |
| **2** | **`1N4007` Flyback Diodes** | **REQUIRED across each DC pump** (cathode stripe to `+`) to clamp back-EMF |
| **2 + 2** | **`100µF–470µF` Electrolytic + `0.1µF` Ceramic Capacitors** | **REQUIRED across each pump motor** to prevent inductive resets/OLED freeze |
| **1** | **Dedicated External `5V–12V` DC Supply** | Powers pumps and relay `JD-VCC` (**never draw pump current from Uno `5V` pin**); tie common `GND` |
| **2** | **Tactile Push-Buttons (Optional)** | Wired to Uno `D2` (Pump 1 toggle) & `D3` (short: Pump 2, hold 1.5s: `AUTO`) + `GND` |

---

## Pin & Wiring Map (Arduino Uno <-> ESP32)

| Arduino Uno Pin | Connected Peripheral | Notes |
| --- | --- | --- |
| `A0` | Soil Moisture Sensor (`AO`) | 0–1023 ADC (`Dry: 1023`, `Wet: 300`, no DHT22) |
| `A1` | Water Tank Level Sensor (`S`) | 0–1023 ADC (`<= 100` = `EMPTY` dry-run lockout) |
| `D2` | Push-Button 1 (Optional) | `INPUT_PULLUP` to `GND` — toggles Pump 1 manually |
| `D3` | Push-Button 2 (Optional) | `INPUT_PULLUP` to `GND` — short: Pump 2, hold `>= 1.5s`: `AUTO` |
| `D7` | Relay 1 IN (Irrigation Pump) | Active-LOW (`HIGH` latched before `OUTPUT` on boot) |
| `D8` | Relay 2 IN (Tank Refill Pump) | Active-LOW (`HIGH` latched before `OUTPUT` on boot) |
| `A4` / `A5` | SSD1306 I2C OLED (`0x3C`) | `A4 = SDA`, `A5 = SCL` |
| `D10` (RX) | ESP32 `GPIO17` (`TX2`) | Direct `9600` baud link |
| `D11` (TX) | ESP32 `GPIO16` (`RX2`) | **Through `1kΩ / 2kΩ` voltage divider (`5V -> 3.3V`)** |

---

## Build & Verification Commands

```bash
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter build apk --debug
```
*(If an HTTP proxy is active on Windows without `NO_PROXY`, set `$env:NO_PROXY="localhost,127.0.0.1,::1"` before running `flutter test`.)*
