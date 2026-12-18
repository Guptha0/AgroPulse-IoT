import 'package:flutter/foundation.dart';

import '../../l10n/app_localizations.dart';

/// Hysteresis thresholds and analog calibration values synchronized with Arduino Uno.
@immutable
class ThresholdConfig {
  const ThresholdConfig({
    this.soilStartPct = defaultSoilStartPct,
    this.soilStopPct = defaultSoilStopPct,
    this.soilDryRaw = defaultSoilDryRaw,
    this.soilWetRaw = defaultSoilWetRaw,
    this.tankLowRaw = defaultTankLowRaw,
    this.tankFullRaw = defaultTankFullRaw,
  });

  static const int defaultSoilStartPct = 40;
  static const int defaultSoilStopPct = 75;
  static const int defaultSoilDryRaw = 1023;
  static const int defaultSoilWetRaw = 300;
  static const int defaultTankLowRaw = 300;
  static const int defaultTankFullRaw = 600;

  final int soilStartPct;
  final int soilStopPct;
  final int soilDryRaw;
  final int soilWetRaw;
  final int tankLowRaw;
  final int tankFullRaw;

  /// Validates hysteresis and sensor calibration invariants before serial sync.
  String? validate() {
    if (soilStartPct < 5 || soilStartPct > 90) {
      return 'Soil Start % must be between 5% and 90%.';
    }
    if (soilStopPct < 10 || soilStopPct > 98) {
      return 'Soil Stop % must be between 10% and 98%.';
    }
    if (soilStopPct - soilStartPct < 5) {
      return 'Stop Irrigation % must exceed Start % by at least 5% for hysteresis.';
    }
    if (soilDryRaw < 100 || soilDryRaw > 1023) {
      return 'Dry Raw ADC must be between 100 and 1023.';
    }
    if (soilWetRaw < 0 || soilWetRaw > 900) {
      return 'Wet Raw ADC must be between 0 and 900.';
    }
    if ((soilDryRaw - soilWetRaw).abs() < 50) {
      return 'Dry Raw and Wet Raw must differ by at least 50 ADC counts.';
    }
    if (tankLowRaw <= 100 || tankLowRaw > 850) {
      return 'Tank Low Limit must stay above the 100 ADC dry-run cutoff (101–850).';
    }
    if (tankFullRaw <= tankLowRaw + 40 || tankFullRaw > 1023) {
      return 'Tank Full Limit must exceed Tank Low Limit by at least 40 ADC counts.';
    }
    return null;
  }

  /// Returns a localized validation message for display in any supported language.
  String? validateLocalized(AppLocalizations l10n) {
    if (soilStartPct < 5 || soilStartPct > 90) {
      return l10n.errSoilStartRange;
    }
    if (soilStopPct < 10 || soilStopPct > 98) {
      return l10n.errSoilStopRange;
    }
    if (soilStopPct - soilStartPct < 5) {
      return l10n.errSoilHysteresis;
    }
    if (soilDryRaw < 100 || soilDryRaw > 1023) {
      return l10n.errDryRawRange;
    }
    if (soilWetRaw < 0 || soilWetRaw > 900) {
      return l10n.errWetRawRange;
    }
    if ((soilDryRaw - soilWetRaw).abs() < 50) {
      return l10n.errCalSpan;
    }
    if (tankLowRaw <= 100 || tankLowRaw > 850) {
      return l10n.errTankLowRange;
    }
    if (tankFullRaw <= tankLowRaw + 40 || tankFullRaw > 1023) {
      return l10n.errTankFullGap;
    }
    return null;
  }

  /// Computes calibrated soil moisture percentage from a raw A0 ADC reading.
  int mapSoilRawToPct(int rawAdc) {
    if (soilDryRaw == soilWetRaw) return 0;
    final pct = ((soilDryRaw - rawAdc) * 100) / (soilDryRaw - soilWetRaw);
    return pct.round().clamp(0, 100);
  }

  ThresholdConfig copyWith({
    int? soilStartPct,
    int? soilStopPct,
    int? soilDryRaw,
    int? soilWetRaw,
    int? tankLowRaw,
    int? tankFullRaw,
  }) {
    return ThresholdConfig(
      soilStartPct: soilStartPct ?? this.soilStartPct,
      soilStopPct: soilStopPct ?? this.soilStopPct,
      soilDryRaw: soilDryRaw ?? this.soilDryRaw,
      soilWetRaw: soilWetRaw ?? this.soilWetRaw,
      tankLowRaw: tankLowRaw ?? this.tankLowRaw,
      tankFullRaw: tankFullRaw ?? this.tankFullRaw,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ThresholdConfig &&
        other.soilStartPct == soilStartPct &&
        other.soilStopPct == soilStopPct &&
        other.soilDryRaw == soilDryRaw &&
        other.soilWetRaw == soilWetRaw &&
        other.tankLowRaw == tankLowRaw &&
        other.tankFullRaw == tankFullRaw;
  }

  @override
  int get hashCode => Object.hash(
        soilStartPct,
        soilStopPct,
        soilDryRaw,
        soilWetRaw,
        tankLowRaw,
        tankFullRaw,
      );
}
