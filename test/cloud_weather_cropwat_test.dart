import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:greenhouse_iot/core/models/crop_guide.dart';
import 'package:greenhouse_iot/core/models/device_endpoint.dart';
import 'package:greenhouse_iot/core/models/mqtt_config.dart';
import 'package:greenhouse_iot/core/models/telemetry_snapshot.dart';
import 'package:greenhouse_iot/core/models/weather_models.dart';
import 'package:greenhouse_iot/core/protocol/serial_protocol.dart';
import 'package:greenhouse_iot/l10n/app_localizations_en.dart';
import 'package:greenhouse_iot/services/agronomy/online_advisory_service.dart';
import 'package:greenhouse_iot/services/network/connectivity_service.dart';
import 'package:greenhouse_iot/services/storage/telemetry_history_repository.dart';
import 'package:greenhouse_iot/services/transport/mqtt_cloud_transport.dart';
import 'package:greenhouse_iot/services/weather/open_meteo_service.dart';
import 'package:greenhouse_iot/state/greenhouse_controller.dart';

class _FakeMqttAdapter implements MqttClientAdapter {
  final StreamController<List<MqttReceivedMessage<MqttMessage>>> _updates =
      StreamController<List<MqttReceivedMessage<MqttMessage>>>.broadcast();

  final List<(String topic, MqttQos qos)> subscriptions = [];
  final List<(String topic, String payload, MqttQos qos, bool retain)>
      published = [];
  bool disconnected = false;
  VoidCallback? _onDisconnected;

  @override
  Stream<List<MqttReceivedMessage<MqttMessage>>>? get updates =>
      _updates.stream;

  @override
  set onDisconnected(VoidCallback? callback) => _onDisconnected = callback;

  @override
  Future<bool> connect({String? username, String? password}) async => true;

  @override
  void subscribe(String topic, MqttQos qos) {
    subscriptions.add((topic, qos));
  }

  @override
  int publishString(
    String topic,
    String payload, {
    MqttQos qos = MqttQos.atLeastOnce,
    bool retain = false,
  }) {
    published.add((topic, payload, qos, retain));
    return 1;
  }

  void pushBrokerMessage(String topic, String utf8Payload) {
    final builder = MqttClientPayloadBuilder()..addUTF8String(utf8Payload);
    final msg = MqttPublishMessage()
      ..toTopic(topic)
      ..publishData(builder.payload!);
    _updates.add([MqttReceivedMessage<MqttMessage>(topic, msg)]);
  }

  void triggerDrop() => _onDisconnected?.call();

  @override
  void disconnect() {
    disconnected = true;
  }

  Future<void> close() => _updates.close();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test(
      'MqttCloudTransport subscribes, routes telemetry & LWT status, and sends QoS1 commands',
      () async {
    late _FakeMqttAdapter fake;
    final transport = MqttCloudTransport(
      clientFactory: (cfg) {
        fake = _FakeMqttAdapter();
        return fake;
      },
    );
    addTearDown(() async {
      await transport.dispose();
      await fake.close();
    });

    const cfg = MqttConfig(
      brokerHost: 'broker.hivemq.com',
      port: 8883,
      deviceId: 'farm-07',
    );
    transport.updateConfig(cfg);
    await transport.connect(
      const DeviceEndpoint(
        id: 'mqtt-farm-07',
        name: 'Cloud • farm-07',
        address: 'broker.hivemq.com',
        kind: TransportKind.mqttCloud,
        tcpPort: 8883,
      ),
    );

    expect(
      fake.subscriptions.map((s) => s.$1),
      containsAll([
        'agropulse/farm-07/telemetry',
        'agropulse/farm-07/events',
        'agropulse/farm-07/status',
      ]),
    );

    final lines = <String>[];
    final statuses = <bool?>[];
    final sub1 = transport.incomingLines.listen(lines.add);
    final sub2 = transport.cloudDeviceOnlineStream.listen(statuses.add);
    addTearDown(() async {
      await sub1.cancel();
      await sub2.cancel();
    });

    fake.pushBrokerMessage('agropulse/farm-07/status', 'ONLINE');
    fake.pushBrokerMessage(
      'agropulse/farm-07/telemetry',
      'DATA,soilPct:62,soilRaw:520,soilStat:OPTIMAL,tankRaw:740,tankStat:FULL,pump1:0,pump2:0,mode:AUTO',
    );
    fake.pushBrokerMessage('agropulse/farm-07/events', 'ACK:MODE=MANUAL');
    fake.pushBrokerMessage('agropulse/farm-07/status', 'OFFLINE');
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(statuses, [true, false]);
    expect(lines.length, 2);
    expect(lines.first, startsWith('DATA,soilPct:62'));
    expect(lines.last, 'ACK:MODE=MANUAL');

    await transport.sendLine('PUMP1:1\n');
    expect(
      fake.published,
      contains(('agropulse/farm-07/cmd', 'PUMP1:1', MqttQos.atLeastOnce, false)),
    );

    fake.triggerDrop();
    await Future<void>.delayed(Duration.zero);
    expect(transport.currentStatus, ConnectionStatus.disconnected);
  });

