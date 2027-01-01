import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:greenhouse_iot/core/models/crop_guide.dart';
import 'package:greenhouse_iot/core/models/device_endpoint.dart';
import 'package:greenhouse_iot/core/models/log_entry.dart';
import 'package:greenhouse_iot/core/models/telemetry_snapshot.dart';
import 'package:greenhouse_iot/services/storage/settings_repository.dart';
import 'package:greenhouse_iot/services/transport/bluetooth_serial_transport.dart';
import 'package:greenhouse_iot/services/transport/greenhouse_transport.dart';
import 'package:greenhouse_iot/services/transport/wifi_tcp_transport.dart';
import 'package:greenhouse_iot/state/greenhouse_controller.dart';

class _FakeBridgeTransport implements GreenhouseTransport {
  final StreamController<String> _lines = StreamController<String>.broadcast();
  final StreamController<ConnectionStatus> _status =
      StreamController<ConnectionStatus>.broadcast();
  final StreamController<int?> _rssi = StreamController<int?>.broadcast();
  final StreamController<String> _errors = StreamController<String>.broadcast();

  ConnectionStatus _currentStatus = ConnectionStatus.disconnected;
  DeviceEndpoint? _endpoint;
  final List<String> sentLines = [];
  int connectCount = 0;
  Duration sendDelay = Duration.zero;

  @override
  Stream<String> get incomingLines => _lines.stream;

  @override
  Stream<ConnectionStatus> get statusStream => _status.stream;

  @override
  Stream<int?> get rssiStream => _rssi.stream;

  @override
  Stream<String> get errorMessages => _errors.stream;

  @override
  ConnectionStatus get currentStatus => _currentStatus;

  @override
  DeviceEndpoint? get activeEndpoint => _endpoint;

  void emitLine(String line) => _lines.add(line);

  @override
  Future<void> connect(DeviceEndpoint endpoint) async {
    connectCount++;
    _endpoint = endpoint;
    _currentStatus = ConnectionStatus.connected;
    _status.add(_currentStatus);
  }

  @override
  Future<void> disconnect() async {
    _endpoint = null;
    _currentStatus = ConnectionStatus.disconnected;
    _status.add(_currentStatus);
  }

  @override
  Future<void> sendLine(String line) async {
    if (sendDelay > Duration.zero) {
      await Future<void>.delayed(sendDelay);
    }
    sentLines.add(line);
  }

