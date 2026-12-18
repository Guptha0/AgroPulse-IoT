import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/models/telemetry_snapshot.dart';
import '../../core/models/threshold_config.dart';
import '../../l10n/app_localizations.dart';

/// Plain-language Traffic-Light Hero Card communicating immediate farm health.
class FarmStatusHeroCard extends StatelessWidget {
  const FarmStatusHeroCard({
    super.key,
    required this.telemetry,
    required this.config,
    required this.isLinked,
  });

  final TelemetrySnapshot? telemetry;
  final ThresholdConfig config;
  final bool isLinked;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final snap = telemetry;

    final (
      Color accent,
      Color bg,
      IconData icon,
      String title,
      String subtitle,
    ) = _resolveBanner(l10n, tokens, snap);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [bg, accent.withValues(alpha: 0.14)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.72), width: 1.4),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: accent, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                    height: 1.3,
                    color: accent == tokens.textMuted
                        ? tokens.textPrimary
                        : accent,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.38,
                    color: tokens.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  (Color, Color, IconData, String, String) _resolveBanner(
    AppLocalizations l10n,
    AgroThemeTokens tokens,
    TelemetrySnapshot? snap,
  ) {
    if (!isLinked || snap == null) {
      return (
        tokens.textMuted,
        tokens.surface,
        Icons.sensors_off_rounded,
        l10n.heroOfflineTitle,
        l10n.heroOfflineSubtitle,
      );
    }

    if (snap.isDryRunLocked) {
      return (
        tokens.danger,
        tokens.dangerDim,
        Icons.warning_rounded,
        l10n.heroTankEmptyTitle,
        l10n.heroTankEmptySubtitle,
      );
    }

    if (snap.pump1On) {
      return (
        tokens.waterBlue,
        tokens.waterBannerBg,
        Icons.water_drop_rounded,
        l10n.heroIrrigatingTitle,
        l10n.heroIrrigatingSubtitle(config.soilStopPct),
      );
    }

    if (snap.soilStatus == SoilStatus.dry) {
      return (
        tokens.amber,
        tokens.amberDim,
        Icons.wb_sunny_rounded,
        l10n.heroDryPausedTitle,
        l10n.heroDryPausedSubtitle(config.soilStartPct),
      );
    }

    if (snap.pump2On) {
      return (
        tokens.waterBlue,
        tokens.waterBannerBg,
        Icons.waves_rounded,
        l10n.heroTankRefillingTitle,
        l10n.heroTankRefillingSubtitle,
      );
    }

    return (
      tokens.emerald,
      tokens.emeraldDim,
      Icons.verified_rounded,
      l10n.heroHealthyTitle,
      l10n.heroHealthySubtitle,
    );
  }
}
