import 'dart:convert';

import '../models/telemetry_snapshot.dart';
import '../models/threshold_config.dart';

/// Buffers arbitrary serial/TCP/BT byte chunks into clean `\n`-terminated frames.
class LineFramingDecoder {
  LineFramingDecoder({this.maxLineLength = 1024});

  final int maxLineLength;
  final StringBuffer _buffer = StringBuffer();
  final List<int> _byteBuffer = [];
  bool _discardingOverflow = false;

  /// Buffers raw incoming TCP/Bluetooth bytes until `\n` (`0x0A`) arrives,
  /// strips `\r` (`0x0D`), trims whitespace, and ignores empty lines.
  List<String> addBytes(List<int> bytes) {
    if (bytes.isEmpty) return const [];
    final lines = <String>[];

    for (var i = 0; i < bytes.length; i++) {
      final byte = bytes[i];
      if (byte == 0x0A) {
        if (_discardingOverflow) {
          _discardingOverflow = false;
          _byteBuffer.clear();
          continue;
        }
        final decoded =
            utf8.decode(_byteBuffer, allowMalformed: true).replaceAll('\r', '').trim();
        _byteBuffer.clear();
        if (decoded.isNotEmpty) {
          lines.add(decoded);
        }
      } else if (byte == 0x0D) {
        // Ignore CR; wait for `\n` before emitting complete line.
        continue;
      } else if (!_discardingOverflow) {
        if (_byteBuffer.length < maxLineLength) {
          _byteBuffer.add(byte);
        } else {
          _byteBuffer.clear();
          _discardingOverflow = true;
        }
      }
    }
    return lines;
  }

  /// Feeds an incoming UTF-8 string chunk and yields any complete trimmed lines.
  List<String> addChunk(String chunk) {
    if (chunk.isEmpty) return const [];
    final normalized = chunk.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    final lines = <String>[];

    for (var i = 0; i < normalized.length; i++) {
      final char = normalized[i];
      if (char == '\n') {
        if (_discardingOverflow) {
          _discardingOverflow = false;
          _buffer.clear();
          continue;
        }
        final line = _buffer.toString().trim();
        _buffer.clear();
        if (line.isNotEmpty) {
          lines.add(line);
        }
      } else if (!_discardingOverflow) {
        if (_buffer.length < maxLineLength) {
          _buffer.write(char);
        } else {
          // Guard against malformed noise streams lacking newline terminators.
          _buffer.clear();
          _discardingOverflow = true;
        }
      }
    }
    return lines;
  }

  void reset() {
    _buffer.clear();
    _byteBuffer.clear();
    _discardingOverflow = false;
  }
}

/// Parses both legacy `DATA,soilPct:...,mode:...` frames and ESP-32S JSON telemetry lines.
class TelemetryParser {
  const TelemetryParser._();

  static const String telemetryPrefix = 'DATA,';

  static const Set<String> _knownTelemetryKeys = {
    'soil1',
    'soil',
    'soilPct',
    'soil2',
    'tank',
    'tankPct',
    'tankRaw',
    'temp',
    'temperature',
    'tempC',
    'hum',
    'humidity',
    'humPct',
    'pump1',
    'pump2',
  };

  /// Returns true when [line] is a valid JSON object without telemetry keys
  /// (e.g. `{"status":"waiting_for_uno"}`) that should not trigger error recovery.
  static bool isStatusJson(String line) {
    final trimmed = line.replaceAll('\r', '').trim();
    if (!trimmed.startsWith('{') || !trimmed.endsWith('}')) return false;
    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is! Map) return false;
      final map = Map<String, dynamic>.from(decoded);
      if (map.keys.any(_knownTelemetryKeys.contains)) return false;
      return map.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  /// Returns true when [line] appears to be a malformed JSON object or DATA frame.
  static bool looksLikeTelemetryAttempt(String line) {
    final trimmed = line.replaceAll('\r', '').trim();
    return trimmed.startsWith(telemetryPrefix) ||
        trimmed.startsWith('{') ||
        trimmed.endsWith('}');
  }

