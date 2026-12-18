import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Broad agronomic crop categories for irrigated farm and polyhouse crops.
enum CropCategory {
  vegetables,
  leafy,
  fruits,
  fieldCrops,
}

/// Relative crop water demand tier shown in the directory and detail header.
enum WaterNeed {
  high,
  moderate,
}

/// Botanical crop life cycle derived from Trefle taxonomy metadata.
enum CropLifeCycle {
  annual,
  biennial,
  perennial,
}

/// Salinity stress classification grounded in FAO-56 Table 23 tolerances.
enum SalinityTolerance {
  low,
  moderate,
  high,
}

/// Primary irrigation-linked driver badge for crop diseases and stress disorders.
enum DiseaseRiskCategory {
  overWatering,
  irregularMoisture,
  fungalBacterial,
}

/// Growth-stage irrigation entry pairing FAO-56 CROPWAT durations, Kc, ETc,
/// and target soil sensor bands.
class CropStageSchedule {
  const CropStageSchedule({
    required this.stageName,
    required this.durationDays,
    required this.kcValue,
    required this.dailyEtcMm,
    required this.targetMoisturePct,
    required this.intervalAndMethod,
  });

  final String stageName;
  final int durationDays;
  final double kcValue;
  final double dailyEtcMm;
  final String targetMoisturePct;
  final String intervalAndMethod;
}

/// Calculated irrigation volume, runtime, and cycle frequency from CROPWAT parameters.
class FieldWaterCalculation {
  const FieldWaterCalculation({
    required this.dailyEtcMm,
    required this.dailyLiters,
    required this.intervalDays,
    required this.runtimeMinutesPerCycle,
  });

  final double dailyEtcMm;
  final double dailyLiters;
  final int intervalDays;
  final double runtimeMinutesPerCycle;
}

/// Structured disease or moisture-stress entry localized via [AppLocalizations].
class CropDiseaseInfo {
  const CropDiseaseInfo({
    required this.name,
    required this.category,
    required this.photoAsset,
    required this.symptoms,
    required this.moistureTrigger,
    required this.treatment,
  });

  final String name;
  final DiseaseRiskCategory category;
  final String photoAsset;
  final String symptoms;
  final String moistureTrigger;
  final String treatment;

  String categoryLabel(AppLocalizations l10n) {
    switch (category) {
      case DiseaseRiskCategory.overWatering:
        return l10n.riskOverWatering;
      case DiseaseRiskCategory.irregularMoisture:
        return l10n.riskIrregularMoisture;
      case DiseaseRiskCategory.fungalBacterial:
        return l10n.riskFungalBacterial;
    }
  }
}

typedef CropL10nText = String Function(AppLocalizations l10n);

/// Enriched offline + online-ready crop guide combining:
/// - Trefle botanical taxonomy & pH/salinity traits
/// - OpenPlantbook moisture/temperature/humidity/light sensor bands
/// - FAO-56 CROPWAT 4-stage Kc, TAW, RAW, Ky, Zr, and efficiency modeling
class CropGuideEntry {
  const CropGuideEntry({
    required this.id,
    required this.category,
    required this.waterNeed,
    required this.icon,
    required this.accentColor,
    required this.cropPhotoAsset,
    required this.scientificName,
    required this.botanicalFamily,
    required this.lifeCycle,
    required this.harvestDaysRaw,
    required this.idealSoilPh,
    required this.salinityTolerance,
    required this.startPct,
    required this.stopPct,
    required this.optimalTempRangeC,
    required this.optimalAirHumidityPct,
    required this.sunlightHoursRaw,
    required this.seasonalWaterNeedMm,
    required this.effectiveRootDepthCm,
    required this.maxRootDepthCm,
    required this.criticalDepletionPct,
    required this.tawMmPerM,
    required this.kyFactor,
    required this.irrigationEfficiencyPct,
    required this.stageInitialDays,
    required this.stageDevDays,
    required this.stageMidDays,
    required this.stageLateDays,
    required this.kcIni,
    required this.kcMid,
    required this.kcEnd,
    required this.initialMoisturePct,
    required this.devMoisturePct,
    required this.midMoisturePct,
    required this.lateMoisturePct,
    required this.d1Category,
    required this.d2Category,
    required this.d3Category,
    required this.d1PhotoAsset,
    required this.d2PhotoAsset,
    required this.d3PhotoAsset,
    this.isCustom = false,
    this.customNotes = '',
    required CropL10nText nameBuilder,
    required CropL10nText bestTimeBuilder,
    required CropL10nText seedlingBuilder,
    required CropL10nText floweringBuilder,
    required CropL10nText fruitingBuilder,
    required CropL10nText methodBuilder,
    required CropL10nText textureBuilder,
    required CropL10nText soilBuilder,
    required CropL10nText mulchBuilder,
    required CropL10nText nutrientsBuilder,
    required CropL10nText d1NameBuilder,
    required CropL10nText d1SymptomsBuilder,
    required CropL10nText d1CauseBuilder,
    required CropL10nText d1RemedyBuilder,
    required CropL10nText d2NameBuilder,
    required CropL10nText d2SymptomsBuilder,
    required CropL10nText d2CauseBuilder,
    required CropL10nText d2RemedyBuilder,
    required CropL10nText d3NameBuilder,
    required CropL10nText d3SymptomsBuilder,
    required CropL10nText d3CauseBuilder,
    required CropL10nText d3RemedyBuilder,
  })  : _nameBuilder = nameBuilder,
        _bestTimeBuilder = bestTimeBuilder,
        _seedlingBuilder = seedlingBuilder,
        _floweringBuilder = floweringBuilder,
        _fruitingBuilder = fruitingBuilder,
        _methodBuilder = methodBuilder,
        _textureBuilder = textureBuilder,
        _soilBuilder = soilBuilder,
        _mulchBuilder = mulchBuilder,
        _nutrientsBuilder = nutrientsBuilder,
        _d1NameBuilder = d1NameBuilder,
        _d1SymptomsBuilder = d1SymptomsBuilder,
        _d1CauseBuilder = d1CauseBuilder,
        _d1RemedyBuilder = d1RemedyBuilder,
        _d2NameBuilder = d2NameBuilder,
        _d2SymptomsBuilder = d2SymptomsBuilder,
        _d2CauseBuilder = d2CauseBuilder,
        _d2RemedyBuilder = d2RemedyBuilder,
        _d3NameBuilder = d3NameBuilder,
        _d3SymptomsBuilder = d3SymptomsBuilder,
        _d3CauseBuilder = d3CauseBuilder,
        _d3RemedyBuilder = d3RemedyBuilder;

  final String id;
  final CropCategory category;
  final WaterNeed waterNeed;
  final IconData icon;
  final Color accentColor;
  final String cropPhotoAsset;

  // Botanical & Soil Taxonomy (Trefle)
  final String scientificName;
  final String botanicalFamily;
  final CropLifeCycle lifeCycle;
  final String harvestDaysRaw;
  final String idealSoilPh;
  final SalinityTolerance salinityTolerance;

  // Sensor & Microclimate Thresholds (OpenPlantbook / Controller)
  final int startPct;
  final int stopPct;
  final String optimalTempRangeC;
  final String optimalAirHumidityPct;
  final String sunlightHoursRaw;

  // FAO-56 CROPWAT Parameters
  final String seasonalWaterNeedMm;
  final String effectiveRootDepthCm;
  final int maxRootDepthCm;
  final int criticalDepletionPct;
  final int tawMmPerM;
  final double kyFactor;
  final int irrigationEfficiencyPct;
  final int stageInitialDays;
  final int stageDevDays;
  final int stageMidDays;
  final int stageLateDays;
  final double kcIni;
  final double kcMid;
  final double kcEnd;
  final String initialMoisturePct;
  final String devMoisturePct;
  final String midMoisturePct;
  final String lateMoisturePct;

  final DiseaseRiskCategory d1Category;
  final DiseaseRiskCategory d2Category;
  final DiseaseRiskCategory d3Category;
  final String d1PhotoAsset;
  final String d2PhotoAsset;
  final String d3PhotoAsset;
  final bool isCustom;
  final String customNotes;

  final CropL10nText _nameBuilder;
  final CropL10nText _bestTimeBuilder;
  final CropL10nText _seedlingBuilder;
  final CropL10nText _floweringBuilder;
  final CropL10nText _fruitingBuilder;
  final CropL10nText _methodBuilder;
  final CropL10nText _textureBuilder;
  final CropL10nText _soilBuilder;
  final CropL10nText _mulchBuilder;
  final CropL10nText _nutrientsBuilder;
  final CropL10nText _d1NameBuilder;
  final CropL10nText _d1SymptomsBuilder;
  final CropL10nText _d1CauseBuilder;
  final CropL10nText _d1RemedyBuilder;
  final CropL10nText _d2NameBuilder;
  final CropL10nText _d2SymptomsBuilder;
  final CropL10nText _d2CauseBuilder;
  final CropL10nText _d2RemedyBuilder;
  final CropL10nText _d3NameBuilder;
  final CropL10nText _d3SymptomsBuilder;
  final CropL10nText _d3CauseBuilder;
  final CropL10nText _d3RemedyBuilder;

