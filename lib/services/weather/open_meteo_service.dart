import 'dart:convert';
import 'dart:math' as math;

import 'package:http/http.dart' as http;

import '../../core/models/weather_models.dart';

/// Fetches hyperlocal weather & FAO-56 Reference Evapotranspiration (ET0) from
/// the free, keyless Open-Meteo forecast API (`https://api.open-meteo.com`).
class OpenMeteoService {
  OpenMeteoService({http.Client? client})
      : _ownsClient = client == null,
        _client = client ?? http.Client();

  final bool _ownsClient;
  final http.Client _client;

  void dispose() {
    if (_ownsClient) {
      _client.close();
    }
  }

  Uri buildForecastUri(FarmLocation location) {
    return Uri.https(
      'api.open-meteo.com',
      '/v1/forecast',
      {
        'latitude': location.latitude.toStringAsFixed(4),
        'longitude': location.longitude.toStringAsFixed(4),
        'current': 'temperature_2m,relative_humidity_2m,precipitation',
        'hourly': 'precipitation_probability,precipitation',
        'daily':
            'et0_fao_evapotranspiration,precipitation_probability_max,precipitation_sum',
        'timezone': 'auto',
        'forecast_days': '2',
      },
    );
  }

  Future<WeatherForecastSnapshot> fetchForecast(FarmLocation location) async {
    final response = await _client
        .get(buildForecastUri(location))
        .timeout(const Duration(seconds: 12));
    if (response.statusCode != 200) {
      throw Exception('Open-Meteo HTTP ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final current = decoded['current'] as Map<String, dynamic>? ?? const {};
    final hourly = decoded['hourly'] as Map<String, dynamic>? ?? const {};
    final daily = decoded['daily'] as Map<String, dynamic>? ?? const {};

    final currentTempC =
        (current['temperature_2m'] as num?)?.toDouble() ?? 26.0;
    final currentHumidityPct =
        (current['relative_humidity_2m'] as num?)?.toInt() ?? 60;

    final et0List = daily['et0_fao_evapotranspiration'] as List<dynamic>? ?? [];
    final dailyProbList =
        daily['precipitation_probability_max'] as List<dynamic>? ?? [];
    final dailySumList = daily['precipitation_sum'] as List<dynamic>? ?? [];

    final todayEt0 = et0List.isNotEmpty
        ? ((et0List.first as num?)?.toDouble() ?? 4.8)
        : 4.8;

    // Locate starting hour index close to now in hourly array
    final hourlyTimes =
        (hourly['time'] as List<dynamic>? ?? []).cast<String>();
    final hourlyProbs =
        hourly['precipitation_probability'] as List<dynamic>? ?? [];
    final hourlyRain = hourly['precipitation'] as List<dynamic>? ?? [];

    final currentTimeStr = current['time'] as String?;
    var startIdx = 0;
    if (currentTimeStr != null && hourlyTimes.isNotEmpty) {
      final hourPrefix = currentTimeStr.length >= 13
          ? currentTimeStr.substring(0, 13)
          : currentTimeStr;
      final found = hourlyTimes.indexWhere((t) => t.startsWith(hourPrefix));
      if (found >= 0) startIdx = found;
    }

    var max12hProb = 0;
    var sum12hRain = 0.0;
    final end12 = math.min(startIdx + 12, hourlyProbs.length);
    for (var i = startIdx; i < end12; i++) {
      final p = (hourlyProbs[i] as num?)?.toInt() ?? 0;
      if (p > max12hProb) max12hProb = p;
      if (i < hourlyRain.length) {
        sum12hRain += (hourlyRain[i] as num?)?.toDouble() ?? 0.0;
      }
    }

    var max24hProb = max12hProb;
    if (dailyProbList.isNotEmpty) {
      max24hProb = math.max(
        max24hProb,
        (dailyProbList.first as num?)?.toInt() ?? 0,
      );
    }
    var sum24hRain = sum12hRain;
    if (dailySumList.isNotEmpty) {
      sum24hRain = math.max(
        sum24hRain,
        (dailySumList.first as num?)?.toDouble() ?? 0.0,
      );
    }

    return WeatherForecastSnapshot(
      locationName: location.name,
      currentTempC: currentTempC,
      currentHumidityPct: currentHumidityPct,
      todayEt0Mm: double.parse(todayEt0.toStringAsFixed(2)),
      next12hMaxRainProbPct: max12hProb.clamp(0, 100),
      next12hRainMm: double.parse(sum12hRain.toStringAsFixed(1)),
      next24hMaxRainProbPct: max24hProb.clamp(0, 100),
      next24hRainMm: double.parse(sum24hRain.toStringAsFixed(1)),
      fetchedAt: DateTime.now(),
    );
  }
}
