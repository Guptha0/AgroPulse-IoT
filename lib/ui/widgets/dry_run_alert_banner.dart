import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/models/telemetry_snapshot.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';
import 'error_help_sheet.dart';

/// Prominent localized safety warning banner displayed whenever tank is EMPTY.
class DryRunAlertBanner extends StatelessWidget {
  const DryRunAlertBanner({
    super.key,
    required this.telemetry,
    this.controller,
  });

  final TelemetrySnapshot telemetry;
  final GreenhouseController? controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            tokens.dangerDim,
            tokens.danger.withValues(alpha: 0.16),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: tokens.danger.withValues(alpha: 0.8),
          width: 1.2,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: tokens.danger.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.lock_outline_rounded,
              color: tokens.danger,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.dryRunBannerTitle,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: tokens.danger,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.dryRunBannerBody(telemetry.tankRaw),
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.38,
                    color: tokens.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: OutlinedButton.icon(
                    key: const Key('dry_run_help_btn'),
                    onPressed: () => ErrorHelpSheet.show(
                      context,
                      category: AgroErrorCategory.dryRunLockout,
                      controller: controller,
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: tokens.danger,
                      side: BorderSide(
                        color: tokens.danger.withValues(alpha: 0.55),
                      ),
                      minimumSize: const Size(0, 34),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    icon: const Icon(Icons.help_outline_rounded, size: 16),
                    label: Text(l10n.howToFixBtn),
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
