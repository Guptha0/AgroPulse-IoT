import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/models/telemetry_snapshot.dart';
import '../../l10n/app_localizations.dart';

/// Compact dual-tile live Temperature (°C) & Humidity (%) telemetry card.
class ClimateTelemetryCard extends StatelessWidget {
  const ClimateTelemetryCard({
    super.key,
    required this.telemetry,
  });

  final TelemetrySnapshot? telemetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final tempC = telemetry?.temperatureC;
    final humPct = telemetry?.humidityPct;

    return Card(
      key: const Key('climate_telemetry_card'),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Expanded(
              child: _ClimateMetricTile(
                key: const Key('telemetry_temp_card'),
                icon: Icons.thermostat_rounded,
                accent: tokens.amber,
                label: l10n.temperatureTitle,
                value: tempC != null ? '${tempC.toStringAsFixed(1)} °C' : '--',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _ClimateMetricTile(
                key: const Key('telemetry_hum_card'),
                icon: Icons.opacity_rounded,
                accent: tokens.waterBlue,
                label: l10n.humidityTitle,
                value:
                    humPct != null ? '${humPct.toStringAsFixed(1)} %' : '--',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ClimateMetricTile extends StatelessWidget {
  const _ClimateMetricTile({
    super.key,
    required this.icon,
    required this.accent,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color accent;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    final hasValue = value != '--';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: tokens.surfaceRaised,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: hasValue ? accent.withValues(alpha: 0.4) : tokens.border,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: (hasValue ? accent : tokens.textMuted)
                  .withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 20,
              color: hasValue ? accent : tokens.textMuted,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: tokens.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: hasValue ? tokens.textPrimary : tokens.textMuted,
                    fontFeatures: const [FontFeature.tabularFigures()],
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