  /// Returns a validated [TelemetrySnapshot] or `null` if [line] is ignored/invalid.
  static TelemetrySnapshot? parse(String line, {DateTime? timestamp}) {
    final trimmed = line.replaceAll('\r', '').trim();
    if (trimmed.isEmpty) return null;

    if (trimmed.startsWith(telemetryPrefix)) {
      return _parseLegacyDataFrame(trimmed, timestamp: timestamp);
    }

    if (trimmed.startsWith('{') && trimmed.endsWith('}')) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is! Map) return null;
        return fromJsonMap(
          Map<String, dynamic>.from(decoded),
          rawPayload: trimmed,
          timestamp: timestamp,
        );
      } catch (_) {
        // Safely ignore malformed JSON frames without disrupting live streams.
        return null;
      }
    }

    return null;
  }

  /// Shared JSON map decoder fed by Wi-Fi TCP, Bluetooth Classic/BLE, and Cloud MQTT.
  static TelemetrySnapshot? fromJsonMap(
    Map<String, dynamic> map, {
    String? rawPayload,
    DateTime? timestamp,
  }) {
    if (!map.keys.any(_knownTelemetryKeys.contains)) {
      return null;
    }

    final soil1Num = _parseJsonDouble(map['soil1'] ?? map['soil'] ?? map['soilPct']);
    final soil2Num = _parseJsonDouble(map['soil2']);
    final tankNum = _parseJsonDouble(map['tank'] ?? map['tankPct']);
    final tankRawJson = _parseJsonInt(map['tankRaw']);
    final soilRawJson = _parseJsonInt(map['soilRaw']);
    final tempVal = _parseJsonDouble(map['temp'] ?? map['temperature'] ?? map['tempC']);
    final humRawVal = _parseJsonDouble(map['hum'] ?? map['humidity'] ?? map['humPct']);
    final pump1Bool = _parseJsonBool(map['pump1']);
    final pump2Bool = _parseJsonBool(map['pump2']);
    final explicitMode = ControlMode.fromWire(map['mode']?.toString() ?? '');

    final hasAnyValidValue = soil1Num != null ||
        soil2Num != null ||
        tankNum != null ||
        tankRawJson != null ||
        tempVal != null ||
        humRawVal != null ||
        pump1Bool != null ||
        pump2Bool != null;
    if (!hasAnyValidValue) {
      return null;
    }

    final bool hasSoil1 = soil1Num != null;
    final double? soil1Exact =
        soil1Num?.clamp(0.0, 100.0).toDouble();
    final int soil1PctInt =
        soil1Exact != null ? soil1Exact.round().clamp(0, 100) : 0;

    final double? soil2Exact =
        soil2Num?.clamp(0.0, 100.0).toDouble();
    final int? soil2PctInt = soil2Exact?.round().clamp(0, 100);

    final double? tankExact = tankNum?.clamp(0.0, 100.0).toDouble();
    final int? tankPctInt = tankExact?.round().clamp(0, 100);
    final bool hasTank = tankPctInt != null || tankRawJson != null;
    final int derivedTankRaw = tankRawJson != null
        ? tankRawJson.clamp(0, 1023)
        : (tankPctInt != null
            ? (tankPctInt * 1023 / 100).round().clamp(0, 1023)
            : 0);

    final int derivedSoilRaw = soilRawJson != null
        ? soilRawJson.clamp(0, 1023)
        : (hasSoil1
            ? (ThresholdConfig.defaultSoilDryRaw -
                    ((soil1PctInt / 100.0) *
                        (ThresholdConfig.defaultSoilDryRaw -
                            ThresholdConfig.defaultSoilWetRaw)))
                .round()
                .clamp(0, 1023)
            : 0);

    final SoilStatus? parsedSoilStat = map['soilStat'] != null
        ? SoilStatus.fromWire(map['soilStat'].toString())
        : null;
    final SoilStatus effectiveSoilStat = parsedSoilStat ??
        (soil1PctInt < ThresholdConfig.defaultSoilStartPct
            ? SoilStatus.dry
            : (soil1PctInt > ThresholdConfig.defaultSoilStopPct
                ? SoilStatus.wet
                : SoilStatus.optimal));

    final TankLevelStatus? parsedTankStat = map['tankStat'] != null
        ? TankLevelStatus.fromWire(map['tankStat'].toString())
        : null;
    final TankLevelStatus effectiveTankStat = parsedTankStat ??
        (tankPctInt != null
            ? _tankStatusFromPct(tankPctInt)
            : _tankStatusFromRaw(derivedTankRaw));

    return TelemetrySnapshot(
      soilPct: soil1PctInt,
      soilRaw: derivedSoilRaw,
      soilStatus: effectiveSoilStat,
      tankRaw: derivedTankRaw,
      tankStatus: effectiveTankStat,
      pump1On: pump1Bool ?? false,
      pump2On: pump2Bool ?? false,
      mode: explicitMode ?? ControlMode.auto,
      receivedAt: timestamp ?? DateTime.now(),
      soil1Present: hasSoil1,
      soil1Exact: soil1Exact,
      soil2Pct: soil2PctInt,
      soil2Exact: soil2Exact,
      tankPctValue: tankPctInt,
      tankExact: tankExact,
      tankPresent: hasTank,
      soilRawPresent: soilRawJson != null,
      tankRawPresent: tankRawJson != null,
      temperatureC: tempVal,
      humidityPct: humRawVal?.clamp(0.0, 100.0).toDouble(),
      pump1Present: pump1Bool != null,
      pump2Present: pump2Bool != null,
      hasExplicitMode: explicitMode != null,
      rawPayload: rawPayload,
    );
  }

  static TelemetrySnapshot? _parseLegacyDataFrame(
    String trimmed, {
    DateTime? timestamp,
  }) {
    final body = trimmed.substring(telemetryPrefix.length);
    if (body.isEmpty) return null;

    final fields = <String, String>{};
    for (final token in body.split(',')) {
      final sepIdx = token.indexOf(':');
      if (sepIdx <= 0 || sepIdx == token.length - 1) continue;
      final key = token.substring(0, sepIdx).trim();
      final value = token.substring(sepIdx + 1).trim();
      fields[key] = value;
    }

    final soilPct = _parseBoundedInt(fields['soilPct'], 0, 100);
    final soilRaw = _parseBoundedInt(fields['soilRaw'], 0, 1023);
    final soilStat = _parseSoilStatus(fields['soilStat']);
    final tankRaw = _parseBoundedInt(fields['tankRaw'], 0, 1023);
    final tankStat = _parseTankStatus(fields['tankStat']);
    final pump1 = _parseBoolFlag(fields['pump1']);
    final pump2 = _parseBoolFlag(fields['pump2']);
    final mode = _parseMode(fields['mode']);

    if (soilPct == null ||
        soilRaw == null ||
        soilStat == null ||
        tankRaw == null ||
        tankStat == null ||
        pump1 == null ||
        pump2 == null ||
        mode == null) {
      return null;
    }

    return TelemetrySnapshot(
      soilPct: soilPct,
      soilRaw: soilRaw,
      soilStatus: soilStat,
      tankRaw: tankRaw,
      tankStatus: tankStat,
      pump1On: pump1,
      pump2On: pump2,
      mode: mode,
      receivedAt: timestamp ?? DateTime.now(),
      rawPayload: trimmed,
    );
  }

  static TankLevelStatus _tankStatusFromPct(int pct) {
    if (pct <= TelemetrySnapshot.dryRunPctCutoff) return TankLevelStatus.empty;
    if (pct < 40) return TankLevelStatus.low;
    if (pct < 80) return TankLevelStatus.medium;
    return TankLevelStatus.full;
  }

  static TankLevelStatus _tankStatusFromRaw(int raw) {
    if (raw <= TelemetrySnapshot.dryRunRawCutoff) return TankLevelStatus.empty;
    if (raw < ThresholdConfig.defaultTankLowRaw) return TankLevelStatus.low;
    if (raw < ThresholdConfig.defaultTankFullRaw) return TankLevelStatus.medium;
    return TankLevelStatus.full;
  }

  static double? _parseJsonDouble(dynamic raw) {
    if (raw == null || raw is bool) return null;
    if (raw is num) return raw.isFinite ? raw.toDouble() : null;
    if (raw is String) {
      final parsed = double.tryParse(raw.trim());
      return (parsed != null && parsed.isFinite) ? parsed : null;
    }
    return null;
  }

  static int? _parseJsonInt(dynamic raw) => _parseJsonDouble(raw)?.round();

  static bool? _parseJsonBool(dynamic raw) {
    if (raw == null) return null;
    if (raw is bool) return raw;
    if (raw is num) return raw != 0;
    if (raw is String) {
      switch (raw.trim().toUpperCase()) {
        case '1':
        case 'TRUE':
        case 'ON':
          return true;
        case '0':
        case 'FALSE':
        case 'OFF':
          return false;
      }
    }
    return null;
  }

  static int? _parseBoundedInt(String? raw, int min, int max) {
    if (raw == null) return null;
    final parsed = int.tryParse(raw);
    if (parsed == null) return null;
    return parsed.clamp(min, max);
  }

  static SoilStatus? _parseSoilStatus(String? raw) =>
      raw == null ? null : SoilStatus.fromWire(raw);

  static TankLevelStatus? _parseTankStatus(String? raw) =>
      raw == null ? null : TankLevelStatus.fromWire(raw);

  static ControlMode? _parseMode(String? raw) =>
      raw == null ? null : ControlMode.fromWire(raw);

  static bool? _parseBoolFlag(String? raw) {
    if (raw == null) return null;
    if (raw == '1' || raw.toLowerCase() == 'true') return true;
    if (raw == '0' || raw.toLowerCase() == 'false') return false;
    return null;
  }
}

