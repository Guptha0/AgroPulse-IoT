import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/theme.dart';
import '../../core/models/hardware_check_item.dart';
import '../../core/models/log_entry.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';
import '../widgets/activity_console_panel.dart';
import '../widgets/bug_report_sheet.dart';
import '../widgets/error_help_sheet.dart';
import '../widgets/telemetry_history_card.dart';

/// Activity & Help Tab: Plain-language pump history, collapsible Serial Debug console,
/// and interactive Hardware & Safety Verification Checklist.
class ActivityHelpScreen extends StatefulWidget {
  const ActivityHelpScreen({super.key});

  @override
  State<ActivityHelpScreen> createState() => _ActivityHelpScreenState();
}

class _ActivityHelpScreenState extends State<ActivityHelpScreen> {
  int _sectionIndex = 0; // 0 = History + Collapsible Serial, 1 = Checklist
  SerialDirection? _directionFilter;

  static const _quickCommands = [
    'MODE:AUTO',
    'MODE:MANUAL',
    'PUMP1:1',
    'PUMP1:0',
    'PUMP2:1',
    'PUMP2:0',
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final c = context.watch<GreenhouseController>();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        Row(
          children: [
            Expanded(
              child: SegmentedButton<int>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment<int>(
                    value: 0,
                    icon: const Icon(Icons.history_rounded, size: 17),
                    label: Text(
                      '${l10n.activityTabLabel} (${c.activityLog.length})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  ButtonSegment<int>(
                    value: 1,
                    icon: const Icon(Icons.verified_user_outlined, size: 17),
                    label: Text(
                      l10n.checklistTabLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
                selected: {_sectionIndex},
                onSelectionChanged: (sel) {
                  setState(() => _sectionIndex = sel.first);
                },
              ),
            ),
            if (_sectionIndex == 0) ...[
              const SizedBox(width: 8),
              IconButton(
                onPressed: c.clearActivityLog,
                tooltip: l10n.clearBtn,
                icon: Icon(
                  Icons.delete_sweep_outlined,
                  color: tokens.textSecondary,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 14),
        if (_sectionIndex == 0) ...[
          TelemetryHistoryCard(controller: c),
          const SizedBox(height: 14),
          SizedBox(
            height: 290,
            child: ActivityEventList(events: c.activityLog),
          ),
          const SizedBox(height: 14),
          // Collapsible Raw Serial Console tucked cleanly for field debugging
          Card(
            child: Theme(
              data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                initiallyExpanded: c.isConsoleExpanded,
                onExpansionChanged: (_) => c.toggleConsoleExpanded(),
                tilePadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                leading: Icon(
                  Icons.terminal_rounded,
                  color: tokens.waterBlue,
                ),
                title: Text(
                  l10n.serialMonitorTitle,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: tokens.textPrimary,
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: tokens.surfaceRaised,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: tokens.border),
                      ),
                      child: Text(
                        '${c.serialLog.length}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: tokens.textSecondary,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      c.isConsoleExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: tokens.textSecondary,
                    ),
                  ],
                ),
                children: [
                  const Divider(),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        ChoiceChip(
                          label: Text(l10n.filterAll),
                          selected: _directionFilter == null,
                          onSelected: (_) =>
                              setState(() => _directionFilter = null),
                        ),
                        const SizedBox(width: 6),
                        ChoiceChip(
                          label: Text(l10n.filterRx),
                          selected: _directionFilter == SerialDirection.rx,
                          onSelected: (_) => setState(
                            () => _directionFilter = SerialDirection.rx,
                          ),
                        ),
                        const SizedBox(width: 6),
                        ChoiceChip(
                          label: Text(l10n.filterTx),
                          selected: _directionFilter == SerialDirection.tx,
                          onSelected: (_) => setState(
                            () => _directionFilter = SerialDirection.tx,
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: c.clearSerialConsole,
                          tooltip: l10n.clearBtn,
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            size: 20,
                            color: tokens.textSecondary,
                          ),
                        ),
                        for (final cmd in _quickCommands) ...[
                          ActionChip(
                            label: Text(
                              cmd,
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 11,
                              ),
                            ),
                            onPressed: () async {
                              final err = await c.sendRawSerialCommand(cmd);
                              if (context.mounted && err != null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(err)),
                                );
                              }
                            },
                          ),
                          const SizedBox(width: 6),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 250,
                    child: SerialMonitorTerminal(
                      entries: c.serialLog,
                      filterDirection: _directionFilter,
                      onSendCommand: (cmd) => c.sendRawSerialCommand(cmd),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          _TroubleshootingAndBugCard(controller: c),
          const SizedBox(height: 14),
          const _AboutBrandingCard(),
        ] else ...[
          _TroubleshootingAndBugCard(controller: c),
          const SizedBox(height: 14),
          _HardwareChecklistSection(controller: c),
          const SizedBox(height: 14),
          const _AboutBrandingCard(),
        ],
      ],
    );
  }
}

class _HardwareChecklistSection extends StatelessWidget {
  const _HardwareChecklistSection({required this.controller});

  final GreenhouseController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    const items = HardwareCheckItem.items;
    final doneCount = controller.completedChecklistCount;
    final totalCount = items.length;
    final allVerified = doneCount == totalCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: allVerified ? tokens.emeraldDim : tokens.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: allVerified ? tokens.emerald : tokens.border,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    allVerified
                        ? Icons.verified_rounded
                        : Icons.security_rounded,
                    color: allVerified ? tokens.emerald : tokens.amber,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.checklistHeader,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: tokens.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                l10n.checklistSub,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.38,
                  color: tokens.textSecondary,
                ),
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: totalCount == 0 ? 0 : doneCount / totalCount,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
                backgroundColor: tokens.surfaceRaised,
                color: allVerified ? tokens.emerald : tokens.waterBlue,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.checklistProgress(doneCount, totalCount),
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: allVerified ? tokens.emerald : tokens.textPrimary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        for (final item in items) ...[
          Card(
            child: CheckboxListTile(
              value: controller.checklistState[item.keyId] ?? false,
              onChanged: (val) =>
                  controller.toggleChecklistItem(item.keyId, val ?? false),
              activeColor: tokens.emerald,
              checkColor: tokens.onEmerald,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              controlAffinity: ListTileControlAffinity.leading,
              secondary: Icon(
                item.icon,
                color: (controller.checklistState[item.keyId] ?? false)
                    ? tokens.emerald
                    : tokens.amber,
              ),
              title: Text(
                item.title(l10n),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  item.description(l10n),
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.38,
                    color: tokens.textSecondary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 4),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.cable_rounded,
                      size: 19,
                      color: tokens.waterBlue,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.wiringDiagramTitle,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: tokens.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _PinLine(text: l10n.wiringUnoToEsp),
                const SizedBox(height: 6),
                _PinLine(text: l10n.wiringRelays),
                const SizedBox(height: 6),
                _PinLine(text: l10n.wiringSensors),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PinLine extends StatelessWidget {
  const _PinLine({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: tokens.terminalBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: tokens.border),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontFamily: 'monospace',
          height: 1.35,
          color: tokens.textPrimary,
        ),
      ),
    );
  }
}

class _TroubleshootingAndBugCard extends StatelessWidget {
  const _TroubleshootingAndBugCard({required this.controller});

  final GreenhouseController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);

    final quickTopics = <(AgroErrorCategory, IconData, String)>[
      (
        AgroErrorCategory.wifiUnreachable,
        Icons.wifi_off_rounded,
        l10n.helpTopicWifi,
      ),
      (
        AgroErrorCategory.bluetoothDisconnected,
        Icons.bluetooth_disabled_rounded,
        l10n.helpTopicBluetooth,
      ),
      (
        AgroErrorCategory.dryRunLockout,
        Icons.lock_outline_rounded,
        l10n.helpTopicDryRun,
      ),
      (
        AgroErrorCategory.staleTelemetry,
        Icons.sensors_off_rounded,
        l10n.helpTopicNoData,
      ),
      (
        AgroErrorCategory.commandTimeout,
        Icons.timer_off_outlined,
        l10n.helpTopicButtons,
      ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.support_agent_rounded, color: tokens.amber, size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.helpCenterTitle,
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: tokens.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              l10n.helpCenterSub,
              style: TextStyle(
                fontSize: 12.5,
                height: 1.38,
                color: tokens.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final topic in quickTopics)
                  ActionChip(
                    key: Key('help_topic_${topic.$1.name}'),
                    avatar: Icon(topic.$2, size: 16, color: tokens.waterBlue),
                    label: Text(
                      topic.$3,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: tokens.textPrimary,
                      ),
                    ),
                    backgroundColor: tokens.surfaceRaised,
                    side: BorderSide(color: tokens.border),
                    onPressed: () => ErrorHelpSheet.show(
                      context,
                      category: topic.$1,
                      controller: controller,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: const Key('open_bug_report_btn'),
                onPressed: () => BugReportSheet.show(context, controller),
                style: FilledButton.styleFrom(
                  backgroundColor: tokens.waterDeep,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(48),
                ),
                icon: const Icon(Icons.bug_report_outlined, size: 20),
                label: Text(
                  l10n.reportBugBtn,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AboutBrandingCard extends StatelessWidget {
  const _AboutBrandingCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            ClipOval(
              child: Image.asset(
                'assets/branding/agropulse_logo.png',
                key: const Key('about_app_logo'),
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: tokens.emerald.withValues(alpha: 0.16),
                  ),
                  child: Icon(Icons.eco_rounded, color: tokens.emerald, size: 32),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.appTitle,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: tokens.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    l10n.aboutTagline,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.35,
                      color: tokens.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'v${GreenhouseController.appVersion}',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: tokens.emerald,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
