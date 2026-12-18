import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';

import '../../core/models/device_endpoint.dart';
import '../../core/protocol/serial_protocol.dart';
import 'greenhouse_transport.dart';

/// TCP serial-over-Wi-Fi transport for ESP8266 / ESP32 transparent UART bridges.
/// Automatically binds local Wi-Fi on Android when cellular mobile data is active.
class WifiTcpTransport implements GreenhouseTransport {
  WifiTcpTransport({MethodChannel? wifiNetworkChannel})
      : _wifiChannel = wifiNetworkChannel ??
            const MethodChannel('com.greenhouse.iot/wifi_network');

  final MethodChannel _wifiChannel;
  final LineFramingDecoder _framingDecoder = LineFramingDecoder();

  final StreamController<String> _incomingLinesController =
      StreamController<String>.broadcast();
  final StreamController<ConnectionStatus> _statusController =
      StreamController<ConnectionStatus>.broadcast();
  final StreamController<int?> _rssiController =
      StreamController<int?>.broadcast();
  final StreamController<String> _errorController =
      StreamController<String>.broadcast();

  Socket? _socket;
  StreamSubscription<List<int>>? _socketSubscription;
  ConnectionStatus _currentStatus = ConnectionStatus.disconnected;
  DeviceEndpoint? _activeEndpoint;
  bool _boundProcessToWifi = false;
  bool _disposed = false;
  int _connectEpoch = 0;

  @override
  Stream<String> get incomingLines => _incomingLinesController.stream;

  @override
  Stream<ConnectionStatus> get statusStream => _statusController.stream;

  @override
  Stream<int?> get rssiStream => _rssiController.stream;

  @override
  Stream<String> get errorMessages => _errorController.stream;

  @override
  ConnectionStatus get currentStatus => _currentStatus;

  @override
  DeviceEndpoint? get activeEndpoint => _activeEndpoint;

  void _setStatus(ConnectionStatus status) {
    if (_disposed || _currentStatus == status) return;
    _currentStatus = status;
    if (!_statusController.isClosed) {
      _statusController.add(status);
    }
  }

  void _emitError(String message) {
    if (!_disposed && !_errorController.isClosed) {
      _errorController.add(message);
    }
  }

  Future<bool> _bindWifiIfSupported(String host) async {
    // Only bind for LAN/SoftAP addresses (avoid breaking localhost tests).
    if (host == '127.0.0.1' || host == 'localhost' || host == '::1') {
      return false;
    }
    try {
      final bound = await _wifiChannel.invokeMethod<bool>('bindToWifi', {
            'targetHost': host,
          }) ??
          false;
      if (bound) {
        _boundProcessToWifi = true;
        return false;
      }

      // If targeting ESP32's default SoftAP IP and not yet on 192.168.4.x,
      // trigger Android 10+ WifiNetworkSpecifier to join "AgroPulse-AP".
      if (host == '192.168.4.1' || host.startsWith('192.168.4.')) {
        final specResult = await _wifiChannel.invokeMapMethod<String, dynamic>(
          'connectToSoftAp',
          {
            'ssid': 'AgroPulse-AP',
            'passphrase': r'12345678',
          },
        );
        if (specResult != null) {
          final joined = specResult['bound'] == true;
          _boundProcessToWifi = joined;
          if (!joined) {
            throw StateError(
              'Connect phone Wi-Fi to "AgroPulse-AP" (password: 12345678) and retry.',
            );
          }
          return specResult['viaSpecifier'] == true;
        }
      }
      _boundProcessToWifi = false;
      return false;
    } on MissingPluginException {
      _boundProcessToWifi = false;
      return false;
    } on PlatformException {
      _boundProcessToWifi = false;
      return false;
    }
  }

