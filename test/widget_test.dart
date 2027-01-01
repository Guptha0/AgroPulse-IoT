import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:greenhouse_iot/app/greenhouse_app.dart';
import 'package:greenhouse_iot/core/models/device_endpoint.dart';
import 'package:greenhouse_iot/core/models/telemetry_snapshot.dart';
import 'package:greenhouse_iot/core/models/threshold_config.dart';
import 'package:greenhouse_iot/services/agronomy/online_advisory_service.dart';
import 'package:greenhouse_iot/services/network/connectivity_service.dart';
import 'package:greenhouse_iot/services/storage/settings_repository.dart';
import 'package:greenhouse_iot/services/transport/greenhouse_transport.dart';
import 'package:greenhouse_iot/services/transport/simulated_greenhouse_transport.dart';
import 'package:greenhouse_iot/services/weather/open_meteo_service.dart';
import 'package:greenhouse_iot/state/greenhouse_controller.dart';
import 'package:greenhouse_iot/ui/screens/activity_help_screen.dart';
import 'package:greenhouse_iot/ui/screens/crop_detail_screen.dart';
import 'package:greenhouse_iot/ui/screens/dashboard_screen.dart';
import 'package:greenhouse_iot/ui/screens/plant_guide_screen.dart';
import 'package:greenhouse_iot/ui/screens/settings_screen.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  GreenhouseController createTestController({http.Client? httpClient}) {
    final client = httpClient ??
        MockClient((req) async {
          if (req.url.host == 'api.open-meteo.com') {
            return http.Response(
              jsonEncode({
                'current': {
                  'time': '2026-12-17T08:00',
                  'temperature_2m': 25.0,
                  'relative_humidity_2m': 82,
                },
                'hourly': {
                  'time': ['2026-12-17T08:00', '2026-12-17T09:00'],
                  'precipitation_probability': [75, 80],
                  'precipitation': [3.5, 3.0],
                },
                'daily': {
                  'et0_fao_evapotranspiration': [4.5],
                  'precipitation_probability_max': [80],
                  'precipitation_sum': [6.5],
                },
              }),
              200,
            );
          }
          return http.Response(
            jsonEncode({'extract': 'Cultivated tomato crop summary.'}),
            200,
          );
        });

    return GreenhouseController(
      simulatorTransport: SimulatedGreenhouseTransport(),
      settingsRepository: SettingsRepository(),
      connectivityService: ConnectivityService(initialOnline: false),
      openMeteoService: OpenMeteoService(client: client),
      advisoryService: OnlineAdvisoryService(client: client),
      autoLoadSettings: false,
    );
  }

  test('Demo simulator enforces dry-run lockout and logs pump transitions',
      () async {
    final controller = createTestController();
    addTearDown(controller.dispose);

    await controller.setDemoMode(true);
    await Future<void>.delayed(const Duration(milliseconds: 40));

    expect(controller.isDemoMode, isTrue);
    expect(controller.latestTelemetry, isNotNull);

    expect(await controller.setMode(ControlMode.manual), isNull);
    await Future<void>.delayed(Duration.zero);
    expect(controller.latestTelemetry!.mode, ControlMode.manual);

    expect(await controller.setPump1(true), isNull);
    await Future<void>.delayed(Duration.zero);
    expect(controller.latestTelemetry!.pump1On, isTrue);
    expect(
      controller.activityLog
          .any((e) => e.message.contains('Irrigation Pump turned ON')),
      isTrue,
    );

    controller.applyDemoScenario(DemoScenario.emptyTankDryRun);
    await Future<void>.delayed(Duration.zero);
    expect(controller.latestTelemetry!.isDryRunLocked, isTrue);
    expect(controller.latestTelemetry!.pump1On, isFalse);

    final blockedMsg = await controller.setPump1(true);
    expect(blockedMsg, isNotNull);
    expect(blockedMsg, contains('Dry-run protection active'));

    const updated = ThresholdConfig(
      soilStartPct: 35,
      soilStopPct: 70,
      soilDryRaw: 1000,
      soilWetRaw: 280,
      tankLowRaw: 260,
      tankFullRaw: 650,
    );
    expect(await controller.syncThresholds(updated), isNull);
    expect(
      controller.serialLog.any(
        (f) =>
            f.payload ==
            'CFG:SOIL_START=35,SOIL_STOP=70,TANK_LOW=260,TANK_FULL=650',
      ),
      isTrue,
    );
  });

  testWidgets(
      'Home dashboard renders dual Wi-Fi/Bluetooth header, Wi-Fi hotspot sheet, dry-run lock, and settings sync',
      (tester) async {
    final controller = createTestController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(GreenhouseApp(controller: controller));
    await tester.pump();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Plant Guide'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Activity & Help'), findsOneWidget);
    expect(find.text('Controller Not Connected'), findsOneWidget);

    // 3-Mode Connection Bar right up front in header: Cloud, Wi-Fi, Bluetooth
    final cloudBtn = find.byKey(const Key('header_cloud_button'));
    final btBtn = find.byKey(const Key('header_bluetooth_button'));
    final wifiBtn = find.byKey(const Key('header_wifi_button'));
    expect(cloudBtn, findsOneWidget);
    expect(btBtn, findsOneWidget);
    expect(wifiBtn, findsOneWidget);
    expect(
      find.descendant(of: cloudBtn, matching: find.text('Cloud')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: cloudBtn, matching: find.text('Internet / MQTT')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: btBtn, matching: find.text('Bluetooth')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: btBtn, matching: find.text('BLE / HC-05')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: wifiBtn, matching: find.text('Wi-Fi')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: wifiBtn, matching: find.text('Local LAN / AP')),
      findsOneWidget,
    );

    // Open Cloud MQTT + ESP32 Router Provisioning sheet
    await tester.tap(cloudBtn);
    await tester.pumpAndSettle();
    expect(find.text('Connect via Cloud Internet (MQTT)'), findsOneWidget);
    expect(find.byKey(const Key('mqtt_broker_input')), findsOneWidget);
    expect(find.byKey(const Key('mqtt_device_id_input')), findsOneWidget);
    expect(find.byKey(const Key('mqtt_connect_btn')), findsOneWidget);
    expect(find.byKey(const Key('prov_ssid_input')), findsOneWidget);
    expect(find.byKey(const Key('prov_send_btn')), findsOneWidget);
    Navigator.of(tester.element(find.text('Connect via Cloud Internet (MQTT)')))
        .pop();
    await tester.pumpAndSettle();

    // Verify Open-Meteo ET0 & Rain-Skip banner on Home dashboard
    await controller.refreshWeather();
    await tester.pump();
    expect(find.byKey(const Key('rain_skip_banner')), findsOneWidget);
    expect(find.text('Rain Forecast — Skip Manual Watering'), findsOneWidget);
    expect(find.textContaining('Today ET₀: 4.5 mm'), findsOneWidget);

    // Open direct Wi-Fi Hotspot connect sheet and verify pre-filled defaults
    await tester.tap(wifiBtn);
    await tester.pumpAndSettle();

    expect(find.text('Connect via Wi-Fi (ESP32)'), findsOneWidget);
    expect(
      find.textContaining('Wi-Fi Name (SSID): AgroPulse-AP'),
      findsOneWidget,
    );
    expect(find.textContaining('Password: 12345678'), findsOneWidget);
    final hostField = find.byKey(const Key('wifi_host_input'));
    final portField = find.byKey(const Key('wifi_port_input'));
    expect(hostField, findsOneWidget);
    expect(portField, findsOneWidget);
    expect(tester.widget<TextField>(hostField).controller?.text, '192.168.4.1');
    expect(tester.widget<TextField>(portField).controller?.text, '8888');
    expect(find.byKey(const Key('wifi_connect_now_btn')), findsOneWidget);
    expect(find.text('Connect Now'), findsOneWidget);

    // Dismiss sheet by popping bottom sheet route
    final sheetContext = tester.element(find.text('Connect via Wi-Fi (ESP32)'));
    Navigator.of(sheetContext).pop();
    await tester.pumpAndSettle();

    final dashboardScrollable = find
        .descendant(
          of: find.byType(DashboardScreen),
          matching: find.byType(Scrollable),
        )
        .first;

    await tester.scrollUntilVisible(
      find.text('Soil Moisture'),
      200,
      scrollable: dashboardScrollable,
    );
    expect(find.text('Soil Moisture'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Water Tank Level'),
      200,
      scrollable: dashboardScrollable,
    );
    expect(find.text('Water Tank Level'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Water Pump Controls'),
      200,
      scrollable: dashboardScrollable,
    );
    expect(find.text('Water Pump Controls'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Technical Details (Sensor Raw Values)'),
      200,
      scrollable: dashboardScrollable,
    );
    expect(find.text('Technical Details (Sensor Raw Values)'), findsOneWidget);

    await controller.setDemoMode(true);
    await tester.pump(const Duration(milliseconds: 50));

    controller.applyDemoScenario(DemoScenario.emptyTankDryRun);
    await controller.setMode(ControlMode.manual);
    await tester.pump(const Duration(milliseconds: 50));

    await tester.scrollUntilVisible(
      find.text('Water Tank Empty — Refill Tank First'),
      -200,
      scrollable: dashboardScrollable,
    );
    expect(find.text('Water Tank Empty — Refill Tank First'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('DRY-RUN PROTECTION ACTIVE'),
      200,
      scrollable: dashboardScrollable,
    );
    expect(find.text('DRY-RUN PROTECTION ACTIVE'), findsOneWidget);

    final pump1Tile = find.byKey(const Key('pump1_control_tile'));
    await tester.scrollUntilVisible(
      pump1Tile,
      200,
      scrollable: dashboardScrollable,
    );
    await tester.ensureVisible(pump1Tile);
    await tester.pump();
    await tester.tap(pump1Tile);
    await tester.pump();

    expect(
      find.textContaining('Safety Lock: Water tank is EMPTY!'),
      findsOneWidget,
    );

    // Navigate to Settings tab and trigger Save & Send to Device
    await tester.tap(find.text('Settings'));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Quick Crop Presets'), findsOneWidget);
    final settingsScrollable = find
        .descendant(
          of: find.byType(SettingsScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    final syncBtn = find.byKey(const Key('sync_settings_button'));
    await tester.scrollUntilVisible(
      syncBtn,
      200,
      scrollable: settingsScrollable,
    );
    await tester.ensureVisible(syncBtn);
    await tester.pump();
    await tester.tap(syncBtn);
    await tester.pump(const Duration(milliseconds: 100));

    expect(
      find.text('Settings saved and sent to your greenhouse device!'),
      findsOneWidget,
    );

    await tester.runAsync(() => controller.setDemoMode(false));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });

  testWidgets(
      'Language switcher translates live across EN/KN/HI/TE, Plant Guide shows irrigated crops, and CropDetailScreen applies thresholds',
      (tester) async {
    final controller = createTestController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(GreenhouseApp(controller: controller));
    await tester.pump();

    // Switch to Kannada via top header Language Selector Pill
    await tester.tap(find.byKey(const Key('language_selector_pill')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ಕನ್ನಡ').last);
    await tester.pumpAndSettle();

    expect(find.text('ಮುಖಪುಟ'), findsOneWidget);
    expect(find.text('ಬೆಳೆ ಮಾರ್ಗದರ್ಶಿ'), findsOneWidget);
    expect(find.text('ಸೆಟ್ಟಿಂಗ್ಸ್'), findsOneWidget);
    expect(find.text('ಚಟುವಟಿಕೆ ಮತ್ತು ಸಹಾಯ'), findsOneWidget);

    // Switch to Hindi
    await tester.tap(find.byKey(const Key('language_selector_pill')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('हिन्दी').last);
    await tester.pumpAndSettle();

    expect(find.text('होम'), findsOneWidget);
    expect(find.text('फसल गाइड'), findsOneWidget);
    expect(find.text('सेटिंग्स'), findsOneWidget);
    expect(find.text('गतिविधि और मदद'), findsOneWidget);

    // Switch to Telugu
    await tester.tap(find.byKey(const Key('language_selector_pill')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('తెలుగు').last);
    await tester.pumpAndSettle();

    expect(find.text('హోమ్'), findsOneWidget);
    expect(find.text('పంట మార్గదర్శి'), findsOneWidget);
    expect(find.text('సెట్టింగులు'), findsOneWidget);
    expect(find.text('చర్యలు & సహాయం'), findsOneWidget);

    // Switch back to English and verify Plant Guide directory + CropDetailScreen
    await tester.tap(find.byKey(const Key('language_selector_pill')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Plant Guide'));
    await tester.pumpAndSettle();
    expect(find.byType(PlantGuideScreen), findsOneWidget);

    // Irrigated crops present, ornamental flowers removed
    expect(find.text('Tomato'), findsOneWidget);
    expect(find.text('Marigold'), findsNothing);
    expect(find.text('Rose'), findsNothing);

    // Category filter: Fruit / Orchard Crops -> Banana & Papaya
    await tester.tap(find.byKey(const Key('cat_chip_fruits')));
    await tester.pumpAndSettle();
    expect(find.text('Tomato'), findsNothing);
    expect(find.text('Banana'), findsOneWidget);
    expect(find.text('Papaya'), findsOneWidget);

    // Switch back to All Crops and open Tomato detail screen
    await tester.tap(find.byKey(const Key('cat_chip_all')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('crop_card_tomato')));
    await tester.pumpAndSettle();

    expect(find.byType(CropDetailScreen), findsOneWidget);

    // Card 1: Botanical & Crop Hero Banner (Trefle)
    expect(find.text('Solanum lycopersicum'), findsOneWidget);
    expect(find.text('Solanaceae'), findsOneWidget);
    expect(find.text('Annual · 65–85 days'), findsOneWidget);

    // Card 2: One-Tap Controller Sync
    expect(find.text('Target Soil Moisture & Auto-Apply'), findsOneWidget);
    expect(find.text('Start Pump Below'), findsOneWidget);
    expect(find.text('Stop Pump At'), findsOneWidget);

    final detailScrollable = find
        .descendant(
          of: find.byType(CropDetailScreen),
          matching: find.byType(Scrollable),
        )
        .first;

    // Card 3: Environment, Soil Probe & CROPWAT Parameters
    await tester.scrollUntilVisible(
      find.text('Environment & Soil Probe Guide'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('Environment & Soil Probe Guide'), findsOneWidget);
    expect(find.text('40 – 70 cm'), findsOneWidget);
    expect(find.text('20°C – 30°C'), findsOneWidget);
    expect(find.text('50% – 70%'), findsOneWidget);
    expect(find.text('6.0 – 6.8'), findsOneWidget);
    expect(find.text('Well-Drained Loam · Mod. Salt Tol.'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('FAO CROPWAT Irrigation Parameters'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('140 mm/m'), findsOneWidget);
    expect(find.text('44.8 mm'), findsOneWidget);
    expect(find.text('1.05'), findsOneWidget);

    // Card 4: FAO CROPWAT 4-Stage Table + Field Water Calculator
    await tester.scrollUntilVisible(
      find.text('FAO-56 Stage Irrigation Table'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('FAO-56 Stage Irrigation Table'), findsOneWidget);
    expect(find.text('400 – 600 mm'), findsOneWidget);
    expect(find.text('40% TAW limit'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Crop Development'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('Initial / Establishment'), findsOneWidget);
    expect(find.text('Crop Development'), findsOneWidget);
    expect(find.text('Kc 0.60'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Kc 0.80'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('Kc 1.15'), findsOneWidget);
    expect(find.text('Kc 0.80'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.byKey(const Key('water_calculator_card')),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('Field Water & Pump Runtime Calculator'), findsOneWidget);
    expect(find.byKey(const Key('calc_area_input')), findsOneWidget);
    expect(find.byKey(const Key('calc_flow_input')), findsOneWidget);
    expect(find.text('639 L/day'), findsOneWidget);

    // Card 5: 3 Disease Cards + Zoomable Photo Dialog
    await tester.scrollUntilVisible(
      find.text('Common Diseases & Prevention'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('Common Diseases & Prevention'), findsOneWidget);
    expect(find.text('Early Blight (Alternaria)'), findsOneWidget);
    expect(find.text('Fungal / Bacterial'), findsOneWidget);

    // Verify disease photo tap opens zoomable InteractiveViewer dialog
    final photoThumb = find.byKey(const Key('disease_photo_tomato_0'));
    await tester.ensureVisible(photoThumb);
    await tester.tap(photoThumb);
    await tester.pumpAndSettle();
    expect(find.byType(InteractiveViewer), findsOneWidget);
    Navigator.of(tester.element(find.byType(InteractiveViewer))).pop();
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Fusarium Wilt'),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('Blossom End Rot'), findsOneWidget);
    expect(find.text('Irregular Moisture'), findsOneWidget);
    expect(find.text('Fusarium Wilt'), findsOneWidget);
    expect(find.text('Over-Watering Risk'), findsOneWidget);

    // Card 6: Expandable Online Live Advisory
    await tester.scrollUntilVisible(
      find.byKey(const Key('online_advisory_tile')),
      200,
      scrollable: detailScrollable,
    );
    expect(find.text('Online Live Advisory & Extended Agronomy'), findsOneWidget);

    // Scroll back up to Apply to My Controller button and apply
    final applyBtn = find.byKey(const Key('apply_crop_detail_btn'));
    await tester.scrollUntilVisible(
      applyBtn,
      -250,
      scrollable: detailScrollable,
    );
    await tester.ensureVisible(applyBtn);
    await tester.pump();
    await tester.tap(applyBtn);
    await tester.pump(const Duration(milliseconds: 100));

    expect(controller.config.soilStartPct, 45);
    expect(controller.config.soilStopPct, 75);
    expect(
      find.text('Applied Tomato thresholds (45%–75%).'),
      findsOneWidget,
    );

    // Navigate back to PlantGuideScreen
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.byType(PlantGuideScreen), findsOneWidget);

    // Also verify CropDetailScreen renders cleanly in Kannada with zero overflow
    await tester.tap(find.byKey(const Key('language_selector_pill')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ಕನ್ನಡ').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('crop_card_tomato')));
    await tester.pumpAndSettle();
    expect(find.byType(CropDetailScreen), findsOneWidget);
    final knDetailScrollable = find
        .descendant(
          of: find.byType(CropDetailScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('ವಾತಾವರಣ ಮತ್ತು ಮಣ್ಣಿನ ಸೆನ್ಸಾರ್ ಮಾರ್ಗದರ್ಶಿ'),
      200,
      scrollable: knDetailScrollable,
    );
    expect(find.text('ವಾತಾವರಣ ಮತ್ತು ಮಣ್ಣಿನ ಸೆನ್ಸಾರ್ ಮಾರ್ಗದರ್ಶಿ'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    // Switch back to English before Hardware Checklist assertions
    await tester.tap(find.byKey(const Key('language_selector_pill')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English').last);
    await tester.pumpAndSettle();

    // Open Activity & Help tab -> Verify Trend History + Hardware Checklist
    await tester.tap(find.text('Activity & Help'));
    await tester.pumpAndSettle();
    expect(find.byType(ActivityHelpScreen), findsOneWidget);
    expect(find.text('Soil & Tank Trend History'), findsOneWidget);
    expect(find.byKey(const Key('history_24h_chip')), findsOneWidget);
    expect(find.byKey(const Key('history_7d_chip')), findsOneWidget);

    await tester.tap(find.text('Hardware Checklist'));
    await tester.pumpAndSettle();
    final actScrollable = find
        .descendant(
          of: find.byType(ActivityHelpScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('1kΩ + 2kΩ Voltage Divider on Uno TX -> ESP32 RX2'),
      200,
      scrollable: actScrollable,
    );
    expect(find.text('0 of 5 safety checks verified'), findsOneWidget);

    await tester.drag(actScrollable, const Offset(0, -180));
    await tester.pumpAndSettle();
    final dividerCheck =
        find.text('1kΩ + 2kΩ Voltage Divider on Uno TX -> ESP32 RX2');
    await tester.ensureVisible(dividerCheck);
    await tester.pumpAndSettle();
    await tester.tap(dividerCheck);
    await tester.pump();
    await tester.scrollUntilVisible(
      find.text('1 of 5 safety checks verified'),
      -150,
      scrollable: actScrollable,
    );
    expect(find.text('1 of 5 safety checks verified'), findsOneWidget);
  });

  testWidgets(
      'ThemeMode switches System/Light/Dark, persists choice, and renders 4 tabs on 360dp without overflow',
      timeout: const Timeout(Duration(seconds: 30)),
      (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final controller = createTestController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(GreenhouseApp(controller: controller));
    await tester.pump();

    expect(controller.themeMode, ThemeMode.system);

    // Enable Demo Mode + fetch Weather so every dashboard widget renders
    await controller.setDemoMode(true);
    await controller.refreshWeather();
    await tester.pump(const Duration(milliseconds: 50));

    // Switch via Settings SegmentedButton: System -> Light -> Dark
    await tester.tap(find.text('Settings'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final themeSelector = find.byKey(const Key('theme_mode_selector'));
    expect(themeSelector, findsOneWidget);

    await tester.tap(
      find.descendant(of: themeSelector, matching: find.text('Light')),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(controller.themeMode, ThemeMode.light);
    expect(
      Theme.of(tester.element(find.byType(SettingsScreen))).brightness,
      Brightness.light,
    );
    expect(await SettingsRepository().loadThemeMode(), ThemeMode.light);

    // Visit all 4 tabs in Light Mode + Kannada on 360dp narrow phone
    for (final tab in ['Home', 'Plant Guide', 'Activity & Help', 'Settings']) {
      await tester.tap(find.text(tab));
      await tester.pump(const Duration(milliseconds: 120));
    }

    // Switch to Kannada & visit Home + Plant Guide in Light Mode (checking overflow safety)
    await tester.tap(find.byKey(const Key('language_selector_pill')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('ಕನ್ನಡ').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('ಮುಖಪುಟ'));
    await tester.pump(const Duration(milliseconds: 120));
    await tester.tap(find.text('ಬೆಳೆ ಮಾರ್ಗದರ್ಶಿ'));
    await tester.pump(const Duration(milliseconds: 120));
    await tester.tap(find.text('ಸೆಟ್ಟಿಂಗ್ಸ್'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Switch to Dark via Kannada label 'ಡಾರ್ಕ್'
    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('theme_mode_selector')),
        matching: find.text('ಡಾರ್ಕ್'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(controller.themeMode, ThemeMode.dark);
    expect(
      Theme.of(tester.element(find.byType(SettingsScreen))).brightness,
      Brightness.dark,
    );
    expect(await SettingsRepository().loadThemeMode(), ThemeMode.dark);

    // Switch back to System ('ಸಿಸ್ಟಮ್') via Settings (header must NOT show header_theme_button)
    expect(find.byKey(const Key('header_theme_button')), findsNothing);
    expect(find.byKey(const Key('header_app_logo')), findsOneWidget);
    expect(find.byKey(const Key('language_selector_pill')), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('theme_mode_selector')),
        matching: find.text('ಸಿಸ್ಟಮ್'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(controller.themeMode, ThemeMode.system);
    expect(await SettingsRepository().loadThemeMode(), ThemeMode.system);

    await tester.runAsync(() => controller.setDemoMode(false));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });

  testWidgets(
      'Header refresh button, Wi-Fi Settings fallback button, and Auto-Reconnect switch work',
      timeout: const Timeout(Duration(seconds: 30)),
      (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final controller = createTestController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(GreenhouseApp(controller: controller));
    await tester.pump();

    await controller.setDemoMode(true);
    await tester.pump(const Duration(milliseconds: 50));

    // Tap header refresh button -> emits REFRESH telemetry command
    final refreshBtn = find.byKey(const Key('header_refresh_button'));
    expect(refreshBtn, findsOneWidget);
    await tester.tap(refreshBtn);
    await tester.pump(const Duration(milliseconds: 60));
    expect(
      controller.serialLog.any((entry) => entry.payload == 'REFRESH'),
      isTrue,
    );

    // Open Wi-Fi sheet -> verify Phone Wi-Fi Settings fallback button
    await tester.tap(find.byKey(const Key('header_wifi_button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final wifiSettingsBtn = find.byKey(const Key('wifi_open_settings_btn'));
    await tester.ensureVisible(wifiSettingsBtn);
    expect(wifiSettingsBtn, findsOneWidget);
    await tester.tap(wifiSettingsBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    // Dismiss bottom sheet before switching tabs
    Navigator.of(tester.element(wifiSettingsBtn)).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Switch to Settings -> verify Auto-Reconnect switch & persistence
    await tester.tap(find.text('Settings'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final autoReconnectSwitch = find.byKey(const Key('auto_reconnect_switch'));
    expect(autoReconnectSwitch, findsOneWidget);
    expect(controller.autoReconnectEnabled, isTrue);
    await tester.tap(autoReconnectSwitch);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(controller.autoReconnectEnabled, isFalse);
    expect(await SettingsRepository().loadAutoReconnect(), isFalse);

    await tester.runAsync(() => controller.setDemoMode(false));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });

  testWidgets(
      'Connected Mode/Pump buttons respond, dry-run Help sheet works, Custom Crop creates/applies, and Bug Report copies',
      timeout: const Timeout(Duration(seconds: 40)),
      (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    String? copiedClipboardText;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          final args = call.arguments as Map<dynamic, dynamic>?;
          copiedClipboardText = args?['text'] as String?;
        }
        return null;
      },
    );
    addTearDown(() {
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      );
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final controller = createTestController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(GreenhouseApp(controller: controller));
    await tester.pump();

    await controller.setDemoMode(true);
    await tester.pump(const Duration(milliseconds: 60));

    // Switch to MANUAL via UI tap & toggle Pump 1 ON immediately
    final dashScrollable = find
        .descendant(
          of: find.byType(DashboardScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    final manualBtn = find.byKey(const Key('mode_manual_btn'));
    await tester.scrollUntilVisible(manualBtn, 200, scrollable: dashScrollable);
    await tester.ensureVisible(manualBtn);
    await tester.pump();
    await tester.tap(manualBtn);
    await tester.pump(const Duration(milliseconds: 80));
    expect(controller.effectiveMode, ControlMode.manual);

    final pump1Btn = find.byKey(const Key('pump1_action_btn'));
    await tester.scrollUntilVisible(pump1Btn, 160, scrollable: dashScrollable);
    await tester.ensureVisible(pump1Btn);
    await tester.pump();
    await tester.tap(pump1Btn);
    await tester.pump(const Duration(milliseconds: 80));
    expect(controller.effectivePump1On, isTrue);

    // Apply emptyTankDryRun scenario -> tapping Pump 1 button directly shows warning SnackBar & dry-run Help opens sheet
    controller.applyDemoScenario(DemoScenario.emptyTankDryRun);
    await tester.pump(const Duration(milliseconds: 80));
    await tester.scrollUntilVisible(pump1Btn, 160, scrollable: dashScrollable);
    await tester.ensureVisible(pump1Btn);
    await tester.pump();
    await tester.tap(pump1Btn);
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      find.textContaining('Safety Lock: Water tank is EMPTY!'),
      findsOneWidget,
    );

    final dryRunHelpBtn = find.byKey(const Key('dry_run_help_btn'));
    await tester.scrollUntilVisible(
      dryRunHelpBtn,
      -200,
      scrollable: dashScrollable,
    );
    await tester.ensureVisible(dryRunHelpBtn);
    await tester.pump();
    await tester.tap(dryRunHelpBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Tank Empty — Dry-Run Safety Lock'), findsOneWidget);
    Navigator.of(tester.element(find.text('HOW TO FIX'))).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Stop Demo Mode cleanly before Plant Guide & Bug Report modal navigation
    await tester.runAsync(() => controller.setDemoMode(false));
    await tester.pump(const Duration(milliseconds: 100));

    // Verify expanded 15 crops + Field Crops filter + Custom Crop creation
    await tester.tap(find.text('Plant Guide'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('cat_chip_field')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('cat_chip_field')));
    await tester.pumpAndSettle();
    expect(find.text('Sugarcane'), findsOneWidget);
    expect(find.text('Maize / Corn'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('cat_chip_all')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('cat_chip_all')));
    await tester.pumpAndSettle();

    final plantScrollable = find
        .descendant(
          of: find.byType(PlantGuideScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.byKey(const Key('add_custom_crop_btn')),
      -180,
      scrollable: plantScrollable,
    );
    await tester.ensureVisible(find.byKey(const Key('add_custom_crop_btn')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('add_custom_crop_btn')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('custom_crop_name_input')),
      'Strawberry',
    );
    await tester.enterText(
      find.byKey(const Key('custom_crop_notes_input')),
      'Raised mulch bed',
    );
    await tester.ensureVisible(find.byKey(const Key('save_custom_crop_btn')));
    await tester.tap(find.byKey(const Key('save_custom_crop_btn')));
    await tester.pumpAndSettle();
    expect(find.text('Strawberry'), findsOneWidget);
    expect(controller.customCrops.length, 1);

    // Open Custom Crop in CropDetailScreen & Apply to Controller
    await tester.tap(find.text('Strawberry'));
    await tester.pumpAndSettle();
    expect(find.byType(CropDetailScreen), findsOneWidget);
    await tester.tap(find.byKey(const Key('apply_crop_detail_btn')));
    await tester.pump(const Duration(milliseconds: 100));
    expect(controller.config.soilStartPct, 45);
    expect(controller.config.soilStopPct, 75);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    // Dismiss any confirmation SnackBar before tapping bottom NavigationBar
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // Open Activity & Help -> switch to Checklist/Help section -> verify About Logo + Bug Report copy tool
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.byIcon(Icons.fact_check_outlined),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ActivityHelpScreen), findsOneWidget);
    await tester.tap(find.text('Hardware Checklist'));
    await tester.pumpAndSettle();
    final actScrollable = find
        .descendant(
          of: find.byType(ActivityHelpScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.byKey(const Key('about_app_logo')),
      220,
      scrollable: actScrollable,
    );
    expect(find.byKey(const Key('about_app_logo')), findsOneWidget);

    await tester.scrollUntilVisible(
      find.byKey(const Key('open_bug_report_btn')),
      -180,
      scrollable: actScrollable,
    );
    await tester.ensureVisible(find.byKey(const Key('open_bug_report_btn')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open_bug_report_btn')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('bug_report_desc_input')),
      'Tested diagnostics flow',
    );
    await tester.ensureVisible(find.byKey(const Key('copy_bug_report_btn')));
    await tester.tap(find.byKey(const Key('copy_bug_report_btn')));
    await tester.pump(const Duration(milliseconds: 100));

    expect(copiedClipboardText, contains('Tested diagnostics flow'));
    expect(copiedClipboardText, contains('AgroPulse IoT Diagnostic Report'));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });

  testWidgets(
      'Dashboard displays live JSON Soil 1, Soil 2, Tank, Temp, Hum, "--" fallback & Debug Strip',
      (tester) async {
    final fakeLines = StreamController<String>.broadcast();
    final fakeStatus = StreamController<ConnectionStatus>.broadcast();
    final fakeRssi = StreamController<int?>.broadcast();
    final fakeErrors = StreamController<String>.broadcast();
    final fakeTransport = _TestJsonTransport(
      fakeLines,
      fakeStatus,
      fakeRssi,
      fakeErrors,
    );

    final controller = GreenhouseController(
      wifiTransport: fakeTransport,
      settingsRepository: SettingsRepository(),
      connectivityService: ConnectivityService(initialOnline: false),
      autoLoadSettings: false,
    );
    addTearDown(() {
      controller.dispose();
      unawaited(fakeLines.close());
      unawaited(fakeStatus.close());
      unawaited(fakeRssi.close());
      unawaited(fakeErrors.close());
    });

    await tester.pumpWidget(GreenhouseApp(controller: controller));
    await tester.pump();

    await controller.connectWifiBridge('192.168.4.1', 8888);
    await tester.pump();
    const fullPayload =
        '{"soil1":45,"soil2":41,"tank":70,"temp":28.4,"hum":61.5,"pump1":0,"pump2":0}';
    fakeLines.add(fullPayload);
    await tester.pump(const Duration(milliseconds: 60));

    expect(find.byKey(const Key('live_raw_debug_strip')), findsOneWidget);
    expect(find.textContaining(fullPayload), findsOneWidget);

    final dashScrollable = find
        .descendant(
          of: find.byType(DashboardScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.byKey(const Key('soil1_reading_tile')),
      200,
      scrollable: dashScrollable,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('soil1_reading_tile')),
        matching: find.text('45%'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('soil2_reading_tile')),
        matching: find.text('41%'),
      ),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.byKey(const Key('climate_telemetry_card')),
      200,
      scrollable: dashScrollable,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('telemetry_temp_card')),
        matching: find.text('28.4 °C'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('telemetry_hum_card')),
        matching: find.text('61.5 %'),
      ),
      findsOneWidget,
    );

    const partialPayload = '{"soil":48,"tank":65,"temp":29.0,"pump1":1,"pump2":0}';
    fakeLines.add(partialPayload);
    await tester.pump(const Duration(milliseconds: 60));

    await tester.scrollUntilVisible(
      find.byKey(const Key('soil1_reading_tile')),
      -200,
      scrollable: dashScrollable,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('soil1_reading_tile')),
        matching: find.text('48%'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('soil2_reading_tile')),
        matching: find.text('--'),
      ),
      findsOneWidget,
    );
    await tester.scrollUntilVisible(
      find.byKey(const Key('climate_telemetry_card')),
      200,
      scrollable: dashScrollable,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('telemetry_temp_card')),
        matching: find.text('29.0 °C'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('telemetry_hum_card')),
        matching: find.text('--'),
      ),
      findsOneWidget,
    );

    await tester.runAsync(() => controller.disconnect());
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}

class _TestJsonTransport implements GreenhouseTransport {
  _TestJsonTransport(
    this._lines,
    this._status,
    this._rssi,
    this._errors,
  );

  final StreamController<String> _lines;
  final StreamController<ConnectionStatus> _status;
  final StreamController<int?> _rssi;
  final StreamController<String> _errors;
  ConnectionStatus _current = ConnectionStatus.disconnected;
  DeviceEndpoint? _endpoint;

  @override
  Stream<String> get incomingLines => _lines.stream;

  @override
  Stream<ConnectionStatus> get statusStream => _status.stream;

  @override
  Stream<int?> get rssiStream => _rssi.stream;

  @override
  Stream<String> get errorMessages => _errors.stream;

  @override
  ConnectionStatus get currentStatus => _current;

  @override
  DeviceEndpoint? get activeEndpoint => _endpoint;

  @override
  Future<void> connect(DeviceEndpoint endpoint) async {
    _endpoint = endpoint;
    _current = ConnectionStatus.connected;
    _status.add(_current);
  }

  @override
  Future<void> disconnect() async {
    _endpoint = null;
    _current = ConnectionStatus.disconnected;
    _status.add(_current);
  }

  @override
  Future<void> sendLine(String line) async {}

  @override
  Future<void> dispose() async {}
}