  test('CommandEncoder encodes sanitized ESP32 NVS Wi-Fi & MQTT command', () {
    final encoded = CommandEncoder.encodeWifiProvisioning(
      ssid: 'My,Farm\nWiFi',
      wifiPassword: 'secret123',
      brokerHost: 'broker.hivemq.com',
      brokerPort: 8883,
      mqttUser: 'farmer',
      mqttPassword: 'pw',
      deviceId: 'agropulse-09',
    );
    expect(
      encoded,
      'WIFI:SSID=MyFarmWiFi,PASS=secret123,BROKER=broker.hivemq.com,PORT=8883,USER=farmer,PWD=pw,ID=agropulse-09\n',
    );
  });

  test(
      'OpenMeteoService parses FAO ET0 + rain-skip flag and feeds GreenhouseController advisory',
      () async {
    final mockClient = MockClient((req) async {
      if (req.url.host == 'api.open-meteo.com') {
        return http.Response(
          jsonEncode({
            'current': {
              'time': '2026-12-17T08:00',
              'temperature_2m': 27.4,
              'relative_humidity_2m': 78,
            },
            'hourly': {
              'time': List.generate(
                14,
                (i) => '2026-12-17T${(8 + i).toString().padLeft(2, '0')}:00',
              ),
              'precipitation_probability': [20, 45, 75, 85, 70, 50, 30, 15, 10, 5, 5, 5, 0, 0],
              'precipitation': [0.0, 0.5, 2.2, 3.8, 1.2, 0.3, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0],
            },
            'daily': {
              'et0_fao_evapotranspiration': [4.65, 5.1],
              'precipitation_probability_max': [85, 30],
              'precipitation_sum': [8.0, 1.2],
            },
          }),
          200,
        );
      }
      return http.Response(
        jsonEncode({'extract': 'Solanum lycopersicum is the cultivated tomato.'}),
        200,
      );
    });

    final connectivity = ConnectivityService(initialOnline: true);
    final controller = GreenhouseController(
      autoLoadSettings: false,
      connectivityService: connectivity,
      openMeteoService: OpenMeteoService(client: mockClient),
      advisoryService: OnlineAdvisoryService(client: mockClient),
    );
    addTearDown(controller.dispose);

    expect(await controller.refreshWeather(), isNull);
    final weather = controller.weatherForecast!;
    expect(weather.todayEt0Mm, 4.65);
    expect(weather.next12hMaxRainProbPct, 85);
    expect(weather.next12hRainMm, 8.0);
    expect(weather.shouldSkipIrrigation, isTrue);

    final advisory =
        await controller.loadOrFetchAdvisory(CropGuideEntry.allCrops.first);
    expect(advisory, isNotNull);
    expect(advisory!.severity, WeatherAdvisorySeverity.heavyRainSkip);
    expect(advisory.botanicalExtract, contains('Solanum lycopersicum'));
  });

