import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/models/crop_guide.dart';
import '../../core/models/weather_models.dart';

/// Enriches the offline crop guide with live hyperlocal disease risk checks,
/// Wikipedia botanical summaries, seasonal NPK fertigation splits, and market
/// companion-crop advice when internet connectivity is active.
class OnlineAdvisoryService {
  OnlineAdvisoryService({http.Client? client})
      : _ownsClient = client == null,
        _client = client ?? http.Client();

  final bool _ownsClient;
  final http.Client _client;

  void dispose() {
    if (_ownsClient) {
      _client.close();
    }
  }

  Future<OnlineCropAdvisory> fetchExtendedAdvisory({
    required CropGuideEntry crop,
    WeatherForecastSnapshot? weather,
  }) async {
    final severity = _evaluateWeatherRisk(crop, weather);
    final wikiExtract = await _fetchBotanicalExtract(crop.scientificName);

    final tempStr = weather != null
        ? '${weather.currentTempC.toStringAsFixed(1)}°C / ${weather.currentHumidityPct}% RH'
        : '${crop.optimalTempRangeC} / ${crop.optimalAirHumidityPct}';

    final summary = switch (severity) {
      WeatherAdvisorySeverity.heavyRainSkip =>
        'Rain alert in ${weather?.locationName ?? "farm"} (${weather?.next12hMaxRainProbPct ?? 70}% prob, ${weather?.next12hRainMm ?? 6} mm). Pause manual watering & inspect drainage around roots.',
      WeatherAdvisorySeverity.fungalAlert =>
        'High canopy humidity ($tempStr) elevates leaf-blight/mildew risk. Keep soil strictly below ${crop.stopPct}% and irrigate only before 8 AM.',
      WeatherAdvisorySeverity.heatStressAlert =>
        'Warm weather alert ($tempStr). Prevent blossom/fruit drop with mulching and split morning+evening root-zone pulses around ${crop.startPct}%.',
      WeatherAdvisorySeverity.lowRisk =>
        'Favorable conditions ($tempStr). Maintain automatic hysteresis (${crop.startPct}%–${crop.stopPct}%) with sensor depth ${crop.effectiveRootDepthCm}.',
    };

    return OnlineCropAdvisory(
      cropId: crop.id,
      severity: severity,
      summary: summary,
      fertigationPlan: _fertigationScheduleFor(crop.id),
      companionNotes: _companionAndHarvestFor(crop.id),
      botanicalExtract: wikiExtract ??
          '${crop.scientificName} (${crop.botanicalFamily}) · Target soil pH ${crop.idealSoilPh}, seasonal water ${crop.seasonalWaterNeedMm}, FAO Ky = ${crop.kyFactor.toStringAsFixed(2)}.',
      fetchedAt: DateTime.now(),
    );
  }

  WeatherAdvisorySeverity _evaluateWeatherRisk(
    CropGuideEntry crop,
    WeatherForecastSnapshot? weather,
  ) {
    if (weather == null) return WeatherAdvisorySeverity.lowRisk;
    if (weather.shouldSkipIrrigation) {
      return WeatherAdvisorySeverity.heavyRainSkip;
    }
    if (weather.currentHumidityPct >= 80) {
      return WeatherAdvisorySeverity.fungalAlert;
    }
    final maxOptimalC = _extractMaxTempC(crop.optimalTempRangeC);
    if (maxOptimalC != null && weather.currentTempC > maxOptimalC + 1.5) {
      return WeatherAdvisorySeverity.heatStressAlert;
    }
    return WeatherAdvisorySeverity.lowRisk;
  }

  double? _extractMaxTempC(String range) {
    final matches = RegExp(r'\d+(?:\.\d+)?').allMatches(range).toList();
    if (matches.length < 2) return null;
    return double.tryParse(matches.last.group(0) ?? '');
  }

  Future<String?> _fetchBotanicalExtract(String scientificName) async {
    final slug = Uri.encodeComponent(scientificName.replaceAll(' ', '_'));
    final uri = Uri.https(
      'en.wikipedia.org',
      '/api/rest_v1/page/summary/$slug',
    );
    try {
      final resp = await _client.get(
        uri,
        headers: {'User-Agent': 'AgroPulseIoT/2.0 (Android Farm Assistant)'},
      ).timeout(const Duration(seconds: 8));
      if (resp.statusCode != 200) return null;
      final map = jsonDecode(resp.body) as Map<String, dynamic>;
      final extract = (map['extract'] as String? ?? '').trim();
      if (extract.isEmpty) return null;
      return extract.length > 260 ? '${extract.substring(0, 257)}...' : extract;
    } catch (_) {
      return null;
    }
  }

