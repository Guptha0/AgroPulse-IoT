import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/models/telemetry_snapshot.dart';
import '../../core/models/threshold_config.dart';
import '../../l10n/app_localizations.dart';

/// Collapsible technical details card hiding raw ADC values and pin identifiers
/// from the main farmer dashboard unless explicitly expanded.
class TechnicalDetailsCard extends StatelessWidget {
  const TechnicalDetailsCard({
    super.key,
    required this.telemetry,
    required this.config,
  });

  final TelemetrySnapshot? telemetry;
  final ThresholdConfig config;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);

    return Card(
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: false,
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          leading: Icon(
            Icons.memory_rounded,
            size: 20,
            color: tokens.textSecondary,
          ),
          title: Text(
            l10n.technicalDetailsTitle,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: tokens.textPrimary,
            ),
          ),
          children: [
            const Divider(),
            const SizedBox(height: 12),
            _DetailRow(
              label: l10n.soilRawLabel,
              value: telemetry == null ? '---' : '${telemetry!.soilRaw} / 1023',
            ),
            const SizedBox(height: 8),
            _DetailRow(
              label: l10n.tankRawLabel,
              value: telemetry == null ? '---' : '${telemetry!.tankRaw} / 1023',
            ),
            const SizedBox(height: 8),
            _DetailRow(
              label: l10n.hysteresisBandLabel,
              value:
                  '${config.soilStartPct}% – ${config.soilStopPct}%  (${l10n.tankShortLabel} ${config.tankLowRaw}–${config.tankFullRaw})',
            ),
            const SizedBox(height: 8),
            _DetailRow(
              label: l10n.dryRunFloorLabel,
              value: '<= ${TelemetrySnapshot.dryRunRawCutoff} ADC',
            ),
            const SizedBox(height: 8),
            _DetailRow(
              label: l10n.relayPin1Label,
              value: 'Uno D7 (Active-LOW)',
            ),
            const SizedBox(height: 8),
            _DetailRow(
              label: l10n.relayPin2Label,
              value: 'Uno D8 (Active-LOW)',
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              color: tokens.textSecondary,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 12.5,
              fontFamily: 'monospace',
              fontWeight: FontWeight.w700,
              color: tokens.textPrimary,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );
  }
}
