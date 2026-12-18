import 'package:flutter/foundation.dart';

/// Saved farm latitude/longitude for Open-Meteo hyperlocal ET0 & rain forecasts.
@immutable
class FarmLocation {
  const FarmLocation({
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  final String name;
  final double latitude;
  final double longitude;

  static const FarmLocation defaultLocation = FarmLocation(
    name: 'Bengaluru',
    latitude: 12.9716,
    longitude: 77.5946,
  );

  static const List<FarmLocation> presets = [
    defaultLocation,
    FarmLocation(name: 'Mysuru', latitude: 12.2958, longitude: 76.6394),
    FarmLocation(name: 'Hyderabad', latitude: 17.3850, longitude: 78.4867),
    FarmLocation(name: 'Pune', latitude: 18.5204, longitude: 73.8567),
    FarmLocation(name: 'New Delhi', latitude: 28.6139, longitude: 77.2090),
  ];

  Map<String, dynamic> toJson() => {
        'name': name,
        'latitude': latitude,
        'longitude': longitude,
      };

  factory FarmLocation.fromJson(Map<String, dynamic> json) {
    return FarmLocation(
      name: (json['name'] as String?)?.trim().isNotEmpty == true
          ? (json['name'] as String).trim()
          : defaultLocation.name,
      latitude: (json['latitude'] as num?)?.toDouble() ?? defaultLocation.latitude,
      longitude:
          (json['longitude'] as num?)?.toDouble() ?? defaultLocation.longitude,
    );
  }
}

/// Live or cached Open-Meteo forecast & FAO-56 Reference Evapotranspiration (ET0).
@immutable
class WeatherForecastSnapshot {
  const WeatherForecastSnapshot({
    required this.locationName,
    required this.currentTempC,
    required this.currentHumidityPct,
    required this.todayEt0Mm,
    required this.next12hMaxRainProbPct,
    required this.next12hRainMm,
    required this.next24hMaxRainProbPct,
    required this.next24hRainMm,
    required this.fetchedAt,
  });

  final String locationName;
  final double currentTempC;
  final int currentHumidityPct;
  final double todayEt0Mm;
  final int next12hMaxRainProbPct;
  final double next12hRainMm;
  final int next24hMaxRainProbPct;
  final double next24hRainMm;
  final DateTime fetchedAt;

  /// Recommends skipping manual irrigation when significant rain is imminent.
  bool get shouldSkipIrrigation =>
      next12hMaxRainProbPct > 60 || next12hRainMm > 5.0;

  Map<String, dynamic> toJson() => {
        'locationName': locationName,
        'currentTempC': currentTempC,
        'currentHumidityPct': currentHumidityPct,
        'todayEt0Mm': todayEt0Mm,
        'next12hMaxRainProbPct': next12hMaxRainProbPct,
        'next12hRainMm': next12hRainMm,
        'next24hMaxRainProbPct': next24hMaxRainProbPct,
        'next24hRainMm': next24hRainMm,
        'fetchedAt': fetchedAt.toIso8601String(),
      };

  factory WeatherForecastSnapshot.fromJson(Map<String, dynamic> json) {
    return WeatherForecastSnapshot(
      locationName: json['locationName'] as String? ?? 'Bengaluru',
      currentTempC: (json['currentTempC'] as num?)?.toDouble() ?? 26.0,
      currentHumidityPct: (json['currentHumidityPct'] as num?)?.toInt() ?? 60,
      todayEt0Mm: (json['todayEt0Mm'] as num?)?.toDouble() ?? 4.8,
      next12hMaxRainProbPct:
          (json['next12hMaxRainProbPct'] as num?)?.toInt() ?? 0,
      next12hRainMm: (json['next12hRainMm'] as num?)?.toDouble() ?? 0.0,
      next24hMaxRainProbPct:
          (json['next24hMaxRainProbPct'] as num?)?.toInt() ?? 0,
      next24hRainMm: (json['next24hRainMm'] as num?)?.toDouble() ?? 0.0,
      fetchedAt: DateTime.tryParse(json['fetchedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

/// Weather-linked risk classification evaluated against live Open-Meteo metrics.
enum WeatherAdvisorySeverity {
  lowRisk,
  fungalAlert,
  heatStressAlert,
  heavyRainSkip,
}

/// Cached online deep agronomic advisory shown in CropDetailScreen.
@immutable
class OnlineCropAdvisory {
  const OnlineCropAdvisory({
    required this.cropId,
    required this.severity,
    required this.summary,
    required this.fertigationPlan,
    required this.companionNotes,
    required this.botanicalExtract,
    required this.fetchedAt,
  });

  final String cropId;
  final WeatherAdvisorySeverity severity;
  final String summary;
  final String fertigationPlan;
  final String companionNotes;
  final String botanicalExtract;
  final DateTime fetchedAt;

  Map<String, dynamic> toJson() => {
        'cropId': cropId,
        'severity': severity.index,
        'summary': summary,
        'fertigationPlan': fertigationPlan,
        'companionNotes': companionNotes,
        'botanicalExtract': botanicalExtract,
        'fetchedAt': fetchedAt.toIso8601String(),
      };

  factory OnlineCropAdvisory.fromJson(Map<String, dynamic> json) {
    final idx = (json['severity'] as num?)?.toInt() ?? 0;
    final sev = idx >= 0 && idx < WeatherAdvisorySeverity.values.length
        ? WeatherAdvisorySeverity.values[idx]
        : WeatherAdvisorySeverity.lowRisk;
    return OnlineCropAdvisory(
      cropId: json['cropId'] as String? ?? '',
      severity: sev,
      summary: json['summary'] as String? ?? '',
      fertigationPlan: json['fertigationPlan'] as String? ?? '',
      companionNotes: json['companionNotes'] as String? ?? '',
      botanicalExtract: json['botanicalExtract'] as String? ?? '',
      fetchedAt: DateTime.tryParse(json['fetchedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

/// Persistent ring-buffer sample used for 24-hour and 7-day history charts.
@immutable
class TelemetryHistoryPoint {
  const TelemetryHistoryPoint({
    required this.timestamp,
    required this.soilPct,
    required this.soilRaw,
    required this.tankRaw,
    required this.pump1On,
    required this.pump2On,
  });

  final DateTime timestamp;
  final int soilPct;
  final int soilRaw;
  final int tankRaw;
  final bool pump1On;
  final bool pump2On;

  Map<String, dynamic> toJson() => {
        'ts': timestamp.millisecondsSinceEpoch,
        's': soilPct,
        'sr': soilRaw,
        't': tankRaw,
        'p1': pump1On ? 1 : 0,
        'p2': pump2On ? 1 : 0,
      };

  factory TelemetryHistoryPoint.fromJson(Map<String, dynamic> json) {
    return TelemetryHistoryPoint(
      timestamp: DateTime.fromMillisecondsSinceEpoch(
        (json['ts'] as num?)?.toInt() ?? 0,
      ),
      soilPct: ((json['s'] as num?)?.toInt() ?? 0).clamp(0, 100),
      soilRaw: ((json['sr'] as num?)?.toInt() ?? 0).clamp(0, 1023),
      tankRaw: ((json['t'] as num?)?.toInt() ?? 0).clamp(0, 1023),
      pump1On: (json['p1'] as num?)?.toInt() == 1,
      pump2On: (json['p2'] as num?)?.toInt() == 1,
    );
  }
}