  test(
      'TelemetryHistoryRepository filters 24h vs 7d windows and persists JSON ring buffer',
      () async {
    final repo = TelemetryHistoryRepository(
      minSampleInterval: const Duration(minutes: 5),
    );
    final now = DateTime(2026, 12, 17, 12, 0);

    await repo.recordSnapshot(
      TelemetrySnapshot(
        soilPct: 48,
        soilRaw: 620,
        soilStatus: SoilStatus.optimal,
        tankRaw: 600,
        tankStatus: TankLevelStatus.full,
        pump1On: false,
        pump2On: false,
        mode: ControlMode.auto,
        receivedAt: now.subtract(const Duration(days: 4)),
      ),
      force: true,
    );
    await repo.recordSnapshot(
      TelemetrySnapshot(
        soilPct: 68,
        soilRaw: 460,
        soilStatus: SoilStatus.optimal,
        tankRaw: 700,
        tankStatus: TankLevelStatus.full,
        pump1On: true,
        pump2On: false,
        mode: ControlMode.auto,
        receivedAt: now.subtract(const Duration(hours: 2)),
      ),
      force: true,
    );

    expect(repo.pointsWithin(const Duration(hours: 24), now: now).length, 1);
    expect(repo.pointsWithin(const Duration(days: 7), now: now).length, 2);

    // Verify reload from SharedPreferences persistence
    final reloaded = TelemetryHistoryRepository();
    await reloaded.loadHistory();
    expect(reloaded.allPoints.length, 2);
    expect(reloaded.allPoints.last.soilPct, 68);
  });

  test(
      'All 15 crops include compressed WebP photos (<480KB total), 4 CROPWAT stages & valid math',
      () {
    final l10n = AppLocalizationsEn();
    expect(CropGuideEntry.allCrops.length, 15);

    var totalAssetBytes = 0;
    final seenAssets = <String>{};
    for (final crop in CropGuideEntry.allCrops) {
      expect(File(crop.cropPhotoAsset).existsSync(), isTrue);
      if (seenAssets.add(crop.cropPhotoAsset)) {
        totalAssetBytes += File(crop.cropPhotoAsset).lengthSync();
      }
      for (final dis in crop.diseases(l10n)) {
        expect(File(dis.photoAsset).existsSync(), isTrue);
        if (seenAssets.add(dis.photoAsset)) {
          totalAssetBytes += File(dis.photoAsset).lengthSync();
        }
      }

      final stages = crop.cropwatStages(l10n, referenceEt0Mm: 5.0);
      expect(stages.length, 4);
      expect(crop.rawMm, greaterThan(0));
      expect(crop.kyFactor, greaterThanOrEqualTo(0.9));
    }
    expect(totalAssetBytes, lessThanOrEqualTo(480 * 1024));

    final tomato = CropGuideEntry.allCrops.firstWhere((c) => c.id == 'tomato');
    final calc = tomato.calculateFieldWaterSchedule(
      plotAreaSqm: 100,
      et0MmPerDay: 5.0,
      pumpFlowLpm: 20,
    );
    // mid Kc 1.15 * ET0 5.0 = 5.75 mm/day; / 0.90 eff * 100 m2 = 638.9 L/day
    expect(calc.dailyEtcMm, 5.75);
    expect(calc.dailyLiters, closeTo(638.9, 0.2));
    expect(calc.intervalDays, greaterThanOrEqualTo(1));
    expect(calc.runtimeMinutesPerCycle, greaterThan(0));

    // NaN / Infinity / zero inputs must sanitize safely without throwing
    final safeCalc = tomato.calculateFieldWaterSchedule(
      plotAreaSqm: double.nan,
      et0MmPerDay: double.infinity,
      pumpFlowLpm: 0,
      stageKc: double.nan,
    );
    expect(safeCalc.dailyEtcMm.isFinite, isTrue);
    expect(safeCalc.dailyLiters.isFinite, isTrue);
    expect(safeCalc.runtimeMinutesPerCycle.isFinite, isTrue);
    expect(safeCalc.intervalDays, greaterThanOrEqualTo(1));
  });
}