  double get kcDev => double.parse(((kcIni + kcMid) / 2.0).toStringAsFixed(2));

  /// Readily Available Water (RAW = p * Zr * TAW) in mm at active max root depth.
  double get rawMm {
    final val = tawMmPerM * (maxRootDepthCm / 100.0) * (criticalDepletionPct / 100.0);
    return double.parse(val.toStringAsFixed(1));
  }

  /// Computes daily water volume, pump runtime minutes, and irrigation interval.
  FieldWaterCalculation calculateFieldWaterSchedule({
    required double plotAreaSqm,
    required double et0MmPerDay,
    required double pumpFlowLpm,
    double? stageKc,
  }) {
    double sanitize(double value, double fallback, double minVal) {
      if (!value.isFinite) return fallback;
      return math.max(minVal, value);
    }

    final area = sanitize(plotAreaSqm, 100.0, 1.0);
    final et0 = sanitize(et0MmPerDay, 5.0, 1.0);
    final flow = sanitize(pumpFlowLpm, 20.0, 1.0);
    final kc = sanitize(stageKc ?? kcMid, kcMid, 0.1);

    final etc = math.max(0.5, kc * et0);
    final effRatio = (irrigationEfficiencyPct / 100.0).clamp(0.1, 1.0);
    final grossMmPerDay = etc / effRatio;
    final dailyLiters = area * grossMmPerDay;
    final intervalDays = math.max(1, (rawMm / etc).floor());
    final cycleLiters = dailyLiters * intervalDays;
    final runtimeMinutes = cycleLiters / flow;

    return FieldWaterCalculation(
      dailyEtcMm: double.parse(etc.toStringAsFixed(2)),
      dailyLiters: double.parse(dailyLiters.toStringAsFixed(1)),
      intervalDays: intervalDays,
      runtimeMinutesPerCycle: double.parse(runtimeMinutes.toStringAsFixed(1)),
    );
  }

  String name(AppLocalizations l10n) => _nameBuilder(l10n);
  String bestTime(AppLocalizations l10n) => _bestTimeBuilder(l10n);
  String seedlingStage(AppLocalizations l10n) => _seedlingBuilder(l10n);
  String floweringStage(AppLocalizations l10n) => _floweringBuilder(l10n);
  String fruitingStage(AppLocalizations l10n) => _fruitingBuilder(l10n);
  String irrigationMethod(AppLocalizations l10n) => _methodBuilder(l10n);
  String soilTexture(AppLocalizations l10n) => _textureBuilder(l10n);
  String soilDrainage(AppLocalizations l10n) => _soilBuilder(l10n);
  String mulchingTip(AppLocalizations l10n) => _mulchBuilder(l10n);
  String nutrientCare(AppLocalizations l10n) => _nutrientsBuilder(l10n);

  String harvestDays(AppLocalizations l10n) =>
      l10n.harvestDaysFormat(harvestDaysRaw);

  String sunlightHours(AppLocalizations l10n) =>
      l10n.sunlightHoursFormat(sunlightHoursRaw);

  String lifeCycleLabel(AppLocalizations l10n) {
    switch (lifeCycle) {
      case CropLifeCycle.annual:
        return l10n.lifeCycleAnnual;
      case CropLifeCycle.biennial:
        return l10n.lifeCycleBiennial;
      case CropLifeCycle.perennial:
        return l10n.lifeCyclePerennial;
    }
  }

  String salinityToleranceLabel(AppLocalizations l10n) {
    switch (salinityTolerance) {
      case SalinityTolerance.low:
        return l10n.salinityLow;
      case SalinityTolerance.moderate:
        return l10n.salinityModerate;
      case SalinityTolerance.high:
        return l10n.salinityHigh;
    }
  }

  String waterNeedLabel(AppLocalizations l10n) {
    switch (waterNeed) {
      case WaterNeed.high:
        return l10n.waterNeedHigh;
      case WaterNeed.moderate:
        return l10n.waterNeedModerate;
    }
  }

  String categoryLabel(AppLocalizations l10n) {
    switch (category) {
      case CropCategory.vegetables:
        return l10n.catVegetables;
      case CropCategory.leafy:
        return l10n.catLeafy;
      case CropCategory.fruits:
        return l10n.catFruits;
      case CropCategory.fieldCrops:
        return l10n.catFieldCrops;
    }
  }

  /// Returns all 4 FAO CROPWAT growth stages using live or reference ET0.
  List<CropStageSchedule> cropwatStages(
    AppLocalizations l10n, {
    double referenceEt0Mm = 5.0,
  }) {
    final et0 = math.max(1.0, referenceEt0Mm);
    final method = _methodBuilder(l10n);
    double roundEtc(double kc) =>
        double.parse((kc * et0).toStringAsFixed(2));

    return [
      CropStageSchedule(
        stageName: l10n.stageInitialTitle,
        durationDays: stageInitialDays,
        kcValue: kcIni,
        dailyEtcMm: roundEtc(kcIni),
        targetMoisturePct: initialMoisturePct,
        intervalAndMethod: '${_seedlingBuilder(l10n)} · $method',
      ),
      CropStageSchedule(
        stageName: l10n.stageDevTitle,
        durationDays: stageDevDays,
        kcValue: kcDev,
        dailyEtcMm: roundEtc(kcDev),
        targetMoisturePct: devMoisturePct,
        intervalAndMethod: method,
      ),
      CropStageSchedule(
        stageName: l10n.stageMidTitle,
        durationDays: stageMidDays,
        kcValue: kcMid,
        dailyEtcMm: roundEtc(kcMid),
        targetMoisturePct: midMoisturePct,
        intervalAndMethod: '${_floweringBuilder(l10n)} · $method',
      ),
      CropStageSchedule(
        stageName: l10n.stageLateTitle,
        durationDays: stageLateDays,
        kcValue: kcEnd,
        dailyEtcMm: roundEtc(kcEnd),
        targetMoisturePct: lateMoisturePct,
        intervalAndMethod: _fruitingBuilder(l10n),
      ),
    ];
  }

  List<CropDiseaseInfo> diseases(AppLocalizations l10n) => [
        CropDiseaseInfo(
          name: _d1NameBuilder(l10n),
          category: d1Category,
          photoAsset: d1PhotoAsset,
          symptoms: _d1SymptomsBuilder(l10n),
          moistureTrigger: _d1CauseBuilder(l10n),
          treatment: _d1RemedyBuilder(l10n),
        ),
        CropDiseaseInfo(
          name: _d2NameBuilder(l10n),
          category: d2Category,
          photoAsset: d2PhotoAsset,
          symptoms: _d2SymptomsBuilder(l10n),
          moistureTrigger: _d2CauseBuilder(l10n),
          treatment: _d2RemedyBuilder(l10n),
        ),
        CropDiseaseInfo(
          name: _d3NameBuilder(l10n),
          category: d3Category,
          photoAsset: d3PhotoAsset,
          symptoms: _d3SymptomsBuilder(l10n),
          moistureTrigger: _d3CauseBuilder(l10n),
          treatment: _d3RemedyBuilder(l10n),
        ),
      ];

