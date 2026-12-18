import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';

/// Tracks active internet transport state (Wi-Fi / Mobile / Ethernet vs None)
/// via `connectivity_plus` with graceful headless fallback for unit tests.
class ConnectivityService {
  ConnectivityService({
    Connectivity? connectivity,
    bool initialOnline = false,
  })  : _connectivity = connectivity ?? Connectivity(),
        _isOnline = initialOnline;

  final Connectivity _connectivity;
  final StreamController<bool> _onlineController =
      StreamController<bool>.broadcast();
  StreamSubscription<List<ConnectivityResult>>? _sub;
  bool _isOnline;

  bool get isOnline => _isOnline;
  Stream<bool> get onlineStream => _onlineController.stream;

  Future<bool> initialize() async {
    try {
      final results = await _connectivity.checkConnectivity();
      _updateFromResults(results);
      _sub ??= _connectivity.onConnectivityChanged.listen(
        _updateFromResults,
        onError: (_) {},
      );
      return _isOnline;
    } on MissingPluginException {
      return _isOnline;
    } catch (_) {
      return _isOnline;
    }
  }

  void _updateFromResults(List<ConnectivityResult> results) {
    final nextOnline = results.any(
      (r) =>
          r == ConnectivityResult.wifi ||
          r == ConnectivityResult.mobile ||
          r == ConnectivityResult.ethernet ||
          r == ConnectivityResult.vpn,
    );
    if (nextOnline != _isOnline) {
      _isOnline = nextOnline;
      if (!_onlineController.isClosed) {
        _onlineController.add(_isOnline);
      }
    }
  }

  void setOnlineForTest(bool online) {
    if (online != _isOnline) {
      _isOnline = online;
      if (!_onlineController.isClosed) {
        _onlineController.add(online);
      }
    }
  }

  Future<void> dispose() async {
    await _sub?.cancel();
    await _onlineController.close();
  }
}
