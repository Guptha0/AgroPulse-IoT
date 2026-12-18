import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/theme.dart';
import '../../core/models/crop_guide.dart';
import '../../core/models/threshold_config.dart';
import '../../core/protocol/serial_protocol.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';
import '../widgets/custom_crop_form_sheet.dart';

/// Farmer-friendly Settings tab with quick crop presets, simple sliders,
/// and an expandable Sensor Calibration section.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late ThresholdConfig _draft;
  ThresholdConfig? _lastSyncedFromController;
  bool _syncing = false;

  @override
  void initState() {
    super.initState();
    _draft = context.read<GreenhouseController>().config;
    _lastSyncedFromController = _draft;
  }

  void _syncDraftIfControllerUpdated(ThresholdConfig currentConfig) {
    if (_lastSyncedFromController == null) {
      _draft = currentConfig;
      _lastSyncedFromController = currentConfig;
    } else if (_lastSyncedFromController != currentConfig &&
        _draft == _lastSyncedFromController) {
      // Reflect updates applied externally (e.g., from Plant Guide tab).
      _draft = currentConfig;
      _lastSyncedFromController = currentConfig;
    } else {
      _lastSyncedFromController = currentConfig;
    }
  }

  Future<void> _syncToController(AppLocalizations l10n) async {
    final err = _draft.validateLocalized(l10n);
    if (err != null) {
      _showFeedback(err, isError: true);
      return;
    }

    setState(() => _syncing = true);
    String? result;
    try {
      result = await context
          .read<GreenhouseController>()
          .syncThresholds(_draft, l10n: l10n);
    } finally {
      if (mounted) {
        setState(() => _syncing = false);
      }
    }
    if (!mounted) return;

    if (result == null) {
      _showFeedback(l10n.syncedSuccessNote);
    } else {
      _showFeedback(result, isError: result != l10n.savedLocallyNote);
    }
  }

  void _resetDefaults(AppLocalizations l10n) {
    setState(() => _draft = const ThresholdConfig());
    _showFeedback(l10n.defaultsRestoredNote);
  }

  void _showFeedback(String message, {bool isError = false}) {
    final tokens = AgroThemeTokens.of(context);
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        backgroundColor: isError ? tokens.dangerDim : tokens.emeraldDim,
        content: Text(
          message,
          style: TextStyle(
            color: tokens.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final controller = context.read<GreenhouseController>();
    final config =
        context.select<GreenhouseController, ThresholdConfig>((c) => c.config);
    _syncDraftIfControllerUpdated(config);
    final themeMode =
        context.select<GreenhouseController, ThemeMode>((c) => c.themeMode);
    final autoReconnectEnabled =
        context.select<GreenhouseController, bool>((c) => c.autoReconnectEnabled);
    final allCrops = context
        .select<GreenhouseController, List<CropGuideEntry>>((c) => c.allCrops);
    final liveSoilRaw = context
        .select<GreenhouseController, int?>((c) => c.latestTelemetry?.soilRaw);
    final validationError = _draft.validateLocalized(l10n);
    final hasUnsavedChanges = _draft != config;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        // App Theme Mode (System Default / Light / Dark)
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  icon: Icons.palette_outlined,
                  color: tokens.waterBlue,
                  title: l10n.settingsAppearanceTitle,
                  subtitle: l10n.settingsAppearanceSub,
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<ThemeMode>(
                    key: const Key('theme_mode_selector'),
                    showSelectedIcon: false,
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.selected)) {
                          return tokens.emerald;
                        }
                        return tokens.surfaceRaised;
                      }),
                      foregroundColor: WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.selected)) {
                          return tokens.onEmerald;
                        }
                        return tokens.textPrimary;
                      }),
                      side: WidgetStatePropertyAll(
                        BorderSide(color: tokens.border),
                      ),
                    ),
                    segments: [
                      ButtonSegment<ThemeMode>(
                        value: ThemeMode.system,
                        icon: const Icon(Icons.brightness_auto_rounded, size: 17),
                        label: Text(
                          l10n.themeSystem,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      ButtonSegment<ThemeMode>(
                        value: ThemeMode.light,
                        icon: const Icon(Icons.light_mode_rounded, size: 17),
                        label: Text(
                          l10n.themeLight,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      ButtonSegment<ThemeMode>(
                        value: ThemeMode.dark,
                        icon: const Icon(Icons.dark_mode_rounded, size: 17),
                        label: Text(
                          l10n.themeDark,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                    selected: <ThemeMode>{themeMode},
                    onSelectionChanged: (selection) {
                      if (selection.isNotEmpty) {
                        controller.setThemeMode(selection.first);
                      }
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Divider(color: tokens.border, height: 1),
                const SizedBox(height: 4),
                SwitchListTile(
                  key: const Key('auto_reconnect_switch'),
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    l10n.autoReconnectTitle,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: tokens.textPrimary,
                    ),
                  ),
                  subtitle: Text(
                    l10n.autoReconnectSub,
                    style: TextStyle(
                      fontSize: 12,
                      color: tokens.textSecondary,
                    ),
                  ),
                  value: autoReconnectEnabled,
                  onChanged: (value) => controller.setAutoReconnect(value),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        // Quick Crop Presets
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  icon: Icons.eco_rounded,
                  color: tokens.emerald,
                  title: l10n.settingsCropPresetsTitle,
                  subtitle: l10n.settingsCropPresetsSub,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final crop in allCrops)
                      ActionChip(
                        avatar: Icon(
                          crop.icon,
                          size: 16,
                          color: crop.accentColor,
                        ),
                        label: Text(
                          '${crop.name(l10n)} (${crop.startPct}–${crop.stopPct}%)',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: tokens.textPrimary,
                          ),
                        ),
                        backgroundColor: (_draft.soilStartPct == crop.startPct &&
                                _draft.soilStopPct == crop.stopPct)
                            ? tokens.emerald.withValues(alpha: 0.16)
                            : tokens.surfaceRaised,
                        side: BorderSide(
                          color: (_draft.soilStartPct == crop.startPct &&
                                  _draft.soilStopPct == crop.stopPct)
                              ? tokens.emerald
                              : tokens.border,
                        ),
                        onPressed: () {
                          setState(() {
                            _draft = _draft.copyWith(
                              soilStartPct: crop.startPct,
                              soilStopPct: crop.stopPct,
                            );
                          });
                        },
                      ),
                    ActionChip(
                      key: const Key('settings_add_custom_crop_btn'),
                      avatar: Icon(
                        Icons.add_circle_outline_rounded,
                        size: 16,
                        color: tokens.emerald,
                      ),
                      label: Text(
                        l10n.addCustomCropBtn,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: tokens.emerald,
                        ),
                      ),
                      backgroundColor: tokens.emerald.withValues(alpha: 0.10),
                      side: BorderSide(
                        color: tokens.emerald.withValues(alpha: 0.45),
                      ),
                      onPressed: () =>
                          CustomCropFormSheet.show(context, controller),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        // Simple Soil Moisture Sliders
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  icon: Icons.water_damage_outlined,
                  color: tokens.emerald,
                  title: l10n.settingsIrrigationTitle,
                  subtitle: l10n.settingsIrrigationSub,
                ),
                const SizedBox(height: 14),
                _ThresholdSliderTile(
                  label: l10n.soilStartLabel,
                  value: _draft.soilStartPct,
                  min: 5,
                  max: 90,
                  unit: '%',
                  accentColor: tokens.amber,
                  onChanged: (v) =>
                      setState(() => _draft = _draft.copyWith(soilStartPct: v)),
                ),
                const SizedBox(height: 12),
                _ThresholdSliderTile(
                  label: l10n.soilStopLabel,
                  value: _draft.soilStopPct,
                  min: 10,
                  max: 98,
                  unit: '%',
                  accentColor: tokens.emerald,
                  onChanged: (v) =>
                      setState(() => _draft = _draft.copyWith(soilStopPct: v)),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        // Tank Level Sliders
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionHeader(
                  icon: Icons.waves_rounded,
                  color: tokens.waterBlue,
                  title: l10n.settingsTankTitle,
                  subtitle: l10n.settingsTankSub,
                ),
                const SizedBox(height: 14),
                _ThresholdSliderTile(
                  label: l10n.tankLowLabel,
                  value: _draft.tankLowRaw,
                  min: 101,
                  max: 850,
                  unit: 'ADC',
                  accentColor: tokens.amber,
                  onChanged: (v) =>
                      setState(() => _draft = _draft.copyWith(tankLowRaw: v)),
                ),
                const SizedBox(height: 12),
                _ThresholdSliderTile(
                  label: l10n.tankFullLabel,
                  value: _draft.tankFullRaw,
                  min: 150,
                  max: 1023,
                  unit: 'ADC',
                  accentColor: tokens.emerald,
                  onChanged: (v) =>
                      setState(() => _draft = _draft.copyWith(tankFullRaw: v)),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(
                      Icons.shield_outlined,
                      size: 16,
                      color: tokens.danger,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        l10n.safetyFloorNote,
                        style: TextStyle(
                          fontSize: 12,
                          color: tokens.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        // Expandable Raw Calibration Section
        Card(
          child: Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              initiallyExpanded: false,
              tilePadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              leading: Icon(
                Icons.tune_rounded,
                color: tokens.waterBlue,
              ),
              title: Text(
                l10n.settingsCalibrationTitle,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Text(
                l10n.settingsCalibrationSub,
                style: TextStyle(
                  fontSize: 12,
                  color: tokens.textSecondary,
                ),
              ),
              children: [
                const Divider(),
                const SizedBox(height: 12),
                _ThresholdSliderTile(
                  label: l10n.dryRawLabel,
                  value: _draft.soilDryRaw,
                  min: 100,
                  max: 1023,
                  unit: 'ADC',
                  accentColor: tokens.amber,
                  onChanged: (v) =>
                      setState(() => _draft = _draft.copyWith(soilDryRaw: v)),
                ),
                const SizedBox(height: 12),
                _ThresholdSliderTile(
                  label: l10n.wetRawLabel,
                  value: _draft.soilWetRaw,
                  min: 0,
                  max: 900,
                  unit: 'ADC',
                  accentColor: tokens.waterBlue,
                  onChanged: (v) =>
                      setState(() => _draft = _draft.copyWith(soilWetRaw: v)),
                ),
                if (liveSoilRaw != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: tokens.surfaceRaised,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: tokens.border),
                    ),
                    child: Text(
                      l10n.liveCalPreview(
                        liveSoilRaw,
                        _draft.mapSoilRawToPct(liveSoilRaw),
                      ),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: tokens.textSecondary,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: tokens.terminalBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: tokens.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.serialPayloadPreview,
                        style: TextStyle(
                          fontSize: 10,
                          letterSpacing: 0.7,
                          fontWeight: FontWeight.w700,
                          color: tokens.textMuted,
                        ),
                      ),
                      const SizedBox(height: 6),
                      SelectableText(
                        '${CommandEncoder.encodeConfig(_draft).trim()}\n'
                        '${CommandEncoder.encodeCalibration(_draft).trim()}',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 11.5,
                          color: tokens.emerald,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (validationError != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: tokens.dangerDim,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: tokens.danger),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  color: tokens.danger,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    validationError,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: tokens.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final syncButton = FilledButton.icon(
              key: const Key('sync_settings_button'),
              onPressed: (_syncing || validationError != null)
                  ? null
                  : () => _syncToController(l10n),
              icon: _syncing
                  ? SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: tokens.onEmerald,
                      ),
                    )
                  : const Icon(Icons.sync_rounded),
              label: Text(
                hasUnsavedChanges
                    ? l10n.saveAndSyncUnsavedBtn
                    : l10n.saveAndSyncBtn,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: tokens.emerald,
                foregroundColor: tokens.onEmerald,
              ),
            );
            final resetButton = OutlinedButton(
              onPressed: _syncing ? null : () => _resetDefaults(l10n),
              style: OutlinedButton.styleFrom(
                foregroundColor: tokens.textSecondary,
                side: BorderSide(color: tokens.border),
              ),
              child: Text(l10n.resetDefaultsBtn),
            );
            if (constraints.maxWidth < 380) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  syncButton,
                  const SizedBox(height: 10),
                  resetButton,
                ],
              );
            }
            return Row(
              children: [
                resetButton,
                const SizedBox(width: 12),
                Expanded(child: syncButton),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: tokens.textPrimary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.35,
                  color: tokens.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ThresholdSliderTile extends StatelessWidget {
  const _ThresholdSliderTile({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.unit,
    required this.accentColor,
    required this.onChanged,
  });

  final String label;
  final int value;
  final int min;
  final int max;
  final String unit;
  final Color accentColor;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    final clamped = value.clamp(min, max);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
      decoration: BoxDecoration(
        color: tokens.surfaceRaised,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: tokens.border),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: tokens.textPrimary,
                  ),
                ),
              ),
              IconButton(
                onPressed: clamped > min ? () => onChanged(clamped - 1) : null,
                icon: const Icon(Icons.remove_circle_outline_rounded, size: 20),
                visualDensity: VisualDensity.compact,
                constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                padding: EdgeInsets.zero,
                color: tokens.textSecondary,
              ),
              Container(
                constraints: const BoxConstraints(minWidth: 64),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: accentColor.withValues(alpha: 0.45)),
                ),
                child: Text(
                  '$clamped $unit',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    fontFamily: 'monospace',
                    color: accentColor,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              IconButton(
                onPressed: clamped < max ? () => onChanged(clamped + 1) : null,
                icon: const Icon(Icons.add_circle_outline_rounded, size: 20),
                visualDensity: VisualDensity.compact,
                constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                padding: EdgeInsets.zero,
                color: tokens.textSecondary,
              ),
            ],
          ),
          Slider(
            value: clamped.toDouble(),
            min: min.toDouble(),
            max: max.toDouble(),
            divisions: (max - min).clamp(1, 500),
            activeColor: accentColor,
            onChanged: (d) => onChanged(d.round()),
          ),
        ],
      ),
    );
  }
}