  static final List<CropGuideEntry> builtInCrops = [
    CropGuideEntry(
      id: 'tomato',
      category: CropCategory.vegetables,
      waterNeed: WaterNeed.moderate,
      icon: Icons.eco_rounded,
      accentColor: const Color(0xFFEF4444),
      cropPhotoAsset: 'assets/crops/tomato.webp',
      scientificName: 'Solanum lycopersicum',
      botanicalFamily: 'Solanaceae',
      lifeCycle: CropLifeCycle.annual,
      harvestDaysRaw: '65–85',
      idealSoilPh: '6.0 – 6.8',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 45,
      stopPct: 75,
      optimalTempRangeC: '20°C – 30°C',
      optimalAirHumidityPct: '50% – 70%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '400 – 600 mm',
      effectiveRootDepthCm: '40 – 70 cm',
      maxRootDepthCm: 80,
      criticalDepletionPct: 40,
      tawMmPerM: 140,
      kyFactor: 1.05,
      irrigationEfficiencyPct: 90,
      stageInitialDays: 30,
      stageDevDays: 40,
      stageMidDays: 40,
      stageLateDays: 25,
      kcIni: 0.60,
      kcMid: 1.15,
      kcEnd: 0.80,
      initialMoisturePct: '50% – 75%',
      devMoisturePct: '50% – 75%',
      midMoisturePct: '45% – 75%',
      lateMoisturePct: '45% – 70%',
      d1Category: DiseaseRiskCategory.fungalBacterial,
      d2Category: DiseaseRiskCategory.irregularMoisture,
      d3Category: DiseaseRiskCategory.overWatering,
      d1PhotoAsset: 'assets/diseases/early_blight.webp',
      d2PhotoAsset: 'assets/diseases/blossom_end_rot.webp',
      d3PhotoAsset: 'assets/diseases/fusarium_wilt.webp',
      nameBuilder: (l) => l.cropTomatoName,
      bestTimeBuilder: (l) => l.cropTomatoBestTime,
      seedlingBuilder: (l) => l.cropTomatoSeedling,
      floweringBuilder: (l) => l.cropTomatoFlowering,
      fruitingBuilder: (l) => l.cropTomatoFruiting,
      methodBuilder: (l) => l.cropTomatoMethod,
      textureBuilder: (l) => l.cropTomatoTexture,
      soilBuilder: (l) => l.cropTomatoSoil,
      mulchBuilder: (l) => l.cropTomatoMulch,
      nutrientsBuilder: (l) => l.cropTomatoNutrients,
      d1NameBuilder: (l) => l.cropTomatoD1Name,
      d1SymptomsBuilder: (l) => l.cropTomatoD1Symptoms,
      d1CauseBuilder: (l) => l.cropTomatoD1Cause,
      d1RemedyBuilder: (l) => l.cropTomatoD1Remedy,
      d2NameBuilder: (l) => l.cropTomatoD2Name,
      d2SymptomsBuilder: (l) => l.cropTomatoD2Symptoms,
      d2CauseBuilder: (l) => l.cropTomatoD2Cause,
      d2RemedyBuilder: (l) => l.cropTomatoD2Remedy,
      d3NameBuilder: (l) => l.cropTomatoD3Name,
      d3SymptomsBuilder: (l) => l.cropTomatoD3Symptoms,
      d3CauseBuilder: (l) => l.cropTomatoD3Cause,
      d3RemedyBuilder: (l) => l.cropTomatoD3Remedy,
    ),
    CropGuideEntry(
      id: 'chili',
      category: CropCategory.vegetables,
      waterNeed: WaterNeed.moderate,
      icon: Icons.local_fire_department_rounded,
      accentColor: const Color(0xFFF97316),
      cropPhotoAsset: 'assets/crops/chili.webp',
      scientificName: 'Capsicum annuum',
      botanicalFamily: 'Solanaceae',
      lifeCycle: CropLifeCycle.annual,
      harvestDaysRaw: '75–95',
      idealSoilPh: '6.0 – 7.0',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 40,
      stopPct: 70,
      optimalTempRangeC: '20°C – 32°C',
      optimalAirHumidityPct: '50% – 70%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '450 – 650 mm',
      effectiveRootDepthCm: '35 – 60 cm',
      maxRootDepthCm: 65,
      criticalDepletionPct: 30,
      tawMmPerM: 120,
      kyFactor: 1.10,
      irrigationEfficiencyPct: 90,
      stageInitialDays: 25,
      stageDevDays: 35,
      stageMidDays: 40,
      stageLateDays: 20,
      kcIni: 0.60,
      kcMid: 1.05,
      kcEnd: 0.90,
      initialMoisturePct: '45% – 70%',
      devMoisturePct: '45% – 70%',
      midMoisturePct: '40% – 70%',
      lateMoisturePct: '40% – 65%',
      d1Category: DiseaseRiskCategory.overWatering,
      d2Category: DiseaseRiskCategory.irregularMoisture,
      d3Category: DiseaseRiskCategory.fungalBacterial,
      d1PhotoAsset: 'assets/diseases/phytophthora_rot.webp',
      d2PhotoAsset: 'assets/diseases/leaf_curl.webp',
      d3PhotoAsset: 'assets/diseases/anthracnose.webp',
      nameBuilder: (l) => l.cropChiliName,
      bestTimeBuilder: (l) => l.cropChiliBestTime,
      seedlingBuilder: (l) => l.cropChiliSeedling,
      floweringBuilder: (l) => l.cropChiliFlowering,
      fruitingBuilder: (l) => l.cropChiliFruiting,
      methodBuilder: (l) => l.cropChiliMethod,
      textureBuilder: (l) => l.cropChiliTexture,
      soilBuilder: (l) => l.cropChiliSoil,
      mulchBuilder: (l) => l.cropChiliMulch,
      nutrientsBuilder: (l) => l.cropChiliNutrients,
      d1NameBuilder: (l) => l.cropChiliD1Name,
      d1SymptomsBuilder: (l) => l.cropChiliD1Symptoms,
      d1CauseBuilder: (l) => l.cropChiliD1Cause,
      d1RemedyBuilder: (l) => l.cropChiliD1Remedy,
      d2NameBuilder: (l) => l.cropChiliD2Name,
      d2SymptomsBuilder: (l) => l.cropChiliD2Symptoms,
      d2CauseBuilder: (l) => l.cropChiliD2Cause,
      d2RemedyBuilder: (l) => l.cropChiliD2Remedy,
      d3NameBuilder: (l) => l.cropChiliD3Name,
      d3SymptomsBuilder: (l) => l.cropChiliD3Symptoms,
      d3CauseBuilder: (l) => l.cropChiliD3Cause,
      d3RemedyBuilder: (l) => l.cropChiliD3Remedy,
    ),
    CropGuideEntry(
      id: 'okra',
      category: CropCategory.vegetables,
      waterNeed: WaterNeed.moderate,
      icon: Icons.grass_rounded,
      accentColor: const Color(0xFF22C55E),
      cropPhotoAsset: 'assets/crops/okra.webp',
      scientificName: 'Abelmoschus esculentus',
      botanicalFamily: 'Malvaceae',
      lifeCycle: CropLifeCycle.annual,
      harvestDaysRaw: '50–65',
      idealSoilPh: '6.0 – 6.8',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 45,
      stopPct: 75,
      optimalTempRangeC: '24°C – 35°C',
      optimalAirHumidityPct: '55% – 75%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '400 – 550 mm',
      effectiveRootDepthCm: '40 – 70 cm',
      maxRootDepthCm: 80,
      criticalDepletionPct: 45,
      tawMmPerM: 140,
      kyFactor: 1.05,
      irrigationEfficiencyPct: 85,
      stageInitialDays: 20,
      stageDevDays: 25,
      stageMidDays: 35,
      stageLateDays: 20,
      kcIni: 0.40,
      kcMid: 1.05,
      kcEnd: 0.80,
      initialMoisturePct: '50% – 75%',
      devMoisturePct: '45% – 75%',
      midMoisturePct: '45% – 75%',
      lateMoisturePct: '40% – 70%',
      d1Category: DiseaseRiskCategory.fungalBacterial,
      d2Category: DiseaseRiskCategory.irregularMoisture,
      d3Category: DiseaseRiskCategory.overWatering,
      d1PhotoAsset: 'assets/diseases/powdery_mildew.webp',
      d2PhotoAsset: 'assets/diseases/yellow_vein.webp',
      d3PhotoAsset: 'assets/diseases/root_knot.webp',
      nameBuilder: (l) => l.cropOkraName,
      bestTimeBuilder: (l) => l.cropOkraBestTime,
      seedlingBuilder: (l) => l.cropOkraSeedling,
      floweringBuilder: (l) => l.cropOkraFlowering,
      fruitingBuilder: (l) => l.cropOkraFruiting,
      methodBuilder: (l) => l.cropOkraMethod,
      textureBuilder: (l) => l.cropOkraTexture,
      soilBuilder: (l) => l.cropOkraSoil,
      mulchBuilder: (l) => l.cropOkraMulch,
      nutrientsBuilder: (l) => l.cropOkraNutrients,
      d1NameBuilder: (l) => l.cropOkraD1Name,
      d1SymptomsBuilder: (l) => l.cropOkraD1Symptoms,
      d1CauseBuilder: (l) => l.cropOkraD1Cause,
      d1RemedyBuilder: (l) => l.cropOkraD1Remedy,
      d2NameBuilder: (l) => l.cropOkraD2Name,
      d2SymptomsBuilder: (l) => l.cropOkraD2Symptoms,
      d2CauseBuilder: (l) => l.cropOkraD2Cause,
      d2RemedyBuilder: (l) => l.cropOkraD2Remedy,
      d3NameBuilder: (l) => l.cropOkraD3Name,
      d3SymptomsBuilder: (l) => l.cropOkraD3Symptoms,
      d3CauseBuilder: (l) => l.cropOkraD3Cause,
      d3RemedyBuilder: (l) => l.cropOkraD3Remedy,
    ),
    CropGuideEntry(
      id: 'brinjal',
      category: CropCategory.vegetables,
      waterNeed: WaterNeed.moderate,
      icon: Icons.spa_rounded,
      accentColor: const Color(0xFFA855F7),
      cropPhotoAsset: 'assets/crops/brinjal.webp',
      scientificName: 'Solanum melongena',
      botanicalFamily: 'Solanaceae',
      lifeCycle: CropLifeCycle.annual,
      harvestDaysRaw: '70–90',
      idealSoilPh: '5.5 – 6.8',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 45,
      stopPct: 75,
      optimalTempRangeC: '22°C – 32°C',
      optimalAirHumidityPct: '55% – 75%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '450 – 650 mm',
      effectiveRootDepthCm: '40 – 75 cm',
      maxRootDepthCm: 90,
      criticalDepletionPct: 45,
      tawMmPerM: 145,
      kyFactor: 1.05,
      irrigationEfficiencyPct: 90,
      stageInitialDays: 30,
      stageDevDays: 40,
      stageMidDays: 40,
      stageLateDays: 20,
      kcIni: 0.60,
      kcMid: 1.05,
      kcEnd: 0.90,
      initialMoisturePct: '50% – 75%',
      devMoisturePct: '50% – 75%',
      midMoisturePct: '45% – 75%',
      lateMoisturePct: '45% – 70%',
      d1Category: DiseaseRiskCategory.overWatering,
      d2Category: DiseaseRiskCategory.fungalBacterial,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/bacterial_wilt.webp',
      d2PhotoAsset: 'assets/diseases/early_blight.webp',
      d3PhotoAsset: 'assets/diseases/leaf_curl.webp',
      nameBuilder: (l) => l.cropBrinjalName,
      bestTimeBuilder: (l) => l.cropBrinjalBestTime,
      seedlingBuilder: (l) => l.cropBrinjalSeedling,
      floweringBuilder: (l) => l.cropBrinjalFlowering,
      fruitingBuilder: (l) => l.cropBrinjalFruiting,
      methodBuilder: (l) => l.cropBrinjalMethod,
      textureBuilder: (l) => l.cropBrinjalTexture,
      soilBuilder: (l) => l.cropBrinjalSoil,
      mulchBuilder: (l) => l.cropBrinjalMulch,
      nutrientsBuilder: (l) => l.cropBrinjalNutrients,
      d1NameBuilder: (l) => l.cropBrinjalD1Name,
      d1SymptomsBuilder: (l) => l.cropBrinjalD1Symptoms,
      d1CauseBuilder: (l) => l.cropBrinjalD1Cause,
      d1RemedyBuilder: (l) => l.cropBrinjalD1Remedy,
      d2NameBuilder: (l) => l.cropBrinjalD2Name,
      d2SymptomsBuilder: (l) => l.cropBrinjalD2Symptoms,
      d2CauseBuilder: (l) => l.cropBrinjalD2Cause,
      d2RemedyBuilder: (l) => l.cropBrinjalD2Remedy,
      d3NameBuilder: (l) => l.cropBrinjalD3Name,
      d3SymptomsBuilder: (l) => l.cropBrinjalD3Symptoms,
      d3CauseBuilder: (l) => l.cropBrinjalD3Cause,
      d3RemedyBuilder: (l) => l.cropBrinjalD3Remedy,
    ),
    CropGuideEntry(
      id: 'cucumber',
      category: CropCategory.vegetables,
      waterNeed: WaterNeed.high,
      icon: Icons.water_drop_rounded,
      accentColor: const Color(0xFF10B981),
      cropPhotoAsset: 'assets/crops/cucumber.webp',
      scientificName: 'Cucumis sativus',
      botanicalFamily: 'Cucurbitaceae',
      lifeCycle: CropLifeCycle.annual,
      harvestDaysRaw: '50–70',
      idealSoilPh: '6.0 – 7.0',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 55,
      stopPct: 80,
      optimalTempRangeC: '20°C – 30°C',
      optimalAirHumidityPct: '60% – 80%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '350 – 550 mm',
      effectiveRootDepthCm: '30 – 50 cm',
      maxRootDepthCm: 70,
      criticalDepletionPct: 50,
      tawMmPerM: 140,
      kyFactor: 1.00,
      irrigationEfficiencyPct: 90,
      stageInitialDays: 20,
      stageDevDays: 30,
      stageMidDays: 40,
      stageLateDays: 15,
      kcIni: 0.60,
      kcMid: 1.00,
      kcEnd: 0.75,
      initialMoisturePct: '60% – 80%',
      devMoisturePct: '55% – 80%',
      midMoisturePct: '55% – 80%',
      lateMoisturePct: '50% – 75%',
      d1Category: DiseaseRiskCategory.fungalBacterial,
      d2Category: DiseaseRiskCategory.overWatering,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/downy_mildew.webp',
      d2PhotoAsset: 'assets/diseases/phytophthora_rot.webp',
      d3PhotoAsset: 'assets/diseases/blossom_end_rot.webp',
      nameBuilder: (l) => l.cropCucumberName,
      bestTimeBuilder: (l) => l.cropCucumberBestTime,
      seedlingBuilder: (l) => l.cropCucumberSeedling,
      floweringBuilder: (l) => l.cropCucumberFlowering,
      fruitingBuilder: (l) => l.cropCucumberFruiting,
      methodBuilder: (l) => l.cropCucumberMethod,
      textureBuilder: (l) => l.cropCucumberTexture,
      soilBuilder: (l) => l.cropCucumberSoil,
      mulchBuilder: (l) => l.cropCucumberMulch,
      nutrientsBuilder: (l) => l.cropCucumberNutrients,
      d1NameBuilder: (l) => l.cropCucumberD1Name,
      d1SymptomsBuilder: (l) => l.cropCucumberD1Symptoms,
      d1CauseBuilder: (l) => l.cropCucumberD1Cause,
      d1RemedyBuilder: (l) => l.cropCucumberD1Remedy,
      d2NameBuilder: (l) => l.cropCucumberD2Name,
      d2SymptomsBuilder: (l) => l.cropCucumberD2Symptoms,
      d2CauseBuilder: (l) => l.cropCucumberD2Cause,
      d2RemedyBuilder: (l) => l.cropCucumberD2Remedy,
      d3NameBuilder: (l) => l.cropCucumberD3Name,
      d3SymptomsBuilder: (l) => l.cropCucumberD3Symptoms,
      d3CauseBuilder: (l) => l.cropCucumberD3Cause,
      d3RemedyBuilder: (l) => l.cropCucumberD3Remedy,
    ),
    CropGuideEntry(
      id: 'spinach',
      category: CropCategory.leafy,
      waterNeed: WaterNeed.high,
      icon: Icons.energy_savings_leaf_rounded,
      accentColor: const Color(0xFF14B8A6),
      cropPhotoAsset: 'assets/crops/spinach.webp',
      scientificName: 'Spinacia oleracea',
      botanicalFamily: 'Amaranthaceae',
      lifeCycle: CropLifeCycle.annual,
      harvestDaysRaw: '35–50',
      idealSoilPh: '6.2 – 7.2',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 60,
      stopPct: 85,
      optimalTempRangeC: '15°C – 26°C',
      optimalAirHumidityPct: '60% – 80%',
      sunlightHoursRaw: '4–6',
      seasonalWaterNeedMm: '250 – 400 mm',
      effectiveRootDepthCm: '20 – 35 cm',
      maxRootDepthCm: 40,
      criticalDepletionPct: 20,
      tawMmPerM: 140,
      kyFactor: 1.00,
      irrigationEfficiencyPct: 85,
      stageInitialDays: 15,
      stageDevDays: 15,
      stageMidDays: 15,
      stageLateDays: 10,
      kcIni: 0.70,
      kcMid: 1.00,
      kcEnd: 0.95,
      initialMoisturePct: '65% – 85%',
      devMoisturePct: '60% – 85%',
      midMoisturePct: '60% – 85%',
      lateMoisturePct: '60% – 80%',
      d1Category: DiseaseRiskCategory.overWatering,
      d2Category: DiseaseRiskCategory.fungalBacterial,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/phytophthora_rot.webp',
      d2PhotoAsset: 'assets/diseases/early_blight.webp',
      d3PhotoAsset: 'assets/diseases/downy_mildew.webp',
      nameBuilder: (l) => l.cropSpinachName,
      bestTimeBuilder: (l) => l.cropSpinachBestTime,
      seedlingBuilder: (l) => l.cropSpinachSeedling,
      floweringBuilder: (l) => l.cropSpinachFlowering,
      fruitingBuilder: (l) => l.cropSpinachFruiting,
      methodBuilder: (l) => l.cropSpinachMethod,
      textureBuilder: (l) => l.cropSpinachTexture,
      soilBuilder: (l) => l.cropSpinachSoil,
      mulchBuilder: (l) => l.cropSpinachMulch,
      nutrientsBuilder: (l) => l.cropSpinachNutrients,
      d1NameBuilder: (l) => l.cropSpinachD1Name,
      d1SymptomsBuilder: (l) => l.cropSpinachD1Symptoms,
      d1CauseBuilder: (l) => l.cropSpinachD1Cause,
      d1RemedyBuilder: (l) => l.cropSpinachD1Remedy,
      d2NameBuilder: (l) => l.cropSpinachD2Name,
      d2SymptomsBuilder: (l) => l.cropSpinachD2Symptoms,
      d2CauseBuilder: (l) => l.cropSpinachD2Cause,
      d2RemedyBuilder: (l) => l.cropSpinachD2Remedy,
      d3NameBuilder: (l) => l.cropSpinachD3Name,
      d3SymptomsBuilder: (l) => l.cropSpinachD3Symptoms,
      d3CauseBuilder: (l) => l.cropSpinachD3Cause,
      d3RemedyBuilder: (l) => l.cropSpinachD3Remedy,
    ),
    CropGuideEntry(
      id: 'onion',
      category: CropCategory.vegetables,
      waterNeed: WaterNeed.moderate,
      icon: Icons.radio_button_checked_rounded,
      accentColor: const Color(0xFFEC4899),
      cropPhotoAsset: 'assets/crops/onion.webp',
      scientificName: 'Allium cepa',
      botanicalFamily: 'Amaryllidaceae',
      lifeCycle: CropLifeCycle.biennial,
      harvestDaysRaw: '95–120',
      idealSoilPh: '6.0 – 7.0',
      salinityTolerance: SalinityTolerance.low,
      startPct: 40,
      stopPct: 65,
      optimalTempRangeC: '18°C – 28°C',
      optimalAirHumidityPct: '50% – 70%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '350 – 550 mm',
      effectiveRootDepthCm: '20 – 40 cm',
      maxRootDepthCm: 45,
      criticalDepletionPct: 30,
      tawMmPerM: 120,
      kyFactor: 1.10,
      irrigationEfficiencyPct: 85,
      stageInitialDays: 15,
      stageDevDays: 25,
      stageMidDays: 70,
      stageLateDays: 40,
      kcIni: 0.70,
      kcMid: 1.05,
      kcEnd: 0.75,
      initialMoisturePct: '45% – 70%',
      devMoisturePct: '45% – 65%',
      midMoisturePct: '40% – 65%',
      lateMoisturePct: '35% – 55%',
      d1Category: DiseaseRiskCategory.fungalBacterial,
      d2Category: DiseaseRiskCategory.overWatering,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/purple_blotch.webp',
      d2PhotoAsset: 'assets/diseases/anthracnose.webp',
      d3PhotoAsset: 'assets/diseases/fusarium_wilt.webp',
      nameBuilder: (l) => l.cropOnionName,
      bestTimeBuilder: (l) => l.cropOnionBestTime,
      seedlingBuilder: (l) => l.cropOnionSeedling,
      floweringBuilder: (l) => l.cropOnionFlowering,
      fruitingBuilder: (l) => l.cropOnionFruiting,
      methodBuilder: (l) => l.cropOnionMethod,
      textureBuilder: (l) => l.cropOnionTexture,
      soilBuilder: (l) => l.cropOnionSoil,
      mulchBuilder: (l) => l.cropOnionMulch,
      nutrientsBuilder: (l) => l.cropOnionNutrients,
      d1NameBuilder: (l) => l.cropOnionD1Name,
      d1SymptomsBuilder: (l) => l.cropOnionD1Symptoms,
      d1CauseBuilder: (l) => l.cropOnionD1Cause,
      d1RemedyBuilder: (l) => l.cropOnionD1Remedy,
      d2NameBuilder: (l) => l.cropOnionD2Name,
      d2SymptomsBuilder: (l) => l.cropOnionD2Symptoms,
      d2CauseBuilder: (l) => l.cropOnionD2Cause,
      d2RemedyBuilder: (l) => l.cropOnionD2Remedy,
      d3NameBuilder: (l) => l.cropOnionD3Name,
      d3SymptomsBuilder: (l) => l.cropOnionD3Symptoms,
      d3CauseBuilder: (l) => l.cropOnionD3Cause,
      d3RemedyBuilder: (l) => l.cropOnionD3Remedy,
    ),
    CropGuideEntry(
      id: 'banana',
      category: CropCategory.fruits,
      waterNeed: WaterNeed.high,
      icon: Icons.park_rounded,
      accentColor: const Color(0xFFEAB308),
      cropPhotoAsset: 'assets/crops/banana.webp',
      scientificName: 'Musa acuminata',
      botanicalFamily: 'Musaceae',
      lifeCycle: CropLifeCycle.perennial,
      harvestDaysRaw: '270–330',
      idealSoilPh: '5.5 – 7.0',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 60,
      stopPct: 85,
      optimalTempRangeC: '22°C – 32°C',
      optimalAirHumidityPct: '65% – 85%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '1200 – 2000 mm',
      effectiveRootDepthCm: '35 – 60 cm',
      maxRootDepthCm: 75,
      criticalDepletionPct: 35,
      tawMmPerM: 150,
      kyFactor: 1.25,
      irrigationEfficiencyPct: 90,
      stageInitialDays: 90,
      stageDevDays: 60,
      stageMidDays: 120,
      stageLateDays: 60,
      kcIni: 0.50,
      kcMid: 1.10,
      kcEnd: 1.00,
      initialMoisturePct: '60% – 85%',
      devMoisturePct: '60% – 85%',
      midMoisturePct: '60% – 85%',
      lateMoisturePct: '55% – 80%',
      d1Category: DiseaseRiskCategory.overWatering,
      d2Category: DiseaseRiskCategory.fungalBacterial,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/fusarium_wilt.webp',
      d2PhotoAsset: 'assets/diseases/sigatoka.webp',
      d3PhotoAsset: 'assets/diseases/root_knot.webp',
      nameBuilder: (l) => l.cropBananaName,
      bestTimeBuilder: (l) => l.cropBananaBestTime,
      seedlingBuilder: (l) => l.cropBananaSeedling,
      floweringBuilder: (l) => l.cropBananaFlowering,
      fruitingBuilder: (l) => l.cropBananaFruiting,
      methodBuilder: (l) => l.cropBananaMethod,
      textureBuilder: (l) => l.cropBananaTexture,
      soilBuilder: (l) => l.cropBananaSoil,
      mulchBuilder: (l) => l.cropBananaMulch,
      nutrientsBuilder: (l) => l.cropBananaNutrients,
      d1NameBuilder: (l) => l.cropBananaD1Name,
      d1SymptomsBuilder: (l) => l.cropBananaD1Symptoms,
      d1CauseBuilder: (l) => l.cropBananaD1Cause,
      d1RemedyBuilder: (l) => l.cropBananaD1Remedy,
      d2NameBuilder: (l) => l.cropBananaD2Name,
      d2SymptomsBuilder: (l) => l.cropBananaD2Symptoms,
      d2CauseBuilder: (l) => l.cropBananaD2Cause,
      d2RemedyBuilder: (l) => l.cropBananaD2Remedy,
      d3NameBuilder: (l) => l.cropBananaD3Name,
      d3SymptomsBuilder: (l) => l.cropBananaD3Symptoms,
      d3CauseBuilder: (l) => l.cropBananaD3Cause,
      d3RemedyBuilder: (l) => l.cropBananaD3Remedy,
    ),
    CropGuideEntry(
      id: 'papaya',
      category: CropCategory.fruits,
      waterNeed: WaterNeed.moderate,
      icon: Icons.forest_rounded,
      accentColor: const Color(0xFFF59E0B),
      cropPhotoAsset: 'assets/crops/papaya.webp',
      scientificName: 'Carica papaya',
      botanicalFamily: 'Caricaceae',
      lifeCycle: CropLifeCycle.perennial,
      harvestDaysRaw: '240–300',
      idealSoilPh: '6.0 – 6.8',
      salinityTolerance: SalinityTolerance.low,
      startPct: 45,
      stopPct: 70,
      optimalTempRangeC: '22°C – 33°C',
      optimalAirHumidityPct: '60% – 80%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '900 – 1400 mm',
      effectiveRootDepthCm: '40 – 65 cm',
      maxRootDepthCm: 75,
      criticalDepletionPct: 35,
      tawMmPerM: 140,
      kyFactor: 1.10,
      irrigationEfficiencyPct: 90,
      stageInitialDays: 60,
      stageDevDays: 60,
      stageMidDays: 120,
      stageLateDays: 60,
      kcIni: 0.50,
      kcMid: 1.00,
      kcEnd: 0.90,
      initialMoisturePct: '45% – 70%',
      devMoisturePct: '45% – 70%',
      midMoisturePct: '45% – 70%',
      lateMoisturePct: '40% – 65%',
      d1Category: DiseaseRiskCategory.overWatering,
      d2Category: DiseaseRiskCategory.fungalBacterial,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/phytophthora_rot.webp',
      d2PhotoAsset: 'assets/diseases/powdery_mildew.webp',
      d3PhotoAsset: 'assets/diseases/leaf_curl.webp',
      nameBuilder: (l) => l.cropPapayaName,
      bestTimeBuilder: (l) => l.cropPapayaBestTime,
      seedlingBuilder: (l) => l.cropPapayaSeedling,
      floweringBuilder: (l) => l.cropPapayaFlowering,
      fruitingBuilder: (l) => l.cropPapayaFruiting,
      methodBuilder: (l) => l.cropPapayaMethod,
      textureBuilder: (l) => l.cropPapayaTexture,
      soilBuilder: (l) => l.cropPapayaSoil,
      mulchBuilder: (l) => l.cropPapayaMulch,
      nutrientsBuilder: (l) => l.cropPapayaNutrients,
      d1NameBuilder: (l) => l.cropPapayaD1Name,
      d1SymptomsBuilder: (l) => l.cropPapayaD1Symptoms,
      d1CauseBuilder: (l) => l.cropPapayaD1Cause,
      d1RemedyBuilder: (l) => l.cropPapayaD1Remedy,
      d2NameBuilder: (l) => l.cropPapayaD2Name,
      d2SymptomsBuilder: (l) => l.cropPapayaD2Symptoms,
      d2CauseBuilder: (l) => l.cropPapayaD2Cause,
      d2RemedyBuilder: (l) => l.cropPapayaD2Remedy,
      d3NameBuilder: (l) => l.cropPapayaD3Name,
      d3SymptomsBuilder: (l) => l.cropPapayaD3Symptoms,
      d3CauseBuilder: (l) => l.cropPapayaD3Cause,
      d3RemedyBuilder: (l) => l.cropPapayaD3Remedy,
    ),
    CropGuideEntry(
      id: 'potato',
      category: CropCategory.vegetables,
      waterNeed: WaterNeed.high,
      icon: Icons.egg_alt_outlined,
      accentColor: const Color(0xFFD97706),
      cropPhotoAsset: 'assets/crops/potato.webp',
      scientificName: 'Solanum tuberosum',
      botanicalFamily: 'Solanaceae',
      lifeCycle: CropLifeCycle.annual,
      harvestDaysRaw: '90–120',
      idealSoilPh: '5.5 – 6.5',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 55,
      stopPct: 80,
      optimalTempRangeC: '15°C – 24°C',
      optimalAirHumidityPct: '60% – 80%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '500 – 700 mm',
      effectiveRootDepthCm: '30 – 50 cm',
      maxRootDepthCm: 60,
      criticalDepletionPct: 35,
      tawMmPerM: 140,
      kyFactor: 1.10,
      irrigationEfficiencyPct: 85,
      stageInitialDays: 25,
      stageDevDays: 30,
      stageMidDays: 45,
      stageLateDays: 30,
      kcIni: 0.50,
      kcMid: 1.15,
      kcEnd: 0.75,
      initialMoisturePct: '55% – 80%',
      devMoisturePct: '60% – 82%',
      midMoisturePct: '60% – 80%',
      lateMoisturePct: '40% – 60%',
      d1Category: DiseaseRiskCategory.fungalBacterial,
      d2Category: DiseaseRiskCategory.overWatering,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/late_blight.webp',
      d2PhotoAsset: 'assets/diseases/fusarium_wilt.webp',
      d3PhotoAsset: 'assets/diseases/root_knot.webp',
      nameBuilder: (l) => l.cropPotatoName,
      bestTimeBuilder: (l) => l.cropPotatoBestTime,
      seedlingBuilder: (l) => l.cropPotatoSeedling,
      floweringBuilder: (l) => l.cropPotatoFlowering,
      fruitingBuilder: (l) => l.cropPotatoFruiting,
      methodBuilder: (l) => l.cropPotatoMethod,
      textureBuilder: (l) => l.cropPotatoTexture,
      soilBuilder: (l) => l.cropPotatoSoil,
      mulchBuilder: (l) => l.cropPotatoMulch,
      nutrientsBuilder: (l) => l.cropPotatoNutrients,
      d1NameBuilder: (l) => l.cropPotatoD1Name,
      d1SymptomsBuilder: (l) => l.cropPotatoD1Symptoms,
      d1CauseBuilder: (l) => l.cropPotatoD1Cause,
      d1RemedyBuilder: (l) => l.cropPotatoD1Remedy,
      d2NameBuilder: (l) => l.cropPotatoD2Name,
      d2SymptomsBuilder: (l) => l.cropPotatoD2Symptoms,
      d2CauseBuilder: (l) => l.cropPotatoD2Cause,
      d2RemedyBuilder: (l) => l.cropPotatoD2Remedy,
      d3NameBuilder: (l) => l.cropPotatoD3Name,
      d3SymptomsBuilder: (l) => l.cropPotatoD3Symptoms,
      d3CauseBuilder: (l) => l.cropPotatoD3Cause,
      d3RemedyBuilder: (l) => l.cropPotatoD3Remedy,
    ),
    CropGuideEntry(
      id: 'cabbage',
      category: CropCategory.leafy,
      waterNeed: WaterNeed.high,
      icon: Icons.spa_rounded,
      accentColor: const Color(0xFF10B981),
      cropPhotoAsset: 'assets/crops/cabbage.webp',
      scientificName: 'Brassica oleracea var. capitata',
      botanicalFamily: 'Brassicaceae',
      lifeCycle: CropLifeCycle.biennial,
      harvestDaysRaw: '80–110',
      idealSoilPh: '6.0 – 7.0',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 55,
      stopPct: 80,
      optimalTempRangeC: '15°C – 24°C',
      optimalAirHumidityPct: '60% – 80%',
      sunlightHoursRaw: '6–7',
      seasonalWaterNeedMm: '380 – 500 mm',
      effectiveRootDepthCm: '30 – 45 cm',
      maxRootDepthCm: 50,
      criticalDepletionPct: 45,
      tawMmPerM: 140,
      kyFactor: 0.95,
      irrigationEfficiencyPct: 85,
      stageInitialDays: 30,
      stageDevDays: 35,
      stageMidDays: 40,
      stageLateDays: 15,
      kcIni: 0.70,
      kcMid: 1.05,
      kcEnd: 0.95,
      initialMoisturePct: '60% – 82%',
      devMoisturePct: '55% – 80%',
      midMoisturePct: '55% – 80%',
      lateMoisturePct: '50% – 75%',
      d1Category: DiseaseRiskCategory.fungalBacterial,
      d2Category: DiseaseRiskCategory.overWatering,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/black_rot.webp',
      d2PhotoAsset: 'assets/diseases/downy_mildew.webp',
      d3PhotoAsset: 'assets/diseases/damping_off.webp',
      nameBuilder: (l) => l.cropCabbageName,
      bestTimeBuilder: (l) => l.cropCabbageBestTime,
      seedlingBuilder: (l) => l.cropCabbageSeedling,
      floweringBuilder: (l) => l.cropCabbageFlowering,
      fruitingBuilder: (l) => l.cropCabbageFruiting,
      methodBuilder: (l) => l.cropCabbageMethod,
      textureBuilder: (l) => l.cropCabbageTexture,
      soilBuilder: (l) => l.cropCabbageSoil,
      mulchBuilder: (l) => l.cropCabbageMulch,
      nutrientsBuilder: (l) => l.cropCabbageNutrients,
      d1NameBuilder: (l) => l.cropCabbageD1Name,
      d1SymptomsBuilder: (l) => l.cropCabbageD1Symptoms,
      d1CauseBuilder: (l) => l.cropCabbageD1Cause,
      d1RemedyBuilder: (l) => l.cropCabbageD1Remedy,
      d2NameBuilder: (l) => l.cropCabbageD2Name,
      d2SymptomsBuilder: (l) => l.cropCabbageD2Symptoms,
      d2CauseBuilder: (l) => l.cropCabbageD2Cause,
      d2RemedyBuilder: (l) => l.cropCabbageD2Remedy,
      d3NameBuilder: (l) => l.cropCabbageD3Name,
      d3SymptomsBuilder: (l) => l.cropCabbageD3Symptoms,
      d3CauseBuilder: (l) => l.cropCabbageD3Cause,
      d3RemedyBuilder: (l) => l.cropCabbageD3Remedy,
    ),
    CropGuideEntry(
      id: 'cauliflower',
      category: CropCategory.vegetables,
      waterNeed: WaterNeed.moderate,
      icon: Icons.filter_vintage_rounded,
      accentColor: const Color(0xFF06B6D4),
      cropPhotoAsset: 'assets/crops/cauliflower.webp',
      scientificName: 'Brassica oleracea var. botrytis',
      botanicalFamily: 'Brassicaceae',
      lifeCycle: CropLifeCycle.annual,
      harvestDaysRaw: '75–100',
      idealSoilPh: '6.0 – 7.0',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 50,
      stopPct: 75,
      optimalTempRangeC: '15°C – 22°C',
      optimalAirHumidityPct: '60% – 78%',
      sunlightHoursRaw: '6–7',
      seasonalWaterNeedMm: '380 – 500 mm',
      effectiveRootDepthCm: '30 – 45 cm',
      maxRootDepthCm: 55,
      criticalDepletionPct: 45,
      tawMmPerM: 140,
      kyFactor: 1.00,
      irrigationEfficiencyPct: 85,
      stageInitialDays: 30,
      stageDevDays: 35,
      stageMidDays: 35,
      stageLateDays: 15,
      kcIni: 0.70,
      kcMid: 1.05,
      kcEnd: 0.95,
      initialMoisturePct: '55% – 78%',
      devMoisturePct: '50% – 75%',
      midMoisturePct: '55% – 78%',
      lateMoisturePct: '45% – 70%',
      d1Category: DiseaseRiskCategory.fungalBacterial,
      d2Category: DiseaseRiskCategory.overWatering,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/black_rot.webp',
      d2PhotoAsset: 'assets/diseases/downy_mildew.webp',
      d3PhotoAsset: 'assets/diseases/fusarium_wilt.webp',
      nameBuilder: (l) => l.cropCauliflowerName,
      bestTimeBuilder: (l) => l.cropCauliflowerBestTime,
      seedlingBuilder: (l) => l.cropCauliflowerSeedling,
      floweringBuilder: (l) => l.cropCauliflowerFlowering,
      fruitingBuilder: (l) => l.cropCauliflowerFruiting,
      methodBuilder: (l) => l.cropCauliflowerMethod,
      textureBuilder: (l) => l.cropCauliflowerTexture,
      soilBuilder: (l) => l.cropCauliflowerSoil,
      mulchBuilder: (l) => l.cropCauliflowerMulch,
      nutrientsBuilder: (l) => l.cropCauliflowerNutrients,
      d1NameBuilder: (l) => l.cropCauliflowerD1Name,
      d1SymptomsBuilder: (l) => l.cropCauliflowerD1Symptoms,
      d1CauseBuilder: (l) => l.cropCauliflowerD1Cause,
      d1RemedyBuilder: (l) => l.cropCauliflowerD1Remedy,
      d2NameBuilder: (l) => l.cropCauliflowerD2Name,
      d2SymptomsBuilder: (l) => l.cropCauliflowerD2Symptoms,
      d2CauseBuilder: (l) => l.cropCauliflowerD2Cause,
      d2RemedyBuilder: (l) => l.cropCauliflowerD2Remedy,
      d3NameBuilder: (l) => l.cropCauliflowerD3Name,
      d3SymptomsBuilder: (l) => l.cropCauliflowerD3Symptoms,
      d3CauseBuilder: (l) => l.cropCauliflowerD3Cause,
      d3RemedyBuilder: (l) => l.cropCauliflowerD3Remedy,
    ),
    CropGuideEntry(
      id: 'carrot',
      category: CropCategory.vegetables,
      waterNeed: WaterNeed.moderate,
      icon: Icons.grain_rounded,
      accentColor: const Color(0xFFF97316),
      cropPhotoAsset: 'assets/crops/carrot.webp',
      scientificName: 'Daucus carota',
      botanicalFamily: 'Apiaceae',
      lifeCycle: CropLifeCycle.biennial,
      harvestDaysRaw: '70–90',
      idealSoilPh: '6.0 – 6.8',
      salinityTolerance: SalinityTolerance.low,
      startPct: 45,
      stopPct: 70,
      optimalTempRangeC: '16°C – 25°C',
      optimalAirHumidityPct: '55% – 75%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '400 – 550 mm',
      effectiveRootDepthCm: '25 – 45 cm',
      maxRootDepthCm: 60,
      criticalDepletionPct: 35,
      tawMmPerM: 130,
      kyFactor: 1.00,
      irrigationEfficiencyPct: 85,
      stageInitialDays: 25,
      stageDevDays: 35,
      stageMidDays: 40,
      stageLateDays: 20,
      kcIni: 0.70,
      kcMid: 1.05,
      kcEnd: 0.95,
      initialMoisturePct: '50% – 75%',
      devMoisturePct: '45% – 70%',
      midMoisturePct: '45% – 70%',
      lateMoisturePct: '40% – 65%',
      d1Category: DiseaseRiskCategory.fungalBacterial,
      d2Category: DiseaseRiskCategory.overWatering,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/powdery_mildew.webp',
      d2PhotoAsset: 'assets/diseases/root_knot.webp',
      d3PhotoAsset: 'assets/diseases/early_blight.webp',
      nameBuilder: (l) => l.cropCarrotName,
      bestTimeBuilder: (l) => l.cropCarrotBestTime,
      seedlingBuilder: (l) => l.cropCarrotSeedling,
      floweringBuilder: (l) => l.cropCarrotFlowering,
      fruitingBuilder: (l) => l.cropCarrotFruiting,
      methodBuilder: (l) => l.cropCarrotMethod,
      textureBuilder: (l) => l.cropCarrotTexture,
      soilBuilder: (l) => l.cropCarrotSoil,
      mulchBuilder: (l) => l.cropCarrotMulch,
      nutrientsBuilder: (l) => l.cropCarrotNutrients,
      d1NameBuilder: (l) => l.cropCarrotD1Name,
      d1SymptomsBuilder: (l) => l.cropCarrotD1Symptoms,
      d1CauseBuilder: (l) => l.cropCarrotD1Cause,
      d1RemedyBuilder: (l) => l.cropCarrotD1Remedy,
      d2NameBuilder: (l) => l.cropCarrotD2Name,
      d2SymptomsBuilder: (l) => l.cropCarrotD2Symptoms,
      d2CauseBuilder: (l) => l.cropCarrotD2Cause,
      d2RemedyBuilder: (l) => l.cropCarrotD2Remedy,
      d3NameBuilder: (l) => l.cropCarrotD3Name,
      d3SymptomsBuilder: (l) => l.cropCarrotD3Symptoms,
      d3CauseBuilder: (l) => l.cropCarrotD3Cause,
      d3RemedyBuilder: (l) => l.cropCarrotD3Remedy,
    ),
    CropGuideEntry(
      id: 'sugarcane',
      category: CropCategory.fieldCrops,
      waterNeed: WaterNeed.high,
      icon: Icons.grass_rounded,
      accentColor: const Color(0xFF16A34A),
      cropPhotoAsset: 'assets/crops/sugarcane.webp',
      scientificName: 'Saccharum officinarum',
      botanicalFamily: 'Poaceae',
      lifeCycle: CropLifeCycle.perennial,
      harvestDaysRaw: '300–365',
      idealSoilPh: '6.0 – 7.5',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 55,
      stopPct: 85,
      optimalTempRangeC: '24°C – 35°C',
      optimalAirHumidityPct: '60% – 80%',
      sunlightHoursRaw: '7–9',
      seasonalWaterNeedMm: '1500 – 2500 mm',
      effectiveRootDepthCm: '50 – 90 cm',
      maxRootDepthCm: 140,
      criticalDepletionPct: 65,
      tawMmPerM: 160,
      kyFactor: 1.20,
      irrigationEfficiencyPct: 85,
      stageInitialDays: 45,
      stageDevDays: 75,
      stageMidDays: 160,
      stageLateDays: 85,
      kcIni: 0.40,
      kcMid: 1.25,
      kcEnd: 0.75,
      initialMoisturePct: '55% – 80%',
      devMoisturePct: '60% – 85%',
      midMoisturePct: '60% – 85%',
      lateMoisturePct: '40% – 60%',
      d1Category: DiseaseRiskCategory.overWatering,
      d2Category: DiseaseRiskCategory.fungalBacterial,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/anthracnose.webp',
      d2PhotoAsset: 'assets/diseases/fusarium_wilt.webp',
      d3PhotoAsset: 'assets/diseases/root_knot.webp',
      nameBuilder: (l) => l.cropSugarcaneName,
      bestTimeBuilder: (l) => l.cropSugarcaneBestTime,
      seedlingBuilder: (l) => l.cropSugarcaneSeedling,
      floweringBuilder: (l) => l.cropSugarcaneFlowering,
      fruitingBuilder: (l) => l.cropSugarcaneFruiting,
      methodBuilder: (l) => l.cropSugarcaneMethod,
      textureBuilder: (l) => l.cropSugarcaneTexture,
      soilBuilder: (l) => l.cropSugarcaneSoil,
      mulchBuilder: (l) => l.cropSugarcaneMulch,
      nutrientsBuilder: (l) => l.cropSugarcaneNutrients,
      d1NameBuilder: (l) => l.cropSugarcaneD1Name,
      d1SymptomsBuilder: (l) => l.cropSugarcaneD1Symptoms,
      d1CauseBuilder: (l) => l.cropSugarcaneD1Cause,
      d1RemedyBuilder: (l) => l.cropSugarcaneD1Remedy,
      d2NameBuilder: (l) => l.cropSugarcaneD2Name,
      d2SymptomsBuilder: (l) => l.cropSugarcaneD2Symptoms,
      d2CauseBuilder: (l) => l.cropSugarcaneD2Cause,
      d2RemedyBuilder: (l) => l.cropSugarcaneD2Remedy,
      d3NameBuilder: (l) => l.cropSugarcaneD3Name,
      d3SymptomsBuilder: (l) => l.cropSugarcaneD3Symptoms,
      d3CauseBuilder: (l) => l.cropSugarcaneD3Cause,
      d3RemedyBuilder: (l) => l.cropSugarcaneD3Remedy,
    ),
    CropGuideEntry(
      id: 'maize',
      category: CropCategory.fieldCrops,
      waterNeed: WaterNeed.moderate,
      icon: Icons.bakery_dining_outlined,
      accentColor: const Color(0xFFEAB308),
      cropPhotoAsset: 'assets/crops/maize.webp',
      scientificName: 'Zea mays',
      botanicalFamily: 'Poaceae',
      lifeCycle: CropLifeCycle.annual,
      harvestDaysRaw: '95–120',
      idealSoilPh: '5.8 – 7.2',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: 45,
      stopPct: 75,
      optimalTempRangeC: '20°C – 32°C',
      optimalAirHumidityPct: '50% – 75%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '500 – 800 mm',
      effectiveRootDepthCm: '40 – 80 cm',
      maxRootDepthCm: 120,
      criticalDepletionPct: 55,
      tawMmPerM: 150,
      kyFactor: 1.25,
      irrigationEfficiencyPct: 85,
      stageInitialDays: 25,
      stageDevDays: 35,
      stageMidDays: 40,
      stageLateDays: 25,
      kcIni: 0.30,
      kcMid: 1.20,
      kcEnd: 0.60,
      initialMoisturePct: '45% – 72%',
      devMoisturePct: '50% – 75%',
      midMoisturePct: '55% – 78%',
      lateMoisturePct: '40% – 62%',
      d1Category: DiseaseRiskCategory.fungalBacterial,
      d2Category: DiseaseRiskCategory.overWatering,
      d3Category: DiseaseRiskCategory.irregularMoisture,
      d1PhotoAsset: 'assets/diseases/maize_blight.webp',
      d2PhotoAsset: 'assets/diseases/downy_mildew.webp',
      d3PhotoAsset: 'assets/diseases/root_knot.webp',
      nameBuilder: (l) => l.cropMaizeName,
      bestTimeBuilder: (l) => l.cropMaizeBestTime,
      seedlingBuilder: (l) => l.cropMaizeSeedling,
      floweringBuilder: (l) => l.cropMaizeFlowering,
      fruitingBuilder: (l) => l.cropMaizeFruiting,
      methodBuilder: (l) => l.cropMaizeMethod,
      textureBuilder: (l) => l.cropMaizeTexture,
      soilBuilder: (l) => l.cropMaizeSoil,
      mulchBuilder: (l) => l.cropMaizeMulch,
      nutrientsBuilder: (l) => l.cropMaizeNutrients,
      d1NameBuilder: (l) => l.cropMaizeD1Name,
      d1SymptomsBuilder: (l) => l.cropMaizeD1Symptoms,
      d1CauseBuilder: (l) => l.cropMaizeD1Cause,
      d1RemedyBuilder: (l) => l.cropMaizeD1Remedy,
      d2NameBuilder: (l) => l.cropMaizeD2Name,
      d2SymptomsBuilder: (l) => l.cropMaizeD2Symptoms,
      d2CauseBuilder: (l) => l.cropMaizeD2Cause,
      d2RemedyBuilder: (l) => l.cropMaizeD2Remedy,
      d3NameBuilder: (l) => l.cropMaizeD3Name,
      d3SymptomsBuilder: (l) => l.cropMaizeD3Symptoms,
      d3CauseBuilder: (l) => l.cropMaizeD3Cause,
      d3RemedyBuilder: (l) => l.cropMaizeD3Remedy,
    ),
  ];

