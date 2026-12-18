import '../../core/models/device_endpoint.dart';

/// Result of checking/requesting Android runtime Bluetooth permissions.
class BluetoothPermissionStatus {
  const BluetoothPermissionStatus({
    required this.granted,
    this.missing = const [],
    this.permanentlyDenied = false,
  });

  final bool granted;
  final List<String> missing;
  final bool permanentlyDenied;
}

/// Abstract discovery interface for Bluetooth Classic (HC-05/HC-06) and BLE (ESP32).
abstract class BluetoothDiscoveryService {
  Stream<DeviceEndpoint> get discoveredDevices;
  Stream<bool> get scanningState;

  Future<bool> isBluetoothSupported();
  Future<bool> isBluetoothEnabled();
  Future<BluetoothPermissionStatus> ensurePermissions();
  Future<bool> requestEnableBluetooth();
  Future<List<DeviceEndpoint>> getPairedDevices();
  Future<void> startScan();
  Future<void> stopScan();
}

/// Transport-agnostic serial line interface supporting Bluetooth SPP, BLE UART, Wi-Fi TCP, and Simulation.
abstract class GreenhouseTransport {
  Stream<String> get incomingLines;
  Stream<ConnectionStatus> get statusStream;
  Stream<int?> get rssiStream;
  Stream<String> get errorMessages;

  ConnectionStatus get currentStatus;
  DeviceEndpoint? get activeEndpoint;

  Future<void> connect(DeviceEndpoint endpoint);
  Future<void> disconnect();
  Future<void> sendLine(String line);
  Future<void> dispose();
}
