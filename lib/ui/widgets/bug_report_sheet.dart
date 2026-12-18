import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../app/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';

enum BugCategory {
  buttonNotWorking,
  wifiOrBluetooth,
  wrongSensorReading,
  appCrashOrUi,
  other,
}

/// Built-in Bug Report & Diagnostics composer with 1-tap Copy & Share intents.
class BugReportSheet extends StatefulWidget {
  const BugReportSheet({super.key});

  static Future<void> show(
    BuildContext context,
    GreenhouseController controller,
  ) {
    final tokens = AgroThemeTokens.of(context);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: tokens.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ChangeNotifierProvider.value(
        value: controller,
        child: const BugReportSheet(),
      ),
    );
  }

  @override
  State<BugReportSheet> createState() => _BugReportSheetState();
}

class _BugReportSheetState extends State<BugReportSheet> {
  final TextEditingController _descController = TextEditingController();
  BugCategory _category = BugCategory.buttonNotWorking;
  bool _sharing = false;

  @override
  void dispose() {
    _descController.dispose();
    super.dispose();
  }

  String _categoryLabel(BugCategory cat, AppLocalizations l10n) {
    return switch (cat) {
      BugCategory.buttonNotWorking => l10n.bugCatButtons,
      BugCategory.wifiOrBluetooth => l10n.bugCatConnectivity,
      BugCategory.wrongSensorReading => l10n.bugCatSensors,
      BugCategory.appCrashOrUi => l10n.bugCatUiCrash,
      BugCategory.other => l10n.bugCatOther,
    };
  }

  String _buildReport(AppLocalizations l10n) {
    final c = context.read<GreenhouseController>();
    return c.buildDiagnosticReport(
      category: _categoryLabel(_category, l10n),
      description: _descController.text,
    );
  }

  Future<void> _copyReport(AppLocalizations l10n) async {
    final report = _buildReport(l10n);
    await Clipboard.setData(ClipboardData(text: report));
    if (!mounted) return;
    final tokens = AgroThemeTokens.of(context);
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        backgroundColor: tokens.emeraldDim,
        content: Text(
          l10n.bugReportCopiedMsg,
          style: TextStyle(
            color: tokens.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Future<void> _shareReport(AppLocalizations l10n) async {
    final report = _buildReport(l10n);
    final c = context.read<GreenhouseController>();
    setState(() => _sharing = true);
    try {
      final launched = await c.shareDiagnosticReport(
        subject: 'AgroPulse IoT Bug Report (${_categoryLabel(_category, l10n)})',
        body: report,
      );
      if (!mounted) return;
      if (!launched) {
        await Clipboard.setData(ClipboardData(text: report));
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.bugReportShareFallbackMsg)),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _sharing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final previewReport = _buildReport(l10n);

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
            const SizedBox(height: 14),
            Row(
              children: [
                Icon(Icons.bug_report_rounded, color: tokens.amber, size: 24),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.bugReportTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: tokens.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              l10n.bugReportSub,
              style: TextStyle(
                fontSize: 12.5,
                height: 1.38,
                color: tokens.textSecondary,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              l10n.bugCategoryLabel,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: tokens.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final cat in BugCategory.values)
                  ChoiceChip(
                    key: Key('bug_cat_${cat.name}'),
                    label: Text(_categoryLabel(cat, l10n)),
                    selected: _category == cat,
                    onSelected: (_) => setState(() => _category = cat),
                    selectedColor: tokens.emerald,
                    labelStyle: TextStyle(
                      color: _category == cat
                          ? tokens.onEmerald
                          : tokens.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              key: const Key('bug_report_desc_input'),
              controller: _descController,
              maxLines: 3,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: l10n.bugDescLabel,
                hintText: l10n.bugDescHint,
              ),
            ),
            const SizedBox(height: 14),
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
                    l10n.bugDiagnosticsPreviewLabel,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: tokens.waterBlue,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 150),
                    child: SingleChildScrollView(
                      child: SelectableText(
                        previewReport,
                        key: const Key('bug_report_preview_text'),
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 10.5,
                          height: 1.35,
                          color: tokens.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    key: const Key('copy_bug_report_btn'),
                    onPressed: () => _copyReport(l10n),
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    label: Text(l10n.copyReportBtn),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    key: const Key('share_bug_report_btn'),
                    onPressed: _sharing ? null : () => _shareReport(l10n),
                    style: FilledButton.styleFrom(
                      backgroundColor: tokens.emerald,
                      foregroundColor: tokens.onEmerald,
                    ),
                    icon: const Icon(Icons.share_rounded, size: 18),
                    label: Text(l10n.shareReportBtn),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
