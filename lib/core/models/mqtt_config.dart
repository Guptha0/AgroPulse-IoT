import 'package:flutter/foundation.dart';

/// Persistent MQTT broker & device provisioning profile for long-range control.
@immutable
class MqttConfig {
  const MqttConfig({
    this.brokerHost = 'broker.hivemq.com',
    this.port = 8883,
    this.useTls = true,
    this.deviceId = 'agropulse-01',
    this.username = '',
    this.password = '',
  });

  final String brokerHost;
  final int port;
  final bool useTls;
  final String deviceId;
  final String username;
  final String password;

  String get cleanDeviceId =>
      deviceId.trim().isEmpty ? 'agropulse-01' : deviceId.trim();

  String get telemetryTopic => 'agropulse/$cleanDeviceId/telemetry';
  String get eventsTopic => 'agropulse/$cleanDeviceId/events';
  String get cmdTopic => 'agropulse/$cleanDeviceId/cmd';
  String get statusTopic => 'agropulse/$cleanDeviceId/status';

  bool get isValid =>
      brokerHost.trim().isNotEmpty &&
      cleanDeviceId.isNotEmpty &&
      port >= 1 &&
      port <= 65535;

  MqttConfig copyWith({
    String? brokerHost,
    int? port,
    bool? useTls,
    String? deviceId,
    String? username,
    String? password,
  }) {
    return MqttConfig(
      brokerHost: brokerHost ?? this.brokerHost,
      port: port ?? this.port,
      useTls: useTls ?? this.useTls,
      deviceId: deviceId ?? this.deviceId,
      username: username ?? this.username,
      password: password ?? this.password,
    );
  }
}