  static List<CropGuideEntry> get allCrops => builtInCrops;
}

/// Farmer-created custom crop persisted locally in [SettingsRepository].
@immutable
class CustomCropInput {
  const CustomCropInput({
    required this.id,
    required this.name,
    required this.category,
    required this.startPct,
    required this.stopPct,
    this.notes = '',
    this.createdAtMillis = 0,
  });

  final String id;
  final String name;
  final CropCategory category;
  final int startPct;
  final int stopPct;
  final String notes;
  final int createdAtMillis;

  factory CustomCropInput.fromJson(Map<String, dynamic> json) {
    final catName = (json['category'] as String? ?? 'vegetables').trim();
    final cat = CropCategory.values.firstWhere(
      (c) => c.name == catName,
      orElse: () => CropCategory.vegetables,
    );
    final rawStart = (json['startPct'] as num?)?.toInt() ?? 45;
    final start = rawStart.clamp(5, 90);
    final rawStop = (json['stopPct'] as num?)?.toInt() ?? 75;
    final stop = rawStop.clamp(start + 5, 98);
    return CustomCropInput(
      id: (json['id'] as String? ?? '').trim(),
      name: (json['name'] as String? ?? 'Custom Crop').trim(),
      category: cat,
      startPct: start,
      stopPct: stop,
      notes: (json['notes'] as String? ?? '').trim(),
      createdAtMillis: (json['createdAtMillis'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name.trim(),
        'category': category.name,
        'startPct': startPct,
        'stopPct': stopPct,
        'notes': notes.trim(),
        'createdAtMillis': createdAtMillis,
      };

  CustomCropInput copyWith({
    String? id,
    String? name,
    CropCategory? category,
    int? startPct,
    int? stopPct,
    String? notes,
    int? createdAtMillis,
  }) {
    return CustomCropInput(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      startPct: startPct ?? this.startPct,
      stopPct: stopPct ?? this.stopPct,
      notes: notes ?? this.notes,
      createdAtMillis: createdAtMillis ?? this.createdAtMillis,
    );
  }

  /// Validates manual inputs (hysteresis stop >= start + 5).
  String? validate(AppLocalizations? l10n) {
    if (name.trim().isEmpty) {
      return l10n?.customCropNameRequired ?? 'Enter a crop name.';
    }
    if (startPct < 5 || startPct > 90) {
      return l10n?.errSoilStartRange ??
          'Soil start moisture must be between 5% and 90%.';
    }
    if (stopPct < 10 || stopPct > 98) {
      return l10n?.errSoilStopRange ??
          'Soil stop moisture must be between 10% and 98%.';
    }
    if (stopPct < startPct + 5) {
      return l10n?.customCropHysteresisErr ??
          'Stop % must be at least 5% higher than Start % to prevent pump chatter.';
    }
    return null;
  }

  CropGuideEntry toCropGuideEntry() {
    final trimmedName = name.trim();
    final trimmedNotes = notes.trim();
    final band = '$startPct% – $stopPct%';
    final accent = switch (category) {
      CropCategory.vegetables => const Color(0xFF10B981),
      CropCategory.leafy => const Color(0xFF22C55E),
      CropCategory.fruits => const Color(0xFFF59E0B),
      CropCategory.fieldCrops => const Color(0xFF38BDF8),
    };
    final icon = switch (category) {
      CropCategory.vegetables => Icons.eco_rounded,
      CropCategory.leafy => Icons.spa_rounded,
      CropCategory.fruits => Icons.forest_rounded,
      CropCategory.fieldCrops => Icons.grass_rounded,
    };

    return CropGuideEntry(
      id: id,
      category: category,
      waterNeed: stopPct >= 75 ? WaterNeed.high : WaterNeed.moderate,
      icon: icon,
      accentColor: accent,
      cropPhotoAsset: '',
      scientificName: '',
      botanicalFamily: 'Custom Crop',
      lifeCycle: CropLifeCycle.annual,
      harvestDaysRaw: '60–120',
      idealSoilPh: '6.0 – 7.0',
      salinityTolerance: SalinityTolerance.moderate,
      startPct: startPct,
      stopPct: stopPct,
      optimalTempRangeC: '18°C – 32°C',
      optimalAirHumidityPct: '50% – 75%',
      sunlightHoursRaw: '6–8',
      seasonalWaterNeedMm: '400 – 700 mm',
      effectiveRootDepthCm: '25 – 50 cm',
      maxRootDepthCm: 65,
      criticalDepletionPct: 40,
      tawMmPerM: 140,
      kyFactor: 1.05,
      irrigationEfficiencyPct: 85,
      stageInitialDays: 25,
      stageDevDays: 35,
      stageMidDays: 40,
      stageLateDays: 20,
      kcIni: 0.55,
      kcMid: 1.05,
      kcEnd: 0.80,
      initialMoisturePct: band,
      devMoisturePct: band,
      midMoisturePct: band,
      lateMoisturePct: band,
      d1Category: DiseaseRiskCategory.overWatering,
      d2Category: DiseaseRiskCategory.irregularMoisture,
      d3Category: DiseaseRiskCategory.fungalBacterial,
      d1PhotoAsset: 'assets/diseases/fusarium_wilt.webp',
      d2PhotoAsset: 'assets/diseases/blossom_end_rot.webp',
      d3PhotoAsset: 'assets/diseases/powdery_mildew.webp',
      isCustom: true,
      customNotes: trimmedNotes,
      nameBuilder: (_) => trimmedName,
      bestTimeBuilder: (l) => l.customCropDefaultBestTime,
      seedlingBuilder: (_) =>
          trimmedNotes.isNotEmpty ? trimmedNotes : '$band ($trimmedName)',
      floweringBuilder: (l) => l.customCropDefaultFlowering(band),
      fruitingBuilder: (l) => l.customCropDefaultFruiting(band),
      methodBuilder: (l) => l.customCropDefaultMethod,
      textureBuilder: (l) => l.customCropDefaultTexture,
      soilBuilder: (l) => trimmedNotes.isNotEmpty ? trimmedNotes : l.customCropDefaultSoil,
      mulchBuilder: (l) => l.customCropDefaultMulch,
      nutrientsBuilder: (l) => l.customCropDefaultNutrients,
      d1NameBuilder: (l) => l.customCropD1Name,
      d1SymptomsBuilder: (l) => l.customCropD1Symptoms,
      d1CauseBuilder: (l) => l.customCropD1Cause(stopPct),
      d1RemedyBuilder: (l) => l.customCropD1Remedy(startPct, stopPct),
      d2NameBuilder: (l) => l.customCropD2Name,
      d2SymptomsBuilder: (l) => l.customCropD2Symptoms,
      d2CauseBuilder: (l) => l.customCropD2Cause(startPct),
      d2RemedyBuilder: (l) => l.customCropD2Remedy(startPct, stopPct),
      d3NameBuilder: (l) => l.customCropD3Name,
      d3SymptomsBuilder: (l) => l.customCropD3Symptoms,
      d3CauseBuilder: (l) => l.customCropD3Cause,
      d3RemedyBuilder: (l) => l.customCropD3Remedy,
    );
  }
}
