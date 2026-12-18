import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/theme.dart';
import '../../core/models/crop_guide.dart';
import '../../core/models/weather_models.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';
import '../widgets/custom_crop_form_sheet.dart';

/// Full-screen Crop Detail page presenting:
/// 1. Botanical 180dp hero photo & Trefle taxonomy banner
/// 2. One-tap controller threshold sync
/// 3. OpenPlantbook environment grid + FAO CROPWAT TAW/RAW/Ky/Zr parameters
/// 4. 4-stage CROPWAT irrigation table & interactive Field Runtime Calculator
/// 5. 3 color-coded disease cards with zoomable 72x72 symptom photos
/// 6. Expandable Online Live Advisory & Extended Agronomy panel
class CropDetailScreen extends StatefulWidget {
  const CropDetailScreen({
    super.key,
    required this.crop,
  });

  final CropGuideEntry crop;

  @override
  State<CropDetailScreen> createState() => _CropDetailScreenState();
}

class _CropDetailScreenState extends State<CropDetailScreen> {
  final TextEditingController _areaController = TextEditingController(text: '100');
  final TextEditingController _flowController = TextEditingController(text: '20');
  double _offlineEt0 = 5.0;
  OnlineCropAdvisory? _advisory;
  bool _loadingAdvisory = false;
  bool _applyingThresholds = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final c = context.read<GreenhouseController>();
      final cached = c.cachedAdvisoryFor(widget.crop.id);
      if (cached != null) {
        setState(() => _advisory = cached);
      } else if (c.isInternetOnline) {
        _loadAdvisory(forceRefresh: false);
      }
    });
  }

  @override
  void dispose() {
    _areaController.dispose();
    _flowController.dispose();
    super.dispose();
  }

  Future<void> _loadAdvisory({bool forceRefresh = false}) async {
    if (_loadingAdvisory) return;
    setState(() => _loadingAdvisory = true);
    try {
      final result = await context
          .read<GreenhouseController>()
          .loadOrFetchAdvisory(widget.crop, forceRefresh: forceRefresh);
      if (mounted) {
        setState(() => _advisory = result);
      }
    } finally {
      if (mounted) {
        setState(() => _loadingAdvisory = false);
      }
    }
  }

  Future<void> _applyCropThresholds(
    BuildContext context,
    AppLocalizations l10n,
    CropGuideEntry crop,
  ) async {
    if (_applyingThresholds) return;
    setState(() => _applyingThresholds = true);
    final controller = context.read<GreenhouseController>();
    final cropName = crop.name(l10n);
    String? err;
    try {
      err = await controller.applyCropMoistureRange(
        startPct: crop.startPct,
        stopPct: crop.stopPct,
        l10n: l10n,
      );
    } finally {
      if (mounted) {
        setState(() => _applyingThresholds = false);
      }
    }
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final tokens = AgroThemeTokens.of(context);
    messenger.hideCurrentSnackBar();
    final isSavedOnly = err == l10n.savedLocallyNote;
    messenger.showSnackBar(
      SnackBar(
        backgroundColor: (err != null && !isSavedOnly)
            ? tokens.dangerDim
            : tokens.emeraldDim,
        content: Text(
          err == null || isSavedOnly
              ? l10n.cropThresholdsApplied(
                  cropName,
                  crop.startPct,
                  crop.stopPct,
                )
              : err,
          style: TextStyle(
            color: tokens.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  void _openDiseasePhotoZoom(
    BuildContext context,
    CropDiseaseInfo disease,
  ) {
    final tokens = AgroThemeTokens.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogCtx) => Dialog(
        backgroundColor: tokens.surface,
        insetPadding: const EdgeInsets.all(18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      disease.name,
                      style: TextStyle(
                        color: tokens.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(dialogCtx).pop(),
                  ),
                ],
              ),
            ),
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(18),
              ),
              child: SizedBox(
                height: 260,
                width: double.infinity,
                child: InteractiveViewer(
                  minScale: 1.0,
                  maxScale: 4.0,
                  child: Image.asset(
                    disease.photoAsset,
                    fit: BoxFit.contain,
                    errorBuilder: (ctx, err, stack) => Center(
                      child: Icon(
                        Icons.broken_image_outlined,
                        color: tokens.textMuted,
                        size: 48,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final isLight = Theme.of(context).brightness == Brightness.light;
    final controller = context.read<GreenhouseController>();
    final customMatch = widget.crop.isCustom
        ? controller.customCrops.where((c) => c.id == widget.crop.id).firstOrNull
        : null;
    final crop = customMatch?.toCropGuideEntry() ?? widget.crop;
    final cropName = crop.name(l10n);
    final pillAccent = isLight
        ? Color.lerp(crop.accentColor, tokens.textPrimary, 0.30)!
        : crop.accentColor;

    final liveWeather = context.select<GreenhouseController, WeatherForecastSnapshot?>(
      (c) => c.weatherForecast,
    );
    final isOnline = context.select<GreenhouseController, bool>(
      (c) => c.isInternetOnline,
    );
    final cachedAdvisory = context.select<GreenhouseController, OnlineCropAdvisory?>(
      (c) => c.cachedAdvisoryFor(crop.id),
    );
    final effectiveEt0 = liveWeather?.todayEt0Mm ?? _offlineEt0;
    final stages = crop.cropwatStages(l10n, referenceEt0Mm: effectiveEt0);
    final diseases = crop.diseases(l10n);

    final parsedArea = double.tryParse(_areaController.text.trim());
    final parsedFlow = double.tryParse(_flowController.text.trim());
    final plotArea =
        (parsedArea != null && parsedArea.isFinite && parsedArea > 0)
            ? parsedArea
            : 100.0;
    final pumpFlow =
        (parsedFlow != null && parsedFlow.isFinite && parsedFlow > 0)
            ? parsedFlow
            : 20.0;
    final waterCalc = crop.calculateFieldWaterSchedule(
      plotAreaSqm: plotArea,
      et0MmPerDay: effectiveEt0,
      pumpFlowLpm: pumpFlow,
    );

    final advisory = _advisory ?? cachedAdvisory;

    return Scaffold(
      backgroundColor: tokens.canvas,
      appBar: AppBar(
        backgroundColor: tokens.surface,
        elevation: 0,
        titleSpacing: 4,
        title: Text(
          cropName,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: tokens.textPrimary,
            fontWeight: FontWeight.w800,
            fontSize: 19,
          ),
        ),
        actions: [
          if (crop.isCustom && customMatch != null) ...[
            IconButton(
              onPressed: () async {
                final updated = await CustomCropFormSheet.show(
                  context,
                  controller,
                  existing: customMatch,
                );
                if (updated && mounted) {
                  setState(() {});
                }
              },
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              onPressed: () async {
                await controller.deleteCustomCrop(crop.id);
                if (context.mounted) {
                  Navigator.of(context).pop();
                }
              },
              icon: Icon(Icons.delete_outline_rounded, color: tokens.danger),
            ),
          ],
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 145),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: crop.accentColor.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: crop.accentColor.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Text(
                    crop.categoryLabel(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: pillAccent,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
          children: [
            // Card 1: 180dp Hero Photo Banner + Botanical Taxonomy
            _HeroPhotoBanner(crop: crop, l10n: l10n),

            const SizedBox(height: 16),

            // Card 2: One-Tap Controller Sync Card
            _SectionCard(
              title: l10n.detailAutoApplyTitle,
              icon: Icons.tune_rounded,
              accentColor: tokens.emerald,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _MoistureStatBox(
                            label: l10n.detailCriticalDryLabel,
                            value: '${crop.startPct}%',
                            color: tokens.amber,
                            icon: Icons.warning_amber_rounded,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _MoistureStatBox(
                            label: l10n.detailStopTargetLabel,
                            value: '${crop.stopPct}%',
                            color: tokens.emerald,
                            icon: Icons.check_circle_outline_rounded,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    key: const Key('apply_crop_detail_btn'),
                    onPressed: _applyingThresholds
                        ? null
                        : () => _applyCropThresholds(context, l10n, crop),
                    style: FilledButton.styleFrom(
                      backgroundColor: tokens.emerald,
                      foregroundColor: tokens.onEmerald,
                      minimumSize: const Size.fromHeight(52),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: _applyingThresholds
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: tokens.onEmerald,
                            ),
                          )
                        : const Icon(Icons.bolt_rounded, size: 22),
                    label: Text(
                      l10n.applyToControllerBtn,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  if (crop.customNotes.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: tokens.surfaceRaised,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: tokens.border),
                      ),
                      child: Text(
                        crop.customNotes,
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.4,
                          color: tokens.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Card 3: Environment & Soil Probe Guide + FAO CROPWAT Parameters
            _SectionCard(
              title: l10n.detailEnvSoilTitle,
              icon: Icons.sensors_rounded,
              accentColor: tokens.waterBlue,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _MetricGridRow(
                    left: _MetricGridTile(
                      icon: Icons.water_drop_rounded,
                      color: tokens.emerald,
                      label: l10n.detailMoistureTargetMetric,
                      value: '${crop.startPct}% – ${crop.stopPct}%',
                    ),
                    right: _MetricGridTile(
                      icon: Icons.straighten_rounded,
                      color: tokens.waterBlue,
                      label: l10n.detailProbeDepthMetric,
                      value: crop.effectiveRootDepthCm,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _MetricGridRow(
                    left: _MetricGridTile(
                      icon: Icons.thermostat_rounded,
                      color: tokens.amber,
                      label: l10n.detailTempRangeMetric,
                      value: crop.optimalTempRangeC,
                    ),
                    right: _MetricGridTile(
                      icon: Icons.air_rounded,
                      color: tokens.waterBlue,
                      label: l10n.detailAirHumidityMetric,
                      value: crop.optimalAirHumidityPct,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _MetricGridRow(
                    left: _MetricGridTile(
                      icon: Icons.science_outlined,
                      color: tokens.purple,
                      label: l10n.detailIdealPhMetric,
                      value: crop.idealSoilPh,
                    ),
                    right: _MetricGridTile(
                      icon: Icons.terrain_rounded,
                      color: tokens.emerald,
                      label: l10n.detailTextureSalinityMetric,
                      value:
                          '${crop.soilTexture(l10n)} · ${crop.salinityToleranceLabel(l10n)}',
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.cropwatParamsTitle,
                    style: TextStyle(
                      color: tokens.emerald,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _MetricGridRow(
                    left: _MetricGridTile(
                      icon: Icons.water_rounded,
                      color: tokens.waterBlue,
                      label: l10n.cropwatTawLabel,
                      value: '${crop.tawMmPerM} mm/m',
                    ),
                    right: _MetricGridTile(
                      icon: Icons.opacity_outlined,
                      color: tokens.emerald,
                      label: l10n.cropwatRawLabel,
                      value: '${crop.rawMm} mm',
                    ),
                  ),
                  const SizedBox(height: 10),
                  _MetricGridRow(
                    left: _MetricGridTile(
                      icon: Icons.trending_up_rounded,
                      color: tokens.amber,
                      label: l10n.cropwatKyLabel,
                      value: crop.kyFactor.toStringAsFixed(2),
                    ),
                    right: _MetricGridTile(
                      icon: Icons.height_rounded,
                      color: tokens.waterBlue,
                      label:
                          '${l10n.cropwatMaxRootLabel} · ${l10n.cropwatEffLabel}',
                      value:
                          '${crop.maxRootDepthCm} cm · ${crop.irrigationEfficiencyPct}%',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Divider(
                    height: 1,
                    color: tokens.border.withValues(alpha: 0.6),
                  ),
                  const SizedBox(height: 6),
                  _LabeledDetailRow(
                    icon: Icons.light_mode_outlined,
                    iconColor: tokens.amber,
                    label: l10n.detailSunlightMetric,
                    value: crop.sunlightHours(l10n),
                  ),
                  const _RowDivider(),
                  _LabeledDetailRow(
                    icon: Icons.landscape_rounded,
                    iconColor: tokens.amber,
                    label: l10n.detailSoilDrainageLabel,
                    value: crop.soilDrainage(l10n),
                  ),
                  const _RowDivider(),
                  _LabeledDetailRow(
                    icon: Icons.layers_rounded,
                    iconColor: tokens.emerald,
                    label: l10n.detailMulchLabel,
                    value: crop.mulchingTip(l10n),
                  ),
                  const _RowDivider(),
                  _LabeledDetailRow(
                    icon: Icons.eco_outlined,
                    iconColor: tokens.waterBlue,
                    label: l10n.detailNutrientsLabel,
                    value: crop.nutrientCare(l10n),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Card 4: FAO CROPWAT 4-Stage Table + Field Runtime Calculator
            _SectionCard(
              title: l10n.detailFaoScheduleTitle,
              icon: Icons.schedule_rounded,
              accentColor: tokens.emerald,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _MetricGridTile(
                            icon: Icons.waves_rounded,
                            color: tokens.waterBlue,
                            label: l10n.detailSeasonalWaterLabel,
                            value: crop.seasonalWaterNeedMm,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _MetricGridTile(
                            icon: Icons.speed_rounded,
                            color: tokens.amber,
                            label: l10n.detailDepletionFactorLabel,
                            value: l10n.depletionTriggerValue(
                              crop.criticalDepletionPct,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  _LabeledDetailRow(
                    icon: Icons.wb_sunny_outlined,
                    iconColor: tokens.amber,
                    label: l10n.detailBestTimeLabel,
                    value: crop.bestTime(l10n),
                  ),
                  const SizedBox(height: 10),
                  for (var i = 0; i < stages.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    _FaoStageCard(
                      stepNumber: i + 1,
                      schedule: stages[i],
                      l10n: l10n,
                    ),
                  ],
                  const SizedBox(height: 16),
                  _FieldWaterCalculatorPanel(
                    key: const Key('water_calculator_card'),
                    l10n: l10n,
                    areaController: _areaController,
                    flowController: _flowController,
                    liveEt0: liveWeather?.todayEt0Mm,
                    selectedOfflineEt0: _offlineEt0,
                    calculation: waterCalc,
                    onInputChanged: () => setState(() {}),
                    onSelectOfflineEt0: (val) =>
                        setState(() => _offlineEt0 = val),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Card 5: 3 Disease Cards with Tappable Zoomable 72x72 Photos
            _SectionCard(
              title: l10n.detailDiseasesTitle,
              icon: Icons.healing_rounded,
              accentColor: tokens.amber,
              child: Column(
                children: [
                  for (var i = 0; i < diseases.length; i++) ...[
                    if (i > 0) const SizedBox(height: 12),
                    _DiseaseSubCard(
                      cropId: crop.id,
                      index: i,
                      disease: diseases[i],
                      l10n: l10n,
                      onPhotoTap: () =>
                          _openDiseasePhotoZoom(context, diseases[i]),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Card 6: Online Live Advisory & Extended Agronomy (Expandable + Cached)
            _OnlineAdvisoryCard(
              key: const Key('online_advisory_tile'),
              l10n: l10n,
              isOnline: isOnline,
              isLoading: _loadingAdvisory,
              advisory: advisory,
              onRefresh: () => _loadAdvisory(forceRefresh: true),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroPhotoBanner extends StatelessWidget {
  const _HeroPhotoBanner({
    required this.crop,
    required this.l10n,
  });

  final CropGuideEntry crop;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    final isHighWater = crop.waterNeed == WaterNeed.high;
    final waterColor = isHighWater ? tokens.waterBlue : tokens.emerald;

    return Container(
      decoration: BoxDecoration(
        color: tokens.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: crop.accentColor.withValues(alpha: 0.42),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              SizedBox(
                height: 180,
                width: double.infinity,
                child: crop.cropPhotoAsset.isEmpty
                    ? Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              crop.accentColor.withValues(alpha: 0.25),
                              tokens.surfaceRaised,
                            ],
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          crop.icon,
                          color: crop.accentColor,
                          size: 68,
                        ),
                      )
                    : Image.asset(
                        crop.cropPhotoAsset,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: crop.accentColor.withValues(alpha: 0.16),
                          alignment: Alignment.center,
                          child: Icon(
                            crop.icon,
                            color: crop.accentColor,
                            size: 64,
                          ),
                        ),
                      ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.78),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      crop.name(l10n),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        height: 1.25,
                      ),
                    ),
                    if (crop.scientificName.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        crop.scientificName,
                        style: const TextStyle(
                          color: Color(0xFFE2E8F0),
                          fontSize: 13.5,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _InfoPill(
                  icon: Icons.water_drop_rounded,
                  label: '${crop.startPct}% – ${crop.stopPct}%',
                  color: tokens.emerald,
                ),
                _InfoPill(
                  icon: Icons.opacity_rounded,
                  label: crop.waterNeedLabel(l10n),
                  color: waterColor,
                ),
                _InfoPill(
                  icon: Icons.account_tree_outlined,
                  label: crop.botanicalFamily,
                  color: tokens.purple,
                ),
                _InfoPill(
                  icon: Icons.event_available_outlined,
                  label:
                      '${crop.lifeCycleLabel(l10n)} · ${crop.harvestDays(l10n)}',
                  color: tokens.amber,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldWaterCalculatorPanel extends StatelessWidget {
  const _FieldWaterCalculatorPanel({
    super.key,
    required this.l10n,
    required this.areaController,
    required this.flowController,
    required this.liveEt0,
    required this.selectedOfflineEt0,
    required this.calculation,
    required this.onInputChanged,
    required this.onSelectOfflineEt0,
  });

  final AppLocalizations l10n;
  final TextEditingController areaController;
  final TextEditingController flowController;
  final double? liveEt0;
  final double selectedOfflineEt0;
  final FieldWaterCalculation calculation;
  final VoidCallback onInputChanged;
  final ValueChanged<double> onSelectOfflineEt0;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tokens.terminalBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: tokens.waterBlue.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.calculate_rounded,
                color: tokens.waterBlue,
                size: 19,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.calcTitle,
                  style: TextStyle(
                    color: tokens.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (liveEt0 != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: tokens.emerald.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: tokens.emerald.withValues(alpha: 0.4),
                ),
              ),
              child: Text(
                l10n.calcEt0SourceLive(liveEt0!.toStringAsFixed(1)),
                style: TextStyle(
                  color: tokens.emerald,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )
          else ...[
            Text(
              l10n.calcEt0SourceOffline,
              style: TextStyle(
                color: tokens.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final item in [
                  (3.5, l10n.calcEt0Cool),
                  (5.0, l10n.calcEt0Moderate),
                  (6.8, l10n.calcEt0Hot),
                ])
                  ChoiceChip(
                    label: Text(item.$2),
                    selected: (selectedOfflineEt0 - item.$1).abs() < 0.1,
                    onSelected: (_) => onSelectOfflineEt0(item.$1),
                    showCheckmark: false,
                    visualDensity: VisualDensity.compact,
                    selectedColor: tokens.waterBlue.withValues(alpha: 0.22),
                    backgroundColor: tokens.surfaceRaised,
                  ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final areaField = TextField(
                key: const Key('calc_area_input'),
                controller: areaController,
                onChanged: (_) => onInputChanged(),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.calcPlotAreaLabel,
                ),
              );
              final flowField = TextField(
                key: const Key('calc_flow_input'),
                controller: flowController,
                onChanged: (_) => onInputChanged(),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.calcPumpFlowLabel,
                ),
              );
              if (constraints.maxWidth < 260) {
                return Column(
                  children: [
                    areaField,
                    const SizedBox(height: 10),
                    flowField,
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(child: areaField),
                  const SizedBox(width: 10),
                  Expanded(child: flowField),
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final t1 = _CalcOutputTile(
                label: l10n.calcDailyLitersLabel,
                value: l10n.calcLitersUnit(
                  calculation.dailyLiters.toStringAsFixed(0),
                ),
                color: tokens.waterBlue,
              );
              final t2 = _CalcOutputTile(
                label: l10n.calcRuntimeLabel,
                value: l10n.calcMinutesUnit(
                  calculation.runtimeMinutesPerCycle.toStringAsFixed(1),
                ),
                color: tokens.emerald,
              );
              final t3 = _CalcOutputTile(
                label: l10n.calcIntervalLabel,
                value: l10n.calcDaysUnit('${calculation.intervalDays}'),
                color: tokens.amber,
              );
              if (constraints.maxWidth < 290) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    t1,
                    const SizedBox(height: 8),
                    t2,
                    const SizedBox(height: 8),
                    t3,
                  ],
                );
              }
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: t1),
                    const SizedBox(width: 8),
                    Expanded(child: t2),
                    const SizedBox(width: 8),
                    Expanded(child: t3),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CalcOutputTile extends StatelessWidget {
  const _CalcOutputTile({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: tokens.textSecondary,
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _OnlineAdvisoryCard extends StatelessWidget {
  const _OnlineAdvisoryCard({
    super.key,
    required this.l10n,
    required this.isOnline,
    required this.isLoading,
    required this.advisory,
    required this.onRefresh,
  });

  final AppLocalizations l10n;
  final bool isOnline;
  final bool isLoading;
  final OnlineCropAdvisory? advisory;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Container(
      decoration: BoxDecoration(
        color: tokens.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: tokens.purple.withValues(alpha: 0.45),
        ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          leading: Icon(
            Icons.auto_awesome_outlined,
            color: tokens.purple,
          ),
          title: Text(
            l10n.advisoryPanelTitle,
            style: TextStyle(
              color: tokens.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          children: [
            if (isLoading)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.advisoryLoading,
                        style: TextStyle(
                          color: tokens.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else if (advisory == null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.advisoryOfflineNote,
                    style: TextStyle(
                      color: tokens.textSecondary,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: onRefresh,
                    icon: const Icon(Icons.cloud_sync_outlined, size: 17),
                    label: Text(l10n.advisoryRefreshBtn),
                  ),
                ],
              )
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: tokens.surfaceRaised,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: tokens.waterBlue.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Text(
                      advisory!.summary,
                      style: TextStyle(
                        color: tokens.textPrimary,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _LabeledDetailRow(
                    icon: Icons.science_rounded,
                    iconColor: tokens.emerald,
                    label: l10n.advisoryFertigationLabel,
                    value: advisory!.fertigationPlan,
                  ),
                  const _RowDivider(),
                  _LabeledDetailRow(
                    icon: Icons.agriculture_rounded,
                    iconColor: tokens.amber,
                    label: l10n.advisoryCompanionLabel,
                    value: advisory!.companionNotes,
                  ),
                  const _RowDivider(),
                  _LabeledDetailRow(
                    icon: Icons.menu_book_rounded,
                    iconColor: tokens.waterBlue,
                    label: l10n.advisoryBotanicalLabel,
                    value: advisory!.botanicalExtract,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.38)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Color accentColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tokens.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tokens.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: accentColor, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: tokens.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _MoistureStatBox extends StatelessWidget {
  const _MoistureStatBox({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  final String label;
  final String value;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: tokens.surfaceRaised,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: tokens.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricGridRow extends StatelessWidget {
  const _MetricGridRow({
    required this.left,
    required this.right,
  });

  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: left),
          const SizedBox(width: 10),
          Expanded(child: right),
        ],
      ),
    );
  }
}

class _MetricGridTile extends StatelessWidget {
  const _MetricGridTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: tokens.surfaceRaised,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: tokens.border.withValues(alpha: 0.85)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: color),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: tokens.textSecondary,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    height: 1.25,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: tokens.textPrimary,
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _FaoStageCard extends StatelessWidget {
  const _FaoStageCard({
    required this.stepNumber,
    required this.schedule,
    required this.l10n,
  });

  final int stepNumber;
  final CropStageSchedule schedule;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: tokens.surfaceRaised,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: tokens.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 24,
                height: 24,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tokens.emerald.withValues(alpha: 0.18),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$stepNumber',
                  style: TextStyle(
                    color: tokens.emerald,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  schedule.stageName,
                  style: TextStyle(
                    color: tokens.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    height: 1.3,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: tokens.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: tokens.border),
                ),
                child: Text(
                  l10n.cropwatDaysSuffix(schedule.durationDays),
                  style: TextStyle(
                    color: tokens.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              _InfoPill(
                icon: Icons.analytics_outlined,
                label:
                    '${l10n.kcFactorLabel} ${schedule.kcValue.toStringAsFixed(2)}',
                color: tokens.waterBlue,
              ),
              _InfoPill(
                icon: Icons.water_rounded,
                label:
                    '${l10n.cropwatDailyEtcLabel}: ${schedule.dailyEtcMm.toStringAsFixed(1)} mm',
                color: tokens.waterBlue,
              ),
              _InfoPill(
                icon: Icons.water_drop_outlined,
                label:
                    '${l10n.stageTargetMoistureLabel}: ${schedule.targetMoisturePct}',
                color: tokens.emerald,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            schedule.intervalAndMethod,
            style: TextStyle(
              color: tokens.textSecondary,
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _LabeledDetailRow extends StatelessWidget {
  const _LabeledDetailRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 19, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: tokens.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: TextStyle(
                    color: tokens.textPrimary,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RowDivider extends StatelessWidget {
  const _RowDivider();

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Divider(
      height: 1,
      color: tokens.border.withValues(alpha: 0.6),
    );
  }
}

class _DiseaseSubCard extends StatelessWidget {
  const _DiseaseSubCard({
    required this.cropId,
    required this.index,
    required this.disease,
    required this.l10n,
    required this.onPhotoTap,
  });

  final String cropId;
  final int index;
  final CropDiseaseInfo disease;
  final AppLocalizations l10n;
  final VoidCallback onPhotoTap;

  Color _badgeColor(AgroThemeTokens tokens) {
    switch (disease.category) {
      case DiseaseRiskCategory.overWatering:
        return tokens.waterBlue;
      case DiseaseRiskCategory.irregularMoisture:
        return tokens.amber;
      case DiseaseRiskCategory.fungalBacterial:
        return tokens.danger;
    }
  }

  IconData _badgeIcon() {
    switch (disease.category) {
      case DiseaseRiskCategory.overWatering:
        return Icons.water_damage_rounded;
      case DiseaseRiskCategory.irregularMoisture:
        return Icons.sync_problem_rounded;
      case DiseaseRiskCategory.fungalBacterial:
        return Icons.bug_report_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    final badgeColor = _badgeColor(tokens);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tokens.surfaceRaised,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: badgeColor.withValues(alpha: 0.38),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 72x72 zoomable disease symptom thumbnail
              InkWell(
                key: Key('disease_photo_${cropId}_$index'),
                onTap: onPhotoTap,
                borderRadius: BorderRadius.circular(12),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: badgeColor.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: badgeColor.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Image.asset(
                          disease.photoAsset,
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                          errorBuilder: (ctx, err, st) => Icon(
                            _badgeIcon(),
                            color: badgeColor,
                            size: 28,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Icon(
                      Icons.zoom_in_rounded,
                      size: 14,
                      color: tokens.textMuted,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      disease.name,
                      style: TextStyle(
                        color: tokens.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: badgeColor.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Text(
                        disease.categoryLabel(l10n),
                        style: TextStyle(
                          color: badgeColor,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.tapPhotoZoomHint,
                      style: TextStyle(
                        color: tokens.textMuted,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _DiseaseFieldLine(
            label: l10n.symptomsLabel,
            text: disease.symptoms,
            color: tokens.amber,
          ),
          const SizedBox(height: 8),
          _DiseaseFieldLine(
            label: l10n.detailCauseLabel,
            text: disease.moistureTrigger,
            color: tokens.waterBlue,
          ),
          const SizedBox(height: 8),
          _DiseaseFieldLine(
            label: l10n.detailPreventionLabel,
            text: disease.treatment,
            color: tokens.emerald,
          ),
        ],
      ),
    );
  }
}

class _DiseaseFieldLine extends StatelessWidget {
  const _DiseaseFieldLine({
    required this.label,
    required this.text,
    required this.color,
  });

  final String label;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          text,
          style: TextStyle(
            color: tokens.textSecondary,
            fontSize: 13.5,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
