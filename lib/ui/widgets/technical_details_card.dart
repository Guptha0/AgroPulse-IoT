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
    this.lastRawPacket,
    this.lastRawPacketAt,
  });

  final TelemetrySnapshot? telemetry;
  final ThresholdConfig config;
  final String? lastRawPacket;
  final DateTime? lastRawPacketAt;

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
              value: telemetry == null
                  ? '---'
                  : (telemetry!.hasSoilRaw
                      ? '${telemetry!.soilRaw} / 1023'
                      : (telemetry!.soil1Pct != null
                          ? '${telemetry!.soil1Pct}% (JSON)'
                          : '--')),
            ),
            const SizedBox(height: 8),
            _DetailRow(
              label: l10n.soil2Label,
              value: telemetry?.soil2Pct != null
                  ? '${telemetry!.soil2Pct}%'
                  : '--',
            ),
            const SizedBox(height: 8),
            _DetailRow(
              label: l10n.tankRawLabel,
              value: telemetry == null
                  ? '---'
                  : (telemetry!.hasTankRaw
                      ? '${telemetry!.tankRaw} / 1023'
                      : (telemetry!.tankPct != null
                          ? '${telemetry!.tankPct}% (JSON)'
                          : '--')),
            ),
            const SizedBox(height: 8),
            _DetailRow(
              label: '${l10n.temperatureTitle} / ${l10n.humidityTitle}',
              value:
                  '${telemetry?.temperatureC != null ? '${telemetry!.temperatureC!.toStringAsFixed(1)} °C' : '--'}  ·  '
                  '${telemetry?.humidityPct != null ? '${telemetry!.humidityPct!.toStringAsFixed(1)} %' : '--'}',
            ),
            if (lastRawPacket != null) ...[
              const SizedBox(height: 8),
              _DetailRow(
                label: l10n.liveDebugLabel,
                value: lastRawPacket!,
              ),
            ],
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
