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

/// Immutable telemetry frame received from Arduino Uno (`DATA,...`) or ESP-32S (`{...}` JSON).
@immutable
class TelemetrySnapshot {
  const TelemetrySnapshot({
    required int soilPct,
    required this.soilRaw,
    required SoilStatus soilStatus,
    required this.tankRaw,
    required TankLevelStatus tankStatus,
    required bool pump1On,
    required bool pump2On,
    required this.mode,
    required this.receivedAt,
    bool? soil1Present,
    this.soil1Exact,
    this.soil2Pct,
    this.soil2Exact,
    this.tankPctValue,
    this.tankExact,
    bool? tankPresent,
    bool? soilRawPresent,
    bool? tankRawPresent,
    this.temperatureC,
    this.humidityPct,
    bool? pump1Present,
    bool? pump2Present,
    this.hasExplicitMode = true,
    this.rawPayload,
  })  : _soilPct = soilPct,
        _soilStatus = soilStatus,
        _tankStatus = tankStatus,
        _pump1On = pump1On,
        _pump2On = pump2On,
        hasSoil1 = soil1Present ?? true,
        hasTank = tankPresent ?? true,
        hasSoilRaw = soilRawPresent ?? true,
        hasTankRaw = tankRawPresent ?? true,
        hasPump1 = pump1Present ?? true,
        hasPump2 = pump2Present ?? true;

  /// Hardware dry-run cutoff threshold (`<= 100` raw ADC or `<= 10%` locks out Pump 1).
  static const int dryRunRawCutoff = 100;
  static const int dryRunPctCutoff = 10;

  final int _soilPct;
  final int soilRaw;
  final SoilStatus _soilStatus;
  final int tankRaw;
  final TankLevelStatus _tankStatus;
  final bool _pump1On;
  final bool _pump2On;
  final ControlMode mode;
  final DateTime receivedAt;

  final bool hasSoil1;
  final double? soil1Exact;
  final int? soil2Pct;
  final double? soil2Exact;
  final int? tankPctValue;
  final double? tankExact;
  final bool hasTank;
  final bool hasSoilRaw;
  final bool hasTankRaw;
  final double? temperatureC;
  final double? humidityPct;
  final bool hasPump1;
  final bool hasPump2;
  final bool hasExplicitMode;
  final String? rawPayload;

  int get soilPct => _soilPct;
  int? get soil1Pct => hasSoil1 ? _soilPct : null;
  double? get soil1Value => soil1Exact ?? (hasSoil1 ? _soilPct.toDouble() : null);
  double? get soil2Value => soil2Exact ?? soil2Pct?.toDouble();
  SoilStatus get soilStatus => _soilStatus;
  SoilStatus? get soilStatusOrNull => hasSoil1 ? _soilStatus : null;
  TankLevelStatus get tankStatus => _tankStatus;
  TankLevelStatus? get tankStatusOrNull => hasTank ? _tankStatus : null;
  bool get pump1On => _pump1On;
  bool get pump2On => _pump2On;
  bool? get pump1OrNull => hasPump1 ? _pump1On : null;
  bool? get pump2OrNull => hasPump2 ? _pump2On : null;

  /// Percentage water tank level (`0..100`), or `null` if omitted in a partial payload.
  int? get tankPct {
    if (!hasTank) return null;
    if (tankPctValue != null) return tankPctValue;
    return (tankFillRatio * 100).round().clamp(0, 100);
  }

  /// True when tank level is critically empty and irrigation pump must lock out.
  bool get isDryRunLocked {
    if (!hasTank) return false;
    if (_tankStatus == TankLevelStatus.empty) return true;
    if (tankPctValue != null) return tankPctValue! <= dryRunPctCutoff;
    return tankRaw <= dryRunRawCutoff;
  }

  /// Normalized tank fill fraction (`0.0 .. 1.0`).
  double get tankFillRatio {
    if (!hasTank) return 0.0;
    if (tankPctValue != null) return (tankPctValue! / 100.0).clamp(0.0, 1.0);
    return (tankRaw / 750.0).clamp(0.0, 1.0);
  }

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
    bool? soil1Present,
    double? soil1Exact,
    int? soil2Pct,
    double? soil2Exact,
    int? tankPctValue,
    double? tankExact,
    bool? tankPresent,
    bool? soilRawPresent,
    bool? tankRawPresent,
    double? temperatureC,
    double? humidityPct,
    bool? pump1Present,
    bool? pump2Present,
    bool? hasExplicitMode,
    String? rawPayload,
  }) {
    return TelemetrySnapshot(
      soilPct: soilPct ?? _soilPct,
      soilRaw: soilRaw ?? this.soilRaw,
      soilStatus: soilStatus ?? _soilStatus,
      tankRaw: tankRaw ?? this.tankRaw,
      tankStatus: tankStatus ?? _tankStatus,
      pump1On: pump1On ?? _pump1On,
      pump2On: pump2On ?? _pump2On,
      mode: mode ?? this.mode,
      receivedAt: receivedAt ?? this.receivedAt,
      soil1Present: soil1Present ?? hasSoil1,
      soil1Exact: soil1Exact ?? this.soil1Exact,
      soil2Pct: soil2Pct ?? this.soil2Pct,
      soil2Exact: soil2Exact ?? this.soil2Exact,
      tankPctValue: tankPctValue ?? this.tankPctValue,
      tankExact: tankExact ?? this.tankExact,
      tankPresent: tankPresent ?? hasTank,
      soilRawPresent: soilRawPresent ?? hasSoilRaw,
      tankRawPresent: tankRawPresent ?? hasTankRaw,
      temperatureC: temperatureC ?? this.temperatureC,
      humidityPct: humidityPct ?? this.humidityPct,
      pump1Present: pump1Present ?? hasPump1,
      pump2Present: pump2Present ?? hasPump2,
      hasExplicitMode: hasExplicitMode ?? this.hasExplicitMode,
      rawPayload: rawPayload ?? this.rawPayload,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TelemetrySnapshot &&
        other._soilPct == _soilPct &&
        other.soilRaw == soilRaw &&
        other._soilStatus == _soilStatus &&
        other.tankRaw == tankRaw &&
        other._tankStatus == _tankStatus &&
        other._pump1On == _pump1On &&
        other._pump2On == _pump2On &&
        other.mode == mode &&
        other.hasSoil1 == hasSoil1 &&
        other.soil2Pct == soil2Pct &&
        other.tankPctValue == tankPctValue &&
        other.hasTank == hasTank &&
        other.temperatureC == temperatureC &&
        other.humidityPct == humidityPct &&
        other.hasPump1 == hasPump1 &&
        other.hasPump2 == hasPump2;
  }

  @override
  int get hashCode => Object.hash(
        _soilPct,
        soilRaw,
        _soilStatus,
        tankRaw,
        _tankStatus,
        _pump1On,
        _pump2On,
        mode,
        hasSoil1,
        soil2Pct,
        tankPctValue,
        hasTank,
        temperatureC,
        humidityPct,
        hasPump1,
        hasPump2,
      );
}