  String _fertigationScheduleFor(String cropId) {
    switch (cropId) {
      case 'tomato':
        return 'Week 1–3: 19:19:19 water-soluble NPK @ 3 g/L weekly · Flowering: 12:61:00 + Ca(NO3)2 · Fruiting: 13:00:45 potassium nitrate @ 4 g/L.';
      case 'chili':
        return 'Establishment: 19:19:19 @ 2.5 g/L · Flowering/Pod set: 00:52:34 + micronutrient chelate spray · Pickings: 13:00:45 @ 3 g/L.';
      case 'okra':
        return 'Basal FYM + neem cake · Vegetative: 20:20:20 drip weekly · Pod pickings: potash & humic acid boost every 10 days.';
      case 'brinjal':
        return 'Day 15–35: 19:19:19 @ 3 g/L · Fruit sizing: 13:00:45 + boron 0.2% foliar every 2 weeks to lift fruit sheen.';
      case 'cucumber':
        return 'Rapid vine growth: 19:19:19 + MgSO4 · Fruit fill: 00:00:50 sulfate of potash + calcium chelate through drip every 4 days.';
      case 'spinach':
        return 'Compost-enriched bed + split urea/amino-acid nitrogen via drip at Day 10 & Day 22 (stop feeding 7 days before cut).';
      case 'onion':
        return 'Bulb initiation (30 DAT): 12:61:00 + sulfur (bentonite) · Bulking: 00:00:50 potash · Stop nitrogen after Day 65.';
      case 'banana':
        return 'Monthly split fertigation of Urea + MOP + Zinc/Boron around 35 cm ring zone; heavier potash during bunch shooting.';
      case 'papaya':
        return 'Bimonthly 100g/plant balanced 19:19:19 + boron in drip ring; never pile fertilizer against wet collar bark.';
      case 'potato':
        return 'Basal P/K at ridging; split N + SOP potash at 25 and 45 DAP via drip to maximize tuber weight and dry matter.';
      case 'cabbage':
        return 'Weekly 19:19:19 + calcium nitrate up to cupping stage; add boron 0.15% to prevent hollow-stem cracking.';
      case 'cauliflower':
        return 'Starter 12:61:00 at 15 DAT · Curd initiation: Ca(NO3)2 + sodium molybdate (0.5 g/L) to stop whiptail and browning.';
      case 'carrot':
        return 'Phosphorus at sowing; potassium sulfate every 10 days during root swell (avoid heavy fresh nitrogen or roots fork).';
      case 'sugarcane':
        return 'Monthly fertigation splits of N + K2O from Day 30 to Day 180 along trash-mulched furrows for higher brix sucrose.';
      case 'maize':
        return 'Split 1/3 basal NPK, 1/3 at knee-high (V6), and 1/3 top-dress at tasseling/silking alongside zinc sulfate.';
      default:
        return 'Split balanced NPK through drip with micronutrient chelates at flowering and fruiting stages.';
    }
  }

  String _companionAndHarvestFor(String cropId) {
    switch (cropId) {
      case 'tomato':
        return 'Companions: French marigold (nematode barrier), basil · Harvest firm red/breaker stage early morning.';
      case 'chili':
        return 'Companions: Onion/coriander (deters thrips) · Pick mature glossy pods every 5–7 days.';
      case 'okra':
        return 'Companions: Cowpea & sweet corn border · Harvest tender 8–10 cm pods every 48 hrs before fibers harden.';
      case 'brinjal':
        return 'Companions: Bush bean & marigold · Harvest glossy tight-skinned fruit before seeds brown.';
      case 'cucumber':
        return 'Companions: Dill & radish · Harvest crisp fruits every 2 days so vines stay productive.';
      case 'spinach':
        return 'Companions: Strawberry border or radish intercrop · Cut outer leaves 4 cm above crown at cool dawn.';
      case 'onion':
        return 'Companions: Beetroot & carrot intercrop · Bend tops & cure 7–10 days after 75% neckfall.';
      case 'banana':
        return 'Intercrop: Ginger/turmeric in year-1 shade · Harvest when fingers round cleanly (75–80% maturity).';
      case 'papaya':
        return 'Intercrop: Short-duration bush beans during first 4 months · Harvest at yellow-tinge breaker streak.';
      case 'potato':
        return 'Companions: Beans & marigold (deters soil nematodes) · Stop irrigation 12 days pre-digging to harden skin.';
      case 'cabbage':
        return 'Companions: Onion & coriander (repels cabbage moth) · Cut firm tight heads early morning before dew dries.';
      case 'cauliflower':
        return 'Tie outer wrapper leaves gently over emerging curds to keep heads snow-white before harvesting tight curds.';
      case 'carrot':
        return 'Intercrop: Radish or spring onion between beds · Irrigate lightly 4h before pulling to avoid snapping roots.';
      case 'sugarcane':
        return 'Intercrop: Short-duration green gram/black gram during months 1–3 · Ripen with dry-down 3 weeks before crushing.';
      case 'maize':
        return 'Intercrop: Pigeon pea or cowpea (1:2 rows) · Harvest when husk dries golden and black layer forms at kernel base.';
      default:
        return 'Rotate out of same plant family after harvest; sort produce into shaded crates.';
    }
  }
}
