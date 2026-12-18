import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';

/// Displays contextual 3-step plain-language troubleshooting guidance for common
/// IoT connection, sensor, and irrigation errors.
class ErrorHelpSheet extends StatelessWidget {
  const ErrorHelpSheet({
    super.key,
    required this.category,
    this.controller,
  });

  final AgroErrorCategory category;
  final GreenhouseController? controller;

  static Future<void> show(
    BuildContext context, {
    required AgroErrorCategory category,
    GreenhouseController? controller,
  }) {
    final tokens = AgroThemeTokens.of(context);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: tokens.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ErrorHelpSheet(
        category: category,
        controller: controller,
      ),
    );
  }

  _HelpContent _contentFor(AppLocalizations l10n) {
    switch (category) {
      case AgroErrorCategory.wifiUnreachable:
        return _HelpContent(
          icon: Icons.wifi_off_rounded,
          title: l10n.errHelpWifiTitle,
          summary: l10n.errHelpWifiSummary,
          steps: [
            l10n.errHelpWifiStep1,
            l10n.errHelpWifiStep2,
            l10n.errHelpWifiStep3,
          ],
        );
      case AgroErrorCategory.bluetoothDisconnected:
        return _HelpContent(
          icon: Icons.bluetooth_disabled_rounded,
          title: l10n.errHelpBtTitle,
          summary: l10n.errHelpBtSummary,
          steps: [
            l10n.errHelpBtStep1,
            l10n.errHelpBtStep2,
            l10n.errHelpBtStep3,
          ],
        );
      case AgroErrorCategory.dryRunLockout:
        return _HelpContent(
          icon: Icons.water_damage_outlined,
          title: l10n.errHelpDryRunTitle,
          summary: l10n.errHelpDryRunSummary,
          steps: [
            l10n.errHelpDryRunStep1,
            l10n.errHelpDryRunStep2,
            l10n.errHelpDryRunStep3,
          ],
        );
      case AgroErrorCategory.staleTelemetry:
      case AgroErrorCategory.malformedFrame:
        return _HelpContent(
          icon: Icons.sensors_off_rounded,
          title: l10n.errHelpStaleTitle,
          summary: l10n.errHelpStaleSummary,
          steps: [
            l10n.errHelpStaleStep1,
            l10n.errHelpStaleStep2,
            l10n.errHelpStaleStep3,
          ],
        );
      case AgroErrorCategory.commandTimeout:
        return _HelpContent(
          icon: Icons.timer_off_outlined,
          title: l10n.errHelpTimeoutTitle,
          summary: l10n.errHelpTimeoutSummary,
          steps: [
            l10n.errHelpTimeoutStep1,
            l10n.errHelpTimeoutStep2,
            l10n.errHelpTimeoutStep3,
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final content = _contentFor(l10n);
    final isDanger = category == AgroErrorCategory.dryRunLockout;
    final accent = isDanger ? tokens.danger : tokens.amber;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: tokens.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(content.icon, color: accent, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.errHelpHeader,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                          color: accent,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        content.title,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: tokens.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content.summary,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.4,
                color: tokens.textSecondary,
              ),
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < content.steps.length; i++) ...[
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: tokens.surfaceRaised,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: tokens.border),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundColor: tokens.emerald.withValues(alpha: 0.18),
                      child: Text(
                        '${i + 1}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: tokens.emerald,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        content.steps[i],
                        style: TextStyle(
                          fontSize: 13.5,
                          height: 1.4,
                          fontWeight: FontWeight.w600,
                          color: tokens.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(l10n.closeBtn),
                  ),
                ),
                if (controller != null) ...[
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      key: const Key('error_sheet_retry_btn'),
                      onPressed: () {
                        Navigator.of(context).pop();
                        controller!.retryFixNow();
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: tokens.emerald,
                        foregroundColor: tokens.onEmerald,
                      ),
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: Text(l10n.fixRetryBtn),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HelpContent {
  const _HelpContent({
    required this.icon,
    required this.title,
    required this.summary,
    required this.steps,
  });

  final IconData icon;
  final String title;
  final String summary;
  final List<String> steps;
}
