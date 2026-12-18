import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

import '../../core/models/device_endpoint.dart';
import '../../core/models/mqtt_config.dart';
import '../../core/protocol/serial_protocol.dart';
import 'greenhouse_transport.dart';

/// Minimal adapter over [MqttServerClient] enabling deterministic unit testing
/// of MQTT subscriptions, retained telemetry, LWT status, and QoS 1 commands.
abstract class MqttClientAdapter {
  Stream<List<MqttReceivedMessage<MqttMessage>>>? get updates;
  Future<bool> connect({String? username, String? password});
  void subscribe(String topic, MqttQos qos);
  int publishString(
    String topic,
    String payload, {
    MqttQos qos = MqttQos.atLeastOnce,
    bool retain = false,
  });
  void disconnect();
  set onDisconnected(VoidCallback? callback);
}

class _RealMqttClientAdapter implements MqttClientAdapter {
  _RealMqttClientAdapter(MqttConfig config)
      : _client = MqttServerClient.withPort(
          config.brokerHost.trim(),
          'agropulse-app-${DateTime.now().millisecondsSinceEpoch % 100000}',
          config.port,
        ) {
    _client.logging(on: false);
    _client.keepAlivePeriod = 30;
    _client.connectionTimeout = 8000;
    _client.socketTimeout = 8000;
    // Keep lifecycle explicit so MQTT disconnects accurately reset UI status & telemetry.
    _client.autoReconnect = false;
    if (config.useTls) {
      _client.secure = true;
    }
    _client.connectionMessage = MqttConnectMessage()
        .withClientIdentifier(_client.clientIdentifier)
        .startClean()
        .withWillQos(MqttQos.atMostOnce);
  }

  final MqttServerClient _client;

  @override
  Stream<List<MqttReceivedMessage<MqttMessage>>>? get updates => _client.updates;

  @override
  set onDisconnected(VoidCallback? callback) {
    _client.onDisconnected = callback;
  }

  @override
  Future<bool> connect({String? username, String? password}) async {
    final status = await _client.connect(
      (username != null && username.isNotEmpty) ? username : null,
      (password != null && password.isNotEmpty) ? password : null,
    );
    return status?.state == MqttConnectionState.connected;
  }

  @override
  void subscribe(String topic, MqttQos qos) {
    _client.subscribe(topic, qos);
  }

  @override
  int publishString(
    String topic,
    String payload, {
    MqttQos qos = MqttQos.atLeastOnce,
    bool retain = false,
  }) {
    final builder = MqttClientPayloadBuilder();
    builder.addUTF8String(payload);
    return _client.publishMessage(
      topic,
      qos,
      builder.payload!,
      retain: retain,
    );
  }

  @override
  void disconnect() {
    _client.disconnect();
  }
}

typedef MqttClientFactory = MqttClientAdapter Function(MqttConfig config);

/// Long-range Cloud MQTT transport implementing [GreenhouseTransport] so the
/// app can monitor telemetry and control pumps over mobile data / internet.
class MqttCloudTransport implements GreenhouseTransport {
  MqttCloudTransport({
    MqttClientFactory? clientFactory,
  }) : _clientFactory =
            clientFactory ?? ((cfg) => _RealMqttClientAdapter(cfg));

  final MqttClientFactory _clientFactory;
  final LineFramingDecoder _decoder = LineFramingDecoder();

  final StreamController<String> _linesController =
      StreamController<String>.broadcast();
  final StreamController<ConnectionStatus> _statusController =
      StreamController<ConnectionStatus>.broadcast();
  final StreamController<int?> _rssiController =
      StreamController<int?>.broadcast();
  final StreamController<String> _errorController =
      StreamController<String>.broadcast();
  final StreamController<bool?> _deviceOnlineController =
      StreamController<bool?>.broadcast();

  ConnectionStatus _currentStatus = ConnectionStatus.disconnected;
  DeviceEndpoint? _activeEndpoint;
  MqttConfig _activeConfig = const MqttConfig();
  MqttClientAdapter? _client;
  StreamSubscription<List<MqttReceivedMessage<MqttMessage>>>? _updatesSub;
  bool? _cloudDeviceOnline;
  bool _manualDisconnect = false;
  bool _disposed = false;
  int _connectEpoch = 0;

  @override
  Stream<String> get incomingLines => _linesController.stream;

  @override
  Stream<ConnectionStatus> get statusStream => _statusController.stream;

  @override
  Stream<int?> get rssiStream => _rssiController.stream;

  @override
  Stream<String> get errorMessages => _errorController.stream;

  Stream<bool?> get cloudDeviceOnlineStream => _deviceOnlineController.stream;
  bool? get isCloudDeviceOnline => _cloudDeviceOnline;
  MqttConfig get activeConfig => _activeConfig;

  @override
  ConnectionStatus get currentStatus => _currentStatus;

  @override
  DeviceEndpoint? get activeEndpoint => _activeEndpoint;

  void updateConfig(MqttConfig config) {
    _activeConfig = config;
  }

