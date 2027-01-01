import 'dart:async';

import 'package:flutter/services.dart';

import '../../core/models/device_endpoint.dart';
import '../../core/protocol/serial_protocol.dart';
import 'greenhouse_transport.dart';

/// Native platform-channel bridge for Android Bluetooth Classic SPP (9600 baud)
/// and BLE GATT UART (ESP32 NUS / HM-10 FFE0).
class BluetoothSerialTransport
    implements GreenhouseTransport, BluetoothDiscoveryService {
  BluetoothSerialTransport({
    MethodChannel? methodChannel,
    EventChannel? eventChannel,
  })  : _methodChannel =
            methodChannel ?? const MethodChannel('com.greenhouse.iot/bluetooth_serial'),
        _eventChannel =
            eventChannel ?? const EventChannel('com.greenhouse.iot/bluetooth_events') {
    _ensureEventSubscription();
  }

  final MethodChannel _methodChannel;
  final EventChannel _eventChannel;
  final LineFramingDecoder _framingDecoder = LineFramingDecoder();

  final StreamController<String> _incomingLinesController =
      StreamController<String>.broadcast();
  final StreamController<ConnectionStatus> _statusController =
      StreamController<ConnectionStatus>.broadcast();
  final StreamController<int?> _rssiController =
      StreamController<int?>.broadcast();
  final StreamController<String> _errorController =
      StreamController<String>.broadcast();
  final StreamController<DeviceEndpoint> _discoveredController =
      StreamController<DeviceEndpoint>.broadcast();
  final StreamController<bool> _scanningController =
      StreamController<bool>.broadcast();

  StreamSubscription<dynamic>? _eventSubscription;
  Timer? _rssiTimer;
  ConnectionStatus _currentStatus = ConnectionStatus.disconnected;
  DeviceEndpoint? _activeEndpoint;
  bool _disposed = false;
  int _connectEpoch = 0;

  void _emitError(String message) {
    if (!_disposed && !_errorController.isClosed) {
      _errorController.add(message);
    }
  }

  @override
  Stream<String> get incomingLines => _incomingLinesController.stream;

  @override
  Stream<ConnectionStatus> get statusStream => _statusController.stream;

  @override
  Stream<int?> get rssiStream => _rssiController.stream;

  @override
  Stream<String> get errorMessages => _errorController.stream;

  @override
  Stream<DeviceEndpoint> get discoveredDevices => _discoveredController.stream;

  @override
  Stream<bool> get scanningState => _scanningController.stream;

  @override
  ConnectionStatus get currentStatus => _currentStatus;

  @override
  DeviceEndpoint? get activeEndpoint => _activeEndpoint;

  void _ensureEventSubscription() {
    if (_eventSubscription != null) return;
    try {
      _eventSubscription = _eventChannel.receiveBroadcastStream().listen(
        _handleNativeEvent,
        onError: (Object error) {
          _emitError('Bluetooth stream error: $error');
        },
      );
    } on MissingPluginException {
      // Desktop/Web host without native Android BT bridge.
    }
  }

  void _handleNativeEvent(dynamic rawEvent) {
    if (_disposed || rawEvent is! Map) return;
    final event = Map<String, dynamic>.from(rawEvent);
    final type = event['type'] as String?;

    switch (type) {
      case 'deviceFound':
        final rawDevice = event['device'];
        if (rawDevice is Map) {
          final endpoint = DeviceEndpoint.fromNativeMap(rawDevice);
          if (endpoint.address.isNotEmpty && !_discoveredController.isClosed) {
            _discoveredController.add(endpoint);
          }
        }
      case 'discoveryState':
        final scanning = event['scanning'] == true;
        if (!_scanningController.isClosed) {
          _scanningController.add(scanning);
        }
        final err = event['error'] as String?;
        if (err != null && err.isNotEmpty) {
          _emitError(err);
        }
      case 'connectionState':
        final state = event['state'] as String? ?? 'disconnected';
        final message = event['message'] as String?;
        if (state == 'connecting') {
          _setStatus(ConnectionStatus.connecting);
        } else if (state == 'connected') {
          _setStatus(ConnectionStatus.connected);
          _startRssiPolling();
        } else if (state == 'error') {
          _stopRssiPolling();
          _activeEndpoint = null;
          _setStatus(ConnectionStatus.error);
          if (message != null && message.isNotEmpty) {
            _emitError(message);
          }
        } else {
          _stopRssiPolling();
          _activeEndpoint = null;
          _setStatus(ConnectionStatus.disconnected);
          if (message != null && message.isNotEmpty) {
            _emitError(message);
          }
        }
      case 'data':
        final rawBytes = event['rawBytes'];
        final List<String> decodedLines;
        if (rawBytes is List<int>) {
          decodedLines = _framingDecoder.addBytes(rawBytes);
        } else {
          final chunk = event['bytes'] as String? ?? '';
          decodedLines = _framingDecoder.addChunk(chunk);
        }
        for (final line in decodedLines) {
          if (!_incomingLinesController.isClosed) {
            _incomingLinesController.add(line);
          }
        }
      case 'rssi':
        final rssi = (event['rssi'] as num?)?.toInt();
        if (!_rssiController.isClosed) {
          _rssiController.add(rssi);
        }
    }
  }

  void _setStatus(ConnectionStatus status) {
    if (_disposed || _currentStatus == status) return;
    _currentStatus = status;
    if (!_statusController.isClosed) {
      _statusController.add(status);
    }
  }

  void _startRssiPolling() {
    _rssiTimer?.cancel();
    _rssiTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
      if (_disposed || _currentStatus != ConnectionStatus.connected) return;
      try {
        final rssi = await _methodChannel.invokeMethod<int>('readRssi');
        if (!_disposed &&
            rssi != null &&
            _currentStatus == ConnectionStatus.connected &&
            !_rssiController.isClosed) {
          _rssiController.add(rssi);
        }
      } catch (_) {
        // Ignore transient RSSI query issues.
      }
    });
  }

  void _stopRssiPolling() {
    _rssiTimer?.cancel();
    _rssiTimer = null;
  }

  @override
  Future<bool> isBluetoothSupported() async {
    try {
      return await _methodChannel.invokeMethod<bool>('isBluetoothSupported') ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<bool> isBluetoothEnabled() async {
    try {
      return await _methodChannel.invokeMethod<bool>('isBluetoothEnabled') ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<BluetoothPermissionStatus> ensurePermissions() async {
    try {
      final result = await _methodChannel
          .invokeMapMethod<String, dynamic>('checkAndRequestPermissions');
      if (result == null) {
        return const BluetoothPermissionStatus(granted: false);
      }
      final missingRaw = result['missing'] as List<dynamic>? ?? const [];
      return BluetoothPermissionStatus(
        granted: result['granted'] == true,
        missing: missingRaw.map((e) => e.toString()).toList(),
        permanentlyDenied: result['permanentlyDenied'] == true,
      );
    } on MissingPluginException {
      return const BluetoothPermissionStatus(
        granted: false,
        missing: ['Android native Bluetooth bridge unavailable on this platform'],
      );
    } on PlatformException catch (e) {
      _errorController.add(e.message ?? 'Permission check failed');
      return const BluetoothPermissionStatus(granted: false);
    }
  }

  @override
  Future<bool> requestEnableBluetooth() async {
    try {
      return await _methodChannel.invokeMethod<bool>('requestEnableBluetooth') ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException catch (e) {
      _errorController.add(e.message ?? 'Could not enable Bluetooth');
      return false;
    }
  }

  @override
  Future<List<DeviceEndpoint>> getPairedDevices() async {
    try {
      final list =
          await _methodChannel.invokeListMethod<dynamic>('getPairedDevices') ??
              const [];
      return list
          .whereType<Map<dynamic, dynamic>>()
          .map(DeviceEndpoint.fromNativeMap)
          .where((d) => d.address.isNotEmpty)
          .toList();
    } on MissingPluginException {
      return const [];
    } on PlatformException catch (e) {
      _errorController.add(e.message ?? 'Failed to read paired devices');
      return const [];
    }
  }

  @override
  Future<void> startScan() async {
    try {
      _ensureEventSubscription();
      await _methodChannel.invokeMethod<bool>('startDiscovery');
    } on MissingPluginException {
      throw StateError(
        'Bluetooth scanning requires an Android device. Enable Demo Mode or use Wi-Fi TCP.',
      );
    } on PlatformException catch (e) {
      throw StateError(e.message ?? 'Bluetooth scan failed');
    }
  }

  @override
  Future<void> stopScan() async {
    try {
      await _methodChannel.invokeMethod<bool>('stopDiscovery');
    } on MissingPluginException {
      // No-op on non-Android hosts.
    } on PlatformException {
      // Ignore stop failures when adapter is off.
    }
  }

  @override
  Future<void> connect(DeviceEndpoint endpoint) async {
    if (_disposed) return;
    final epoch = ++_connectEpoch;
    _ensureEventSubscription();
    _framingDecoder.reset();
    _activeEndpoint = endpoint;
    _setStatus(ConnectionStatus.connecting);

    try {
      final transportArg =
          endpoint.kind == TransportKind.bluetoothBle ? 'ble' : 'classic';
      final response =
          await _methodChannel.invokeMapMethod<String, dynamic>('connect', {
        'address': endpoint.address,
        'transport': transportArg,
        'baudRate': endpoint.baudRate,
      });
      if (_disposed || epoch != _connectEpoch) {
        return;
      }
      if (response?['status'] == 'connected') {
        _setStatus(ConnectionStatus.connected);
        _startRssiPolling();
      }
    } on MissingPluginException {
      if (_disposed || epoch != _connectEpoch) return;
      _activeEndpoint = null;
      _setStatus(ConnectionStatus.error);
      throw StateError(
        'Bluetooth Serial requires Android hardware. Use Demo Mode or Wi-Fi TCP bridge.',
      );
    } on PlatformException catch (e) {
      if (_disposed || epoch != _connectEpoch) return;
      _activeEndpoint = null;
      _setStatus(ConnectionStatus.error);
      throw StateError(e.message ?? 'Failed to connect to ${endpoint.name}');
    }
  }

  @override
  Future<void> disconnect() async {
    _connectEpoch++;
    _stopRssiPolling();
    try {
      await _methodChannel.invokeMethod<bool>('disconnect');
    } on MissingPluginException {
      // Ignore on unsupported host.
    } on PlatformException {
      // Proceed with local teardown.
    } finally {
      _activeEndpoint = null;
      _framingDecoder.reset();
      _setStatus(ConnectionStatus.disconnected);
      if (!_disposed && !_rssiController.isClosed) {
        _rssiController.add(null);
      }
    }
  }

  @override
  Future<void> sendLine(String line) async {
    if (_currentStatus != ConnectionStatus.connected) {
      throw StateError('Not connected to Bluetooth controller.');
    }
    final framed = line.endsWith('\n') ? line : '$line\n';
    try {
      await _methodChannel.invokeMethod<bool>('write', {'data': framed});
    } on PlatformException catch (e) {
      throw StateError(e.message ?? 'Serial write failed');
    }
  }

  @override
  Future<void> dispose() async {
    _disposed = true;
    _stopRssiPolling();
    await _eventSubscription?.cancel();
    await _incomingLinesController.close();
    await _statusController.close();
    await _rssiController.close();
    await _errorController.close();
    await _discoveredController.close();
    await _scanningController.close();
  }
}
