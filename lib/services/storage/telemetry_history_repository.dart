import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/models/telemetry_snapshot.dart';
import '../../core/models/weather_models.dart';

/// Persists timestamped telemetry samples into a compact JSON ring buffer
/// supporting 24-hour and 7-day trend inspection even offline.
class TelemetryHistoryRepository {
  TelemetryHistoryRepository({
    Future<SharedPreferences>? prefsFuture,
    this.maxSamples = 672, // 7 days @ 15-min intervals
    this.minSampleInterval = const Duration(minutes: 5),
  }) : _prefsFuture = prefsFuture ?? SharedPreferences.getInstance();

  final Future<SharedPreferences> _prefsFuture;
  final int maxSamples;
  final Duration minSampleInterval;

  static const _kHistoryKey = 'telemetry_history_ring_v1';

  final List<TelemetryHistoryPoint> _points = [];
  bool _loaded = false;
  Future<void> _writeChain = Future<void>.value();

  Future<T> _synchronized<T>(Future<T> Function() action) {
    final completer = Completer<T>();
    _writeChain = _writeChain.then((_) async {
      try {
        completer.complete(await action());
      } catch (e, st) {
        completer.completeError(e, st);
      }
    });
    return completer.future;
  }

  List<TelemetryHistoryPoint> get allPoints => List.unmodifiable(_points);

  Future<List<TelemetryHistoryPoint>> loadHistory() {
    if (_loaded) return Future.value(allPoints);
    return _synchronized(() async {
      if (_loaded) return allPoints;
      final prefs = await _prefsFuture;
      final raw = prefs.getString(_kHistoryKey);
      if (raw != null && raw.isNotEmpty) {
        try {
          final decoded = jsonDecode(raw) as List<dynamic>;
          _points
            ..clear()
            ..addAll(
              decoded
                  .whereType<Map<String, dynamic>>()
                  .map(TelemetryHistoryPoint.fromJson),
            );
        } catch (_) {
          _points.clear();
        }
      }
      _loaded = true;
      return allPoints;
    });
  }

  /// Appends a sample if pump states changed or [minSampleInterval] elapsed.
  Future<bool> recordSnapshot(
    TelemetrySnapshot snapshot, {
    TelemetrySnapshot? previous,
    bool force = false,
  }) {
    return _synchronized(() async {
      if (!_loaded) {
        final prefs = await _prefsFuture;
        final raw = prefs.getString(_kHistoryKey);
        if (raw != null && raw.isNotEmpty) {
          try {
            final decoded = jsonDecode(raw) as List<dynamic>;
            _points
              ..clear()
              ..addAll(
                decoded
                    .whereType<Map<String, dynamic>>()
                    .map(TelemetryHistoryPoint.fromJson),
              );
          } catch (_) {
            _points.clear();
          }
        }
        _loaded = true;
      }
      final stateChanged = previous == null ||
          previous.pump1On != snapshot.pump1On ||
          previous.pump2On != snapshot.pump2On ||
          previous.isDryRunLocked != snapshot.isDryRunLocked;
      final due = _points.isEmpty ||
          snapshot.receivedAt.difference(_points.last.timestamp) >=
              minSampleInterval;

      if (!force && !stateChanged && !due) {
        return false;
      }

      _points.add(
        TelemetryHistoryPoint(
          timestamp: snapshot.receivedAt,
          soilPct: snapshot.soilPct,
          soilRaw: snapshot.soilRaw,
          tankRaw: snapshot.tankRaw,
          pump1On: snapshot.pump1On,
          pump2On: snapshot.pump2On,
        ),
      );
      if (_points.length > maxSamples) {
        _points.removeRange(0, _points.length - maxSamples);
      }

      final prefs = await _prefsFuture;
      await prefs.setString(
        _kHistoryKey,
        jsonEncode(_points.map((e) => e.toJson()).toList()),
      );
      return true;
    });
  }

  List<TelemetryHistoryPoint> pointsWithin(Duration window, {DateTime? now}) {
    final cutoff = (now ?? DateTime.now()).subtract(window);
    return _points
        .where((p) => !p.timestamp.isBefore(cutoff))
        .toList(growable: false);
  }

  Future<void> clearHistory() {
    return _synchronized(() async {
      _points.clear();
      _loaded = true;
      final prefs = await _prefsFuture;
      await prefs.remove(_kHistoryKey);
    });
  }
}
