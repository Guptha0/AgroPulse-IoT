import '../models/telemetry_snapshot.dart';
import '../models/threshold_config.dart';

/// Buffers arbitrary serial/TCP byte chunks into clean `\n`-terminated frames.
class LineFramingDecoder {
  LineFramingDecoder({this.maxLineLength = 1024});

  final int maxLineLength;
  final StringBuffer _buffer = StringBuffer();
  bool _discardingOverflow = false;

  /// Feeds an incoming UTF-8 chunk and yields any complete trimmed lines.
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
    _discardingOverflow = false;
  }
}

/// Parses `DATA,soilPct:...,mode:...` frames transmitted by the Arduino controller.
class TelemetryParser {
  const TelemetryParser._();

  static const String telemetryPrefix = 'DATA,';

  /// Returns a validated [TelemetrySnapshot] or `null` if [line] is not a valid telemetry frame.
  static TelemetrySnapshot? parse(String line, {DateTime? timestamp}) {
    final trimmed = line.trim();
    if (!trimmed.startsWith(telemetryPrefix)) {
      return null;
    }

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
    );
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