/// Encodes newline-terminated commands sent from the mobile app to Arduino Uno.
class CommandEncoder {
  const CommandEncoder._();

  static String setMode(ControlMode mode) => 'MODE:${mode.wireValue}\n';

  static String setPump1(bool on) => 'PUMP1:${on ? 1 : 0}\n';

  static String setPump2(bool on) => 'PUMP2:${on ? 1 : 0}\n';

  static String encodeConfig(ThresholdConfig config) =>
      'CFG:SOIL_START=${config.soilStartPct},'
      'SOIL_STOP=${config.soilStopPct},'
      'TANK_LOW=${config.tankLowRaw},'
      'TANK_FULL=${config.tankFullRaw}\n';

  static String encodeCalibration(ThresholdConfig config) =>
      'CAL:DRY_RAW=${config.soilDryRaw},WET_RAW=${config.soilWetRaw}\n';

  /// Encodes ESP32 Wi-Fi Station & Cloud MQTT provisioning command saved in NVS.
  static String encodeWifiProvisioning({
    required String ssid,
    String wifiPassword = '',
    required String brokerHost,
    required int brokerPort,
    String mqttUser = '',
    String mqttPassword = '',
    required String deviceId,
  }) {
    String clean(String raw) =>
        raw.replaceAll(',', '').replaceAll('\r', '').replaceAll('\n', '').trim();
    return 'WIFI:SSID=${clean(ssid)},'
        'PASS=${clean(wifiPassword)},'
        'BROKER=${clean(brokerHost)},'
        'PORT=$brokerPort,'
        'USER=${clean(mqttUser)},'
        'PWD=${clean(mqttPassword)},'
        'ID=${clean(deviceId)}\n';
  }
}