  @override
  Future<void> connect(DeviceEndpoint endpoint) async {
    if (_disposed) return;
    await disconnect();
    if (_disposed) return;

    final epoch = ++_connectEpoch;
    _manualDisconnect = false;
    _activeEndpoint = endpoint;
    _setStatus(ConnectionStatus.connecting);

    final cfg = _activeConfig.copyWith(
      brokerHost: endpoint.address.isNotEmpty
          ? endpoint.address
          : _activeConfig.brokerHost,
      port: endpoint.tcpPort > 0 ? endpoint.tcpPort : _activeConfig.port,
    );
    _activeConfig = cfg;

    if (!cfg.isValid) {
      const msg = 'Invalid MQTT broker host, port, or device ID.';
      _activeEndpoint = null;
      _setStatus(ConnectionStatus.error);
      if (!_disposed && !_errorController.isClosed) {
        _errorController.add(msg);
      }
      throw StateError(msg);
    }

    MqttClientAdapter? client;
    try {
      client = _clientFactory(cfg);
      client.onDisconnected = () {
        if (epoch != _connectEpoch || _client != client) return;
        _handleUnexpectedDisconnect();
      };
      _client = client;

      final ok = await client.connect(
        username: cfg.username,
        password: cfg.password,
      );
      if (_disposed || epoch != _connectEpoch) {
        try {
          client.disconnect();
        } catch (_) {}
        return;
      }
      if (!ok) {
        const msg = 'Cloud MQTT broker refused connection.';
        _setStatus(ConnectionStatus.error);
        if (!_errorController.isClosed) {
          _errorController.add(msg);
        }
        throw StateError(msg);
      }

      _updatesSub = client.updates?.listen(_onMqttMessages);

      client.subscribe(cfg.telemetryTopic, MqttQos.atMostOnce);
      client.subscribe(cfg.eventsTopic, MqttQos.atLeastOnce);
      client.subscribe(cfg.statusTopic, MqttQos.atLeastOnce);

      _setStatus(ConnectionStatus.connected);
      if (!_rssiController.isClosed) {
        _rssiController.add(-58);
      }
    } catch (e) {
      if (_disposed || epoch != _connectEpoch) {
        try {
          client?.disconnect();
        } catch (_) {}
        return;
      }
      await _cleanupClient();
      _activeEndpoint = null;
      _setStatus(ConnectionStatus.error);
      if (!_errorController.isClosed) {
        _errorController.add('Cloud MQTT connection failed: $e');
      }
      rethrow;
    }
  }

  void _onMqttMessages(List<MqttReceivedMessage<MqttMessage>> messages) {
    for (final msg in messages) {
      final pubMsg = msg.payload;
      if (pubMsg is! MqttPublishMessage) continue;
      final rawPayload = MqttPublishPayload.bytesToStringAsString(
        pubMsg.payload.message,
      );

      if (msg.topic == _activeConfig.statusTopic) {
        final state = rawPayload.trim().toUpperCase();
        final isOnline = state == 'ONLINE';
        _cloudDeviceOnline = isOnline;
        if (!_deviceOnlineController.isClosed) {
          _deviceOnlineController.add(isOnline);
        }
        continue;
      }

      // Forward incoming telemetry/event lines through the line framer
      final normalized =
          rawPayload.endsWith('\n') ? rawPayload : '$rawPayload\n';
      for (final line in _decoder.addChunk(normalized)) {
        if (!_linesController.isClosed) {
          _linesController.add(line);
        }
      }
    }
  }

  void _handleUnexpectedDisconnect() {
    if (_manualDisconnect || _disposed) return;
    _setStatus(ConnectionStatus.disconnected);
    _setCloudDeviceOnline(false);
    if (!_errorController.isClosed) {
      _errorController.add('Cloud MQTT link lost — check internet connection.');
    }
  }

  @override
  Future<void> sendLine(String line) async {
    final client = _client;
    if (client == null || _currentStatus != ConnectionStatus.connected) {
      throw StateError('Cloud MQTT is not connected.');
    }
    final cleanCmd = line.replaceAll('\r', '').replaceAll('\n', '').trim();
    if (cleanCmd.isEmpty) return;

    client.publishString(
      _activeConfig.cmdTopic,
      cleanCmd,
      qos: MqttQos.atLeastOnce,
      retain: false,
    );
  }

  @override
  Future<void> disconnect() async {
    _connectEpoch++;
    _manualDisconnect = true;
    await _cleanupClient();
    _decoder.reset();
    _activeEndpoint = null;
    _setCloudDeviceOnline(null);
    _setStatus(ConnectionStatus.disconnected);
    if (!_disposed && !_rssiController.isClosed) {
      _rssiController.add(null);
    }
  }

  Future<void> _cleanupClient() async {
    await _updatesSub?.cancel();
    _updatesSub = null;
    try {
      _client?.disconnect();
    } catch (_) {}
    _client = null;
  }

  void _setCloudDeviceOnline(bool? value) {
    _cloudDeviceOnline = value;
    if (!_deviceOnlineController.isClosed) {
      _deviceOnlineController.add(value);
    }
  }

  void _setStatus(ConnectionStatus status) {
    _currentStatus = status;
    if (!_statusController.isClosed) {
      _statusController.add(status);
    }
  }

  @override
  Future<void> dispose() async {
    _disposed = true;
    await disconnect();
    await _linesController.close();
    await _statusController.close();
    await _rssiController.close();
    await _errorController.close();
    await _deviceOnlineController.close();
  }
}