  @override
  Future<void> dispose() async {
    await _lines.close();
    await _status.close();
    await _rssi.close();
    await _errors.close();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('DeviceEndpoint identifies AgroPulse-ESP32 BLE bridge as Arduino module',
      () {
    final endpoint = DeviceEndpoint.fromNativeMap({
      'id': 'AA:BB:CC:DD:EE:FF',
      'name': 'AgroPulse-ESP32',
      'address': 'AA:BB:CC:DD:EE:FF',
      'transport': 'ble',
      'bonded': false,
      'rssi': -54,
    });

    expect(endpoint.kind, TransportKind.bluetoothBle);
    expect(endpoint.isLikelyArduinoModule, isTrue);
    expect(endpoint.signalBars, 4);
  });

  test('WifiTcpTransport handles fragmented frames and clean reconnects',
      () async {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(server.close);

    final transport = WifiTcpTransport();
    addTearDown(transport.dispose);

    final receivedOnApp = <String>[];
    final sub = transport.incomingLines.listen(receivedOnApp.add);
    addTearDown(sub.cancel);

    final receivedOnServer = <String>[];
    final clientConnected = Completer<Socket>();
    final serverSub = server.listen((client) {
      if (!clientConnected.isCompleted) {
        clientConnected.complete(client);
      }
      utf8.decoder.bind(client).listen((chunk) {
        receivedOnServer.add(chunk);
      });
    });
    addTearDown(serverSub.cancel);

    final endpoint = DeviceEndpoint(
      id: '127.0.0.1:${server.port}',
      name: 'AgroPulse-AP',
      address: '127.0.0.1',
      kind: TransportKind.wifiTcp,
      tcpPort: server.port,
    );

    await transport.connect(endpoint);
    final serverSocket = await clientConnected.future;

    // Split a telemetry frame across two separate TCP writes
    serverSocket.add(utf8.encode('DATA,soilPct:48,soilRaw:590,'));
    await serverSocket.flush();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    serverSocket.add(
      utf8.encode(
        'soilStat:OPTIMAL,tankRaw:440,tankStat:MEDIUM,pump1:0,pump2:0,mode:AUTO\n',
      ),
    );
    await serverSocket.flush();

    await transport.sendLine('MODE:MANUAL\n');
    await Future<void>.delayed(const Duration(milliseconds: 40));

    expect(receivedOnApp, hasLength(1));
    expect(receivedOnApp.first, contains('soilPct:48'));
    expect(receivedOnServer.join(), contains('MODE:MANUAL\n'));

    // Disconnect and immediately reconnect to verify zero leaked sockets/state
    await transport.disconnect();
    expect(transport.currentStatus, ConnectionStatus.disconnected);
    await serverSocket.close();

    final server2 = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(server2.close);
    final secondLine = Completer<void>();
    server2.listen((client) {
      client.write(
        'DATA,soilPct:55,soilRaw:520,soilStat:OPTIMAL,tankRaw:500,tankStat:MEDIUM,pump1:0,pump2:0,mode:AUTO\n',
      );
      unawaited(client.flush().then((_) {
        if (!secondLine.isCompleted) secondLine.complete();
      }));
    });

    await transport.connect(
      endpoint.copyWith(id: '127.0.0.1:${server2.port}', tcpPort: server2.port),
    );
    await secondLine.future;
    await Future<void>.delayed(const Duration(milliseconds: 40));

    expect(receivedOnApp, hasLength(2));
    expect(receivedOnApp.last, contains('soilPct:55'));
  });

  test(
      'Controller blocks pump command before first telemetry frame and clears telemetry on unexpected disconnect',
      () async {
    final fakeWifi = _FakeBridgeTransport();
    final controller = GreenhouseController(
      wifiTransport: fakeWifi,
      settingsRepository: SettingsRepository(),
      autoLoadSettings: false,
    );
    addTearDown(() async {
      await controller.disconnect();
      controller.dispose();
    });

    await controller.connectWifiBridge('192.168.4.1', 8888);

    // Before any DATA frame arrives, manual pump override must be blocked safely
    final preFrameErr = await controller.setPump1(true);
    expect(preFrameErr, isNotNull);
    expect(fakeWifi.sentLines, isEmpty);

    fakeWifi.emitLine(
      'DATA,soilPct:42,soilRaw:650,soilStat:OPTIMAL,tankRaw:500,tankStat:MEDIUM,pump1:0,pump2:0,mode:MANUAL',
    );
    await Future<void>.delayed(Duration.zero);
    expect(controller.latestTelemetry, isNotNull);
    expect(await controller.setPump1(true), isNull);
    expect(fakeWifi.sentLines, contains('PUMP1:1\n'));

    // Unexpected transport disconnect clears stale telemetry and active device
    await fakeWifi.disconnect();
    await Future<void>.delayed(Duration.zero);
    expect(controller.latestTelemetry, isNull);
    expect(controller.connectedDevice, isNull);
    expect(controller.isTelemetryStale, isFalse);
  });

  test(
      'GreenhouseController surfaces ACK/ERR:DRY_RUN_LOCKOUT and clears stale telemetry >4s',
      () async {
    final fakeWifi = _FakeBridgeTransport();
    final controller = GreenhouseController(
      wifiTransport: fakeWifi,
      settingsRepository: SettingsRepository(),
      autoLoadSettings: false,
      staleTelemetryTimeout: const Duration(seconds: 4),
    );
    addTearDown(() async {
      await controller.disconnect();
      controller.dispose();
    });

    await controller.connectWifiBridge('192.168.4.1', 8888);

    fakeWifi.emitLine(
      'DATA,soilPct:34,soilRaw:700,soilStat:DRY,tankRaw:420,tankStat:MEDIUM,pump1:1,pump2:0,mode:MANUAL',
    );
    await Future<void>.delayed(Duration.zero);
    expect(controller.latestTelemetry, isNotNull);
    expect(controller.latestTelemetry!.pump1On, isTrue);

    fakeWifi.emitLine('ACK:CFG_UPDATED');
    fakeWifi.emitLine('ERR:DRY_RUN_LOCKOUT');
    await Future<void>.delayed(Duration.zero);

    expect(controller.latestTelemetry!.pump1On, isFalse);
    expect(controller.latestTelemetry!.tankStatus, TankLevelStatus.empty);
    expect(
      controller.activityLog.any(
        (e) => e.code == ActivityEventCode.ackCfg,
      ),
      isTrue,
    );
    expect(
      controller.activityLog.any(
        (e) =>
            e.code == ActivityEventCode.dryRunLocked &&
            e.message.contains('SAFETY LOCKOUT (Controller)'),
      ),
      isTrue,
    );

    // Simulate >4 seconds without receiving any DATA frame
    controller.evaluateTelemetryStaleness(
      now: controller.lastUpdatedAt!.add(const Duration(seconds: 5)),
    );
    expect(controller.latestTelemetry, isNull);
    expect(controller.isTelemetryStale, isTrue);
    expect(
      controller.activityLog.any(
        (e) => e.code == ActivityEventCode.staleCleared,
      ),
      isTrue,
    );

    // Next fresh DATA frame clears stale flag and restores telemetry
    fakeWifi.emitLine(
      'DATA,soilPct:60,soilRaw:490,soilStat:OPTIMAL,tankRaw:520,tankStat:MEDIUM,pump1:0,pump2:0,mode:AUTO',
    );
    await Future<void>.delayed(Duration.zero);
    expect(controller.isTelemetryStale, isFalse);
    expect(controller.latestTelemetry?.soilPct, 60);
  });

  test(
      'Controller auto-reconnects after unexpected drop, cancels on manual disconnect, and sends REFRESH',
      () async {
    final fakeWifi = _FakeBridgeTransport();
    final controller = GreenhouseController(
      wifiTransport: fakeWifi,
      settingsRepository: SettingsRepository(),
      autoLoadSettings: false,
      reconnectBaseDelay: const Duration(milliseconds: 25),
    );
    addTearDown(() async {
      await controller.disconnect();
      controller.dispose();
    });

    await controller.connectWifiBridge('192.168.4.1', 8888);
    expect(fakeWifi.connectCount, 1);

    // Header refresh sends REFRESH\n over active link
    final refreshErr = await controller.refreshNow();
    expect(refreshErr, isNull);
    expect(fakeWifi.sentLines, contains('REFRESH\n'));

    // Unexpected transport drop triggers bounded auto-reconnect
    await fakeWifi.disconnect();
    await Future<void>.delayed(Duration.zero);
    expect(controller.isAutoReconnecting, isTrue);
    expect(controller.reconnectAttempts, 1);

    // Wait past 1x backoff (25ms) -> reconnects and clears attempt counter
    await Future<void>.delayed(const Duration(milliseconds: 65));
    expect(fakeWifi.connectCount, 2);
    expect(controller.connectionStatus, ConnectionStatus.connected);
    expect(controller.isAutoReconnecting, isFalse);
    expect(controller.reconnectAttempts, 0);

    // Manual disconnect must NOT trigger auto-reconnect
    await controller.disconnect();
    await Future<void>.delayed(const Duration(milliseconds: 65));
    expect(controller.isAutoReconnecting, isFalse);
    expect(fakeWifi.connectCount, 2);

    // Disabling auto-reconnect persists preference and suppresses retries
    await controller.setAutoReconnect(false);
    expect(controller.autoReconnectEnabled, isFalse);
    expect(await SettingsRepository().loadAutoReconnect(), isFalse);
    await controller.connectWifiBridge('192.168.4.1', 8888);
    expect(fakeWifi.connectCount, 3);
    await fakeWifi.disconnect();
    await Future<void>.delayed(const Duration(milliseconds: 65));
    expect(controller.isAutoReconnecting, isFalse);
    expect(controller.reconnectAttempts, 0);
    expect(fakeWifi.connectCount, 3);
  });

  test(
      'Optimistic setMode unlocks setPump1 immediately and command timeout triggers self-heal',
      () async {
    final fakeWifi = _FakeBridgeTransport();
    final controller = GreenhouseController(
      wifiTransport: fakeWifi,
      settingsRepository: SettingsRepository(),
      autoLoadSettings: false,
      commandTimeout: const Duration(milliseconds: 50),
      selfHealCooldown: const Duration(milliseconds: 10),
    );
    addTearDown(() async {
      await controller.disconnect();
      controller.dispose();
    });

    await controller.connectWifiBridge('192.168.4.1', 8888);
    fakeWifi.emitLine(
      'DATA,soilPct:42,soilRaw:650,soilStat:OPTIMAL,tankRaw:500,tankStat:MEDIUM,pump1:0,pump2:0,mode:AUTO',
    );
    await Future<void>.delayed(Duration.zero);
    expect(controller.effectiveMode, ControlMode.auto);

    // Switching to MANUAL immediately updates effectiveMode and guards against stale pre-flight AUTO frames
    expect(await controller.setMode(ControlMode.manual), isNull);
    expect(controller.effectiveMode, ControlMode.manual);

    // Simulate delayed in-flight packet still reporting mode:AUTO
    fakeWifi.emitLine(
      'DATA,soilPct:42,soilRaw:650,soilStat:OPTIMAL,tankRaw:500,tankStat:MEDIUM,pump1:0,pump2:0,mode:AUTO',
    );
    await Future<void>.delayed(Duration.zero);
    expect(controller.effectiveMode, ControlMode.manual);

    // Tapping Pump 1 works immediately without waiting for controller round-trip
    expect(await controller.setPump1(true), isNull);
    expect(fakeWifi.sentLines, contains('PUMP1:1\n'));
    expect(controller.effectivePump1On, isTrue);

    // Command timeout sets commandTimeout error category & triggers self-heal REFRESH\n
    fakeWifi.sendDelay = const Duration(milliseconds: 120);
    final timeoutErr = await controller.setPump2(true);
    expect(timeoutErr, isNotNull);
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(controller.activeErrorCategory, AgroErrorCategory.commandTimeout);

    // Valid telemetry recovery clears error state & stale flag
    fakeWifi.sendDelay = Duration.zero;
    fakeWifi.emitLine(
      'DATA,soilPct:45,soilRaw:610,soilStat:OPTIMAL,tankRaw:520,tankStat:MEDIUM,pump1:1,pump2:0,mode:MANUAL',
    );
    await Future<void>.delayed(Duration.zero);
    expect(controller.activeErrorCategory, isNull);
  });

  test(
      'Custom crops validate hysteresis, persist in SharedPreferences, and generate bug diagnostics',
      () async {
    final repo = SettingsRepository();
    final controller = GreenhouseController(
      settingsRepository: repo,
      autoLoadSettings: false,
    );
    addTearDown(controller.dispose);

    // Built-in crops expanded to 15
    expect(CropGuideEntry.builtInCrops.length, 15);

    // Reject hysteresis gap < 5%
    final invalidErr = await controller.addCustomCrop(
      const CustomCropInput(
        id: '',
        name: 'Mint',
        category: CropCategory.leafy,
        startPct: 60,
        stopPct: 62,
      ),
    );
    expect(invalidErr, isNotNull);

    // Valid create, edit, persist, and delete
    final addErr = await controller.addCustomCrop(
      const CustomCropInput(
        id: '',
        name: 'Strawberry',
        category: CropCategory.fruits,
        startPct: 50,
        stopPct: 75,
        notes: 'Mulch bed with straw',
      ),
    );
    expect(addErr, isNull);
    expect(controller.customCrops.length, 1);
    expect(controller.allCrops.length, 16);
    expect(controller.allCrops.first.isCustom, isTrue);

    final reloaded = await repo.loadCustomCrops();
    expect(reloaded.length, 1);
    expect(reloaded.first.name, 'Strawberry');
    expect(reloaded.first.notes, 'Mulch bed with straw');

    await controller.updateCustomCrop(
      controller.customCrops.first.copyWith(startPct: 55, stopPct: 80),
    );
    expect((await repo.loadCustomCrops()).first.startPct, 55);

    // Diagnostic report contains app version, category, notes, and state
    final report = controller.buildDiagnosticReport(
      category: 'Button not working',
      description: 'Pump 1 button check',
    );
    expect(report, contains('AgroPulse IoT Diagnostic Report'));
    expect(report, contains('Button not working'));
    expect(report, contains('Pump 1 button check'));
    expect(report, contains(GreenhouseController.appVersion));

    await controller.deleteCustomCrop(controller.customCrops.first.id);
    expect(controller.customCrops, isEmpty);
    expect((await repo.loadCustomCrops()), isEmpty);
  });

  test(
      'Controller processes split TCP JSON packets, ignores status/malformed JSON safely, and handles Classic BT AgroPulse-BT chunks',
      () async {
    // Part A: Split JSON packets over real WifiTcpTransport + status/malformed safety
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(server.close);

    final clientConnected = Completer<Socket>();
    final serverSub = server.listen((client) {
      if (!clientConnected.isCompleted) clientConnected.complete(client);
    });
    addTearDown(serverSub.cancel);

    final controller = GreenhouseController(
      settingsRepository: SettingsRepository(),
      autoLoadSettings: false,
    );
    addTearDown(() async {
      await controller.disconnect();
      controller.dispose();
    });

    await controller.connectWifiBridge('127.0.0.1', server.port);
    final tcpPeer = await clientConnected.future;

    // 1. Send benign status JSON before Uno boots -> keeps connected, no error
    tcpPeer.add(utf8.encode('\r\n{"status":"waiting_for_uno"}\r\n'));
    await tcpPeer.flush();
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(controller.connectionStatus, ConnectionStatus.connected);
    expect(controller.activeErrorCategory, isNull);
    expect(controller.lastRawPacket, '{"status":"waiting_for_uno"}');

    // 2. Send split JSON telemetry packet across two TCP writes
    tcpPeer.add(utf8.encode('{"soil1":50,"soil2":52,"tank":67,'));
    await tcpPeer.flush();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(controller.latestTelemetry, isNull);
    tcpPeer.add(utf8.encode('"temp":29.2,"hum":62.0,"pump1":0,"pump2":0}\n'));
    await tcpPeer.flush();
    await Future<void>.delayed(const Duration(milliseconds: 30));

    expect(controller.latestTelemetry, isNotNull);
    expect(controller.latestTelemetry!.soil1Pct, 50);
    expect(controller.latestTelemetry!.soil2Pct, 52);
    expect(controller.latestTelemetry!.tankPct, 67);
    expect(controller.latestTelemetry!.temperatureC, 29.2);
    expect(controller.latestTelemetry!.humidityPct, 62.0);
    expect(controller.latestTelemetry!.pump1On, isFalse);
    expect(controller.latestTelemetry!.pump2On, isFalse);

    // 3. Single malformed JSON + status packet must NOT wipe valid telemetry or drop link
    tcpPeer.add(utf8.encode('{"soil1":99, broken\n{"status":"waiting_for_uno"}\n'));
    await tcpPeer.flush();
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(controller.connectionStatus, ConnectionStatus.connected);
    expect(controller.latestTelemetry!.soil1Pct, 50);
    expect(controller.latestTelemetry!.soil2Pct, 52);

    // Part B: Classic Bluetooth SPP ("AgroPulse-BT") via BluetoothSerialTransport
    const btMethod = MethodChannel('com.greenhouse.iot/bluetooth_serial');
    const btEventName = 'com.greenhouse.iot/bluetooth_events';
    MockStreamHandlerEventSink? btSink;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockStreamHandler(
      const EventChannel(btEventName),
      MockStreamHandler.inline(
        onListen: (_, sink) => btSink = sink,
        onCancel: (_) => btSink = null,
      ),
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(btMethod, (call) async {
      if (call.method == 'connect') {
        Future<void>.microtask(() {
          btSink?.success({
            'type': 'connectionState',
            'state': 'connected',
            'address': '11:22:33:44:55:66',
            'name': 'AgroPulse-BT',
            'transport': 'classic',
          });
          btSink?.success({
            'type': 'data',
            'bytes': '{"soil1":42,"soil2":38,',
            'rawBytes': utf8.encode('{"soil1":42,"soil2":38,'),
          });
          btSink?.success({
            'type': 'data',
            'bytes': '"tank":75,"temp":28.0,"hum":60.0,"pump1":1,"pump2":0}\n',
            'rawBytes': utf8.encode(
              '"tank":75,"temp":28.0,"hum":60.0,"pump1":1,"pump2":0}\n',
            ),
          });
        });
        return {'status': 'connected', 'transport': 'classic', 'baudRate': 9600};
      }
      if (call.method == 'disconnect') return true;
      return null;
    });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(btMethod, null);
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockStreamHandler(const EventChannel(btEventName), null);
    });

    final btTransport = BluetoothSerialTransport(
      methodChannel: btMethod,
      eventChannel: const EventChannel(btEventName),
    );
    final btController = GreenhouseController(
      bluetoothTransport: btTransport,
      settingsRepository: SettingsRepository(),
      autoLoadSettings: false,
    );
    addTearDown(() async {
      await btController.disconnect();
      btController.dispose();
    });

    const btEndpoint = DeviceEndpoint(
      id: '11:22:33:44:55:66',
      name: 'AgroPulse-BT',
      address: '11:22:33:44:55:66',
      kind: TransportKind.bluetoothClassic,
      bonded: true,
    );
    expect(btEndpoint.isLikelyArduinoModule, isTrue);

    await btController.connectToDevice(btEndpoint);
    await Future<void>.delayed(const Duration(milliseconds: 30));

    expect(btController.connectionStatus, ConnectionStatus.connected);
    expect(btController.latestTelemetry, isNotNull);
    expect(btController.latestTelemetry!.soil1Pct, 42);
    expect(btController.latestTelemetry!.soil2Pct, 38);
    expect(btController.latestTelemetry!.tankPct, 75);
    expect(btController.latestTelemetry!.temperatureC, 28.0);
    expect(btController.latestTelemetry!.humidityPct, 60.0);
    expect(btController.latestTelemetry!.pump1On, isTrue);
    expect(btController.latestTelemetry!.pump2On, isFalse);
  });
}
