import 'package:flutter/foundation.dart';

/// Supported hardware and simulation transport channels.
enum TransportKind {
  bluetoothClassic('BT Classic (9600)'),
  bluetoothBle('BLE UART'),
  wifiTcp('Wi-Fi TCP'),
  mqttCloud('Cloud MQTT (Internet)'),
  simulator('Demo Simulator');

  const TransportKind(this.displayName);

  final String displayName;
}

/// Live connection lifecycle state exposed to the UI.
enum ConnectionStatus {
  disconnected('Disconnected'),
  scanning('Scanning'),
  connecting('Connecting'),
  connected('Connected'),
  demo('Demo Active'),
  error('Error');

  const ConnectionStatus(this.label);

  final String label;

  bool get isLinkReady =>
      this == ConnectionStatus.connected || this == ConnectionStatus.demo;
}

/// Discovered or configured controller endpoint (HC-05, HC-06, ESP32, or TCP).
@immutable
class DeviceEndpoint {
  const DeviceEndpoint({
    required this.id,
    required this.name,
    required this.address,
    required this.kind,
    this.bonded = false,
    this.rssi,
    this.baudRate = 9600,
    this.tcpPort = 8888,
  });

  final String id;
  final String name;
  final String address;
  final TransportKind kind;
  final bool bonded;
  final int? rssi;
  final int baudRate;
  final int tcpPort;

  factory DeviceEndpoint.fromNativeMap(Map<dynamic, dynamic> map) {
    final transportRaw = (map['transport'] as String? ?? 'classic').toLowerCase();
    final kind = transportRaw == 'ble'
        ? TransportKind.bluetoothBle
        : TransportKind.bluetoothClassic;
    final address = (map['address'] as String? ?? '').trim();
    final name = (map['name'] as String? ?? '').trim();

    return DeviceEndpoint(
      id: (map['id'] as String?)?.trim().isNotEmpty == true
          ? (map['id'] as String).trim()
          : address,
      name: name.isNotEmpty ? name : 'Controller ($address)',
      address: address,
      kind: kind,
      bonded: map['bonded'] == true,
      rssi: (map['rssi'] as num?)?.toInt(),
      baudRate: 9600,
    );
  }

  /// Heuristic indicator for common Arduino Bluetooth modules.
  bool get isLikelyArduinoModule {
    final upper = name.toUpperCase();
    return upper.contains('AGROPULSE') ||
        upper.contains('HC-05') ||
        upper.contains('HC-06') ||
        upper.contains('ESP32') ||
        upper.contains('GREENHOUSE') ||
        upper.contains('BT05') ||
        upper.contains('HM-10');
  }

  /// Converts RSSI (dBm) to 0..4 signal bars.
  int get signalBars {
    final value = rssi;
    if (value == null) return 3;
    if (value >= -55) return 4;
    if (value >= -67) return 3;
    if (value >= -78) return 2;
    if (value >= -90) return 1;
    return 0;
  }

  DeviceEndpoint copyWith({
    String? id,
    String? name,
    String? address,
    TransportKind? kind,
    bool? bonded,
    int? rssi,
    int? baudRate,
    int? tcpPort,
  }) {
    return DeviceEndpoint(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      kind: kind ?? this.kind,
      bonded: bonded ?? this.bonded,
      rssi: rssi ?? this.rssi,
      baudRate: baudRate ?? this.baudRate,
      tcpPort: tcpPort ?? this.tcpPort,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DeviceEndpoint &&
        other.id == id &&
        other.kind == kind &&
        other.address == address;
  }

  @override
  int get hashCode => Object.hash(id, kind, address);
}
