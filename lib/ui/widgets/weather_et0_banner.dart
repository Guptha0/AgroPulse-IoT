import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/models/weather_models.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';

/// Displays live or cached Open-Meteo FAO-56 Reference Evapotranspiration (ET0),
/// weather metrics, editable farm location picker, and Rain-Skip Advisory Banner.
class WeatherEt0Banner extends StatelessWidget {
  const WeatherEt0Banner({
    super.key,
    required this.controller,
  });

  final GreenhouseController controller;

  Future<void> _showLocationPicker(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    final result = await showDialog<FarmLocation>(
      context: context,
      builder: (_) => _LocationPickerDialog(
        current: controller.farmLocation,
      ),
    );
    if (result != null) {
      await controller.setFarmLocation(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final weather = controller.weatherForecast;
    final loc = controller.farmLocation;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (weather != null && weather.shouldSkipIrrigation) ...[
          Container(
            key: const Key('rain_skip_banner'),
            padding: const EdgeInsets.all(14),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: tokens.waterBannerBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: tokens.waterBlue.withValues(alpha: 0.65),
                width: 1.3,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    Icons.umbrella_rounded,
                    color: tokens.waterBlue,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.rainSkipBannerTitle,
                        style: TextStyle(
                          color: tokens.waterBlue,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        l10n.rainSkipBannerBody(
                          weather.next12hMaxRainProbPct,
                          weather.next12hRainMm.toStringAsFixed(1),
                        ),
                        style: TextStyle(
                          color: tokens.textPrimary,
                          fontSize: 12.5,
                          height: 1.38,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
        Container(
          padding: const EdgeInsets.all(14),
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
                  Icon(
                    Icons.wb_sunny_outlined,
                    color: tokens.amber,
                    size: 19,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${l10n.weatherCardTitle} · ${weather?.locationName ?? loc.name}',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: tokens.textPrimary,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    key: const Key('change_farm_location_btn'),
                    onPressed: () => _showLocationPicker(context, l10n),
                    icon: const Icon(Icons.location_on_outlined, size: 15),
                    label: Text(
                      l10n.changeLocationBtn,
                      style: const TextStyle(fontSize: 11.5),
                    ),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: const Size(0, 32),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (weather == null)
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.weatherOfflineHint,
                        style: TextStyle(
                          color: tokens.textSecondary,
                          fontSize: 12.5,
                          height: 1.35,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      key: const Key('refresh_weather_btn'),
                      onPressed: controller.isWeatherLoading
                          ? null
                          : () => controller.refreshWeather(),
                      icon: controller.isWeatherLoading
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.refresh_rounded, size: 16),
                      label: Text(l10n.weatherRefreshBtn),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 38),
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                      ),
                    ),
                  ],
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _WeatherStatChip(
                      icon: Icons.thermostat_rounded,
                      color: tokens.amber,
                      label:
                          '${weather.currentTempC.toStringAsFixed(1)}°C · ${weather.currentHumidityPct}%',
                    ),
                    _WeatherStatChip(
                      icon: Icons.opacity_rounded,
                      color: tokens.emerald,
                      label:
                          '${l10n.weatherEt0Label}: ${weather.todayEt0Mm.toStringAsFixed(1)} mm',
                    ),
                    _WeatherStatChip(
                      icon: Icons.grain_rounded,
                      color: tokens.waterBlue,
                      label:
                          '${l10n.weatherRain12hLabel}: ${weather.next12hMaxRainProbPct}%',
                    ),
                    ActionChip(
                      key: const Key('refresh_weather_btn'),
                      avatar: controller.isWeatherLoading
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Icon(
                              Icons.refresh_rounded,
                              size: 16,
                              color: tokens.emerald,
                            ),
                      label: Text(l10n.weatherRefreshBtn),
                      backgroundColor: tokens.surfaceRaised,
                      side: BorderSide(color: tokens.border),
                      onPressed: controller.isWeatherLoading
                          ? null
                          : () => controller.refreshWeather(),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _WeatherStatChip extends StatelessWidget {
  const _WeatherStatChip({
    required this.icon,
    required this.color,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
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

class _LocationPickerDialog extends StatefulWidget {
  const _LocationPickerDialog({required this.current});

  final FarmLocation current;

  @override
  State<_LocationPickerDialog> createState() => _LocationPickerDialogState();
}

class _LocationPickerDialogState extends State<_LocationPickerDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _latCtrl;
  late final TextEditingController _lonCtrl;
  String? _error;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.current.name);
    _latCtrl =
        TextEditingController(text: widget.current.latitude.toStringAsFixed(4));
    _lonCtrl = TextEditingController(
      text: widget.current.longitude.toStringAsFixed(4),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _latCtrl.dispose();
    _lonCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final lat = double.tryParse(_latCtrl.text.trim());
    final lon = double.tryParse(_lonCtrl.text.trim());
    if (lat == null ||
        lon == null ||
        !lat.isFinite ||
        !lon.isFinite ||
        lat < -90 ||
        lat > 90 ||
        lon < -180 ||
        lon > 180) {
      setState(() => _error = '[-90..90, -180..180]');
      return;
    }
    Navigator.of(context).pop(
      FarmLocation(
        name: _nameCtrl.text.trim().isEmpty
            ? widget.current.name
            : _nameCtrl.text.trim(),
        latitude: lat,
        longitude: lon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);

    return AlertDialog(
      backgroundColor: tokens.surface,
      title: Text(
        l10n.farmLocationTitle,
        style: TextStyle(
          color: tokens.textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w800,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final preset in FarmLocation.presets)
                  ActionChip(
                    label: Text(preset.name),
                    backgroundColor: tokens.surfaceRaised,
                    side: BorderSide(color: tokens.border),
                    onPressed: () {
                      setState(() {
                        _nameCtrl.text = preset.name;
                        _latCtrl.text = preset.latitude.toStringAsFixed(4);
                        _lonCtrl.text = preset.longitude.toStringAsFixed(4);
                        _error = null;
                      });
                    },
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nameCtrl,
              decoration: InputDecoration(labelText: l10n.locationNameLabel),
            ),
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, constraints) {
                final latField = TextField(
                  controller: _latCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.locationLatLabel,
                    errorText: _error,
                  ),
                );
                final lonField = TextField(
                  controller: _lonCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  decoration: InputDecoration(labelText: l10n.locationLonLabel),
                );
                if (constraints.maxWidth < 250) {
                  return Column(
                    children: [
                      latField,
                      const SizedBox(height: 10),
                      lonField,
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: latField),
                    const SizedBox(width: 8),
                    Expanded(child: lonField),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: _save,
          child: Text(l10n.saveLocationBtn),
        ),
      ],
    );
  }
}
