import 'package:flutter/foundation.dart';

/// Soil moisture condition categories transmitted by the Arduino controller.
enum SoilStatus {
  dry('DRY'),
  optimal('OPTIMAL'),
  wet('WET');

  const SoilStatus(this.wireValue);

  final String wireValue;

  static SoilStatus? fromWire(String raw) {
    final normalized = raw.trim().toUpperCase();
    for (final value in SoilStatus.values) {
      if (value.wireValue == normalized) return value;
    }
    return null;
  }
}

/// Water tank level states transmitted by the Arduino controller.
enum TankLevelStatus {
  empty('EMPTY'),
  low('LOW'),
  medium('MEDIUM'),
  full('FULL');

  const TankLevelStatus(this.wireValue);

  final String wireValue;

  static TankLevelStatus? fromWire(String raw) {
    final normalized = raw.trim().toUpperCase();
    for (final value in TankLevelStatus.values) {
      if (value.wireValue == normalized) return value;
    }
    return null;
  }
}

/// Operating mode for the Arduino pump state machine.
enum ControlMode {
  auto('AUTO'),
  manual('MANUAL');

  const ControlMode(this.wireValue);

  final String wireValue;

  static ControlMode? fromWire(String raw) {
    final normalized = raw.trim().toUpperCase();
    for (final value in ControlMode.values) {
      if (value.wireValue == normalized) return value;
    }
    return null;
  }
}

/// Immutable telemetry frame received every ~1s from the Arduino controller.
@immutable
class TelemetrySnapshot {
  const TelemetrySnapshot({
    required this.soilPct,
    required this.soilRaw,
    required this.soilStatus,
    required this.tankRaw,
    required this.tankStatus,
    required this.pump1On,
    required this.pump2On,
    required this.mode,
    required this.receivedAt,
  });

  /// Hardware dry-run cutoff threshold (`<= 100` raw ADC locks out Pump 1).
  static const int dryRunRawCutoff = 100;

  final int soilPct;
  final int soilRaw;
  final SoilStatus soilStatus;
  final int tankRaw;
  final TankLevelStatus tankStatus;
  final bool pump1On;
  final bool pump2On;
  final ControlMode mode;
  final DateTime receivedAt;

  /// True when tank level is critically empty and irrigation pump must lock out.
  bool get isDryRunLocked =>
      tankStatus == TankLevelStatus.empty || tankRaw <= dryRunRawCutoff;

  /// Normalized tank fill fraction (0.0 .. 1.0) scaled over 0..800 practical ADC span.
  double get tankFillRatio => (tankRaw / 750.0).clamp(0.0, 1.0);

  TelemetrySnapshot copyWith({
    int? soilPct,
    int? soilRaw,
    SoilStatus? soilStatus,
    int? tankRaw,
    TankLevelStatus? tankStatus,
    bool? pump1On,
    bool? pump2On,
    ControlMode? mode,
    DateTime? receivedAt,
  }) {
    return TelemetrySnapshot(
      soilPct: soilPct ?? this.soilPct,
      soilRaw: soilRaw ?? this.soilRaw,
      soilStatus: soilStatus ?? this.soilStatus,
      tankRaw: tankRaw ?? this.tankRaw,
      tankStatus: tankStatus ?? this.tankStatus,
      pump1On: pump1On ?? this.pump1On,
      pump2On: pump2On ?? this.pump2On,
      mode: mode ?? this.mode,
      receivedAt: receivedAt ?? this.receivedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TelemetrySnapshot &&
        other.soilPct == soilPct &&
        other.soilRaw == soilRaw &&
        other.soilStatus == soilStatus &&
        other.tankRaw == tankRaw &&
        other.tankStatus == tankStatus &&
        other.pump1On == pump1On &&
        other.pump2On == pump2On &&
        other.mode == mode;
  }

  @override
  int get hashCode => Object.hash(
        soilPct,
        soilRaw,
        soilStatus,
        tankRaw,
        tankStatus,
        pump1On,
        pump2On,
        mode,
      );
}