  Future<bool> openWifiSettings() async {
    try {
      return await _wifiChannel.invokeMethod<bool>('openWifiSettings') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<void> _unbindWifiIfNeeded() async {
    if (!_boundProcessToWifi) return;
    _boundProcessToWifi = false;
    try {
      await _wifiChannel.invokeMethod<bool>('unbindNetwork');
    } on MissingPluginException {
      // No-op on non-Android hosts.
    } on PlatformException {
      // Ignore cleanup errors.
    }
  }

  @override
  Future<void> connect(DeviceEndpoint endpoint) async {
    if (_disposed) return;
    await disconnect();
    if (_disposed) return;

    final epoch = ++_connectEpoch;
    _activeEndpoint = endpoint;
    _framingDecoder.reset();
    _setStatus(ConnectionStatus.connecting);

    final joinedViaSpecifier = await _bindWifiIfSupported(endpoint.address);
    if (_disposed || epoch != _connectEpoch) {
      await _unbindWifiIfNeeded();
      return;
    }

    if (joinedViaSpecifier) {
      // Allow SoftAP ARP/DHCP route to settle before opening TCP socket.
      await Future<void>.delayed(const Duration(milliseconds: 220));
      if (_disposed || epoch != _connectEpoch) {
        await _unbindWifiIfNeeded();
        return;
      }
    }

    try {
      Socket socket;
      try {
        socket = await Socket.connect(
          endpoint.address,
          endpoint.tcpPort,
          timeout: const Duration(seconds: 6),
        );
      } catch (_) {
        if (_disposed || epoch != _connectEpoch) rethrow;
        // One brief retry helps when ESP32 SoftAP just finished DHCP association.
        await Future<void>.delayed(const Duration(milliseconds: 400));
        if (_disposed || epoch != _connectEpoch) rethrow;
        socket = await Socket.connect(
          endpoint.address,
          endpoint.tcpPort,
          timeout: const Duration(seconds: 6),
        );
      }
      if (_disposed || epoch != _connectEpoch) {
        try {
          socket.destroy();
        } catch (_) {}
        await _unbindWifiIfNeeded();
        return;
      }

      socket.setOption(SocketOption.tcpNoDelay, true);
      _socket = socket;

      _socketSubscription = socket.listen(
        (bytes) {
          if (_disposed || epoch != _connectEpoch) return;
          final chunk = utf8.decode(bytes, allowMalformed: true);
          for (final line in _framingDecoder.addChunk(chunk)) {
            if (!_incomingLinesController.isClosed) {
              _incomingLinesController.add(line);
            }
          }
        },
        onError: (Object error) {
          if (_disposed || epoch != _connectEpoch) return;
          _emitError('Wi-Fi TCP stream error: $error');
          unawaited(disconnect());
        },
        onDone: () {
          if (_disposed || epoch != _connectEpoch) return;
          _emitError('Wi-Fi bridge closed connection.');
          unawaited(disconnect());
        },
        cancelOnError: true,
      );

      _setStatus(ConnectionStatus.connected);
      if (!_rssiController.isClosed) {
        _rssiController.add(-48);
      }
    } catch (e) {
      if (_disposed || epoch != _connectEpoch) return;
      await _unbindWifiIfNeeded();
      _activeEndpoint = null;
      _setStatus(ConnectionStatus.error);
      throw StateError(
        'Could not connect to ${endpoint.address}:${endpoint.tcpPort} ($e)',
      );
    }
  }

  @override
  Future<void> disconnect() async {
    _connectEpoch++;
    final sub = _socketSubscription;
    _socketSubscription = null;
    await sub?.cancel();

    final sock = _socket;
    _socket = null;
    if (sock != null) {
      try {
        await sock.close();
      } catch (_) {
        // Ignore close errors on dropped sockets.
      }
      try {
        sock.destroy();
      } catch (_) {
        // Ignore destroy errors if already closed.
      }
    }

    await _unbindWifiIfNeeded();
    _activeEndpoint = null;
    _framingDecoder.reset();
    _setStatus(ConnectionStatus.disconnected);
    if (!_disposed && !_rssiController.isClosed) {
      _rssiController.add(null);
    }
  }

  @override
  Future<void> sendLine(String line) async {
    final socket = _socket;
    if (socket == null || _currentStatus != ConnectionStatus.connected) {
      throw StateError('Wi-Fi TCP bridge is not connected.');
    }
    final framed = line.endsWith('\n') ? line : '$line\n';
    try {
      socket.add(utf8.encode(framed));
      await socket.flush().timeout(const Duration(seconds: 3));
    } catch (e) {
      _emitError('Wi-Fi TCP write failed ($e)');
      await disconnect();
      throw StateError('Wi-Fi TCP write failed: $e');
    }
  }

  @override
  Future<void> dispose() async {
    _disposed = true;
    await disconnect();
    await _incomingLinesController.close();
    await _statusController.close();
    await _rssiController.close();
    await _errorController.close();
  }
}
