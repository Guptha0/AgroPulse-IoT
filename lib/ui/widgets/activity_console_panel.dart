import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/theme.dart';
import '../../core/models/log_entry.dart';
import '../../l10n/app_localizations.dart';

/// Reusable timestamped Activity Log list localized dynamically via [AppLocalizations].
class ActivityEventList extends StatelessWidget {
  const ActivityEventList({super.key, required this.events});

  final List<ActivityEvent> events;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);

    if (events.isEmpty) {
      return Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: tokens.terminalBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: tokens.border),
        ),
        child: Text(
          l10n.noActivityYet,
          style: TextStyle(fontSize: 13, color: tokens.textMuted),
        ),
      );
    }

    final localeCode = Localizations.localeOf(context).languageCode;
    final formatter = DateFormat('h:mm a', localeCode);
    return Container(
      decoration: BoxDecoration(
        color: tokens.terminalBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: tokens.border),
      ),
      child: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: events.length,
        separatorBuilder: (_, _) => Divider(
          color: tokens.border.withValues(alpha: 0.45),
          height: 14,
        ),
        itemBuilder: (context, index) {
          final event = events[index];
          final (icon, color) = switch (event.category) {
            ActivityCategory.irrigation => (
                Icons.shower_rounded,
                tokens.emerald
              ),
            ActivityCategory.refill => (
                Icons.water_drop_rounded,
                tokens.waterBlue
              ),
            ActivityCategory.safety => (
                Icons.warning_amber_rounded,
                tokens.danger
              ),
            ActivityCategory.mode => (
                Icons.swap_horiz_rounded,
                tokens.amber
              ),
            ActivityCategory.config => (
                Icons.tune_rounded,
                tokens.emerald
              ),
            ActivityCategory.connection => (
                Icons.bluetooth_rounded,
                tokens.textSecondary
              ),
          };

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(icon, size: 17, color: color),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.38,
                      fontFamilyFallback: AgroPalette.scriptFallbacks,
                    ),
                    children: [
                      TextSpan(
                        text: '${formatter.format(event.timestamp)} — ',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: tokens.textSecondary,
                        ),
                      ),
                      TextSpan(
                        text: event.localizedMessage(l10n),
                        style: TextStyle(color: tokens.textPrimary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Reusable raw RX/TX monospace serial terminal with manual TX command input.
class SerialMonitorTerminal extends StatefulWidget {
  const SerialMonitorTerminal({
    super.key,
    required this.entries,
    required this.onSendCommand,
    this.filterDirection,
  });

  final List<SerialFrameEntry> entries;
  final Future<String?> Function(String command) onSendCommand;
  final SerialDirection? filterDirection;

  @override
  State<SerialMonitorTerminal> createState() => _SerialMonitorTerminalState();
}

class _SerialMonitorTerminalState extends State<SerialMonitorTerminal> {
  final TextEditingController _txController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _autoScroll = true;

  @override
  void didUpdateWidget(covariant SerialMonitorTerminal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_autoScroll && widget.entries.length != oldWidget.entries.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
        }
      });
    }
  }

  @override
  void dispose() {
    _txController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _submitCommand() async {
    final text = _txController.text.trim();
    if (text.isEmpty) return;
    final err = await widget.onSendCommand(text);
    if (!mounted) return;
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(err)),
      );
    } else {
      _txController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final filtered = widget.filterDirection == null
        ? widget.entries
        : widget.entries
            .where((e) => e.direction == widget.filterDirection)
            .toList();
    final localeCode = Localizations.localeOf(context).languageCode;
    final timeFormat = DateFormat('HH:mm:ss', localeCode);

    return Column(
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: tokens.terminalBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: tokens.border),
            ),
            child: filtered.isEmpty
                ? Center(
                    child: Text(
                      l10n.waitingSerialFrames,
                      style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'monospace',
                        color: tokens.textMuted,
                      ),
                    ),
                  )
                : Stack(
                    children: [
                      ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.fromLTRB(10, 10, 10, 32),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final entry = filtered[index];
                          final dirColor = switch (entry.direction) {
                            SerialDirection.rx => tokens.emerald,
                            SerialDirection.tx => tokens.amber,
                            SerialDirection.sys => tokens.waterBlue,
                          };
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: SelectableText.rich(
                              TextSpan(
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 11.5,
                                  height: 1.35,
                                ),
                                children: [
                                  TextSpan(
                                    text:
                                        '${timeFormat.format(entry.timestamp)} ',
                                    style: TextStyle(
                                      color: tokens.textMuted,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '[${entry.direction.label}] ',
                                    style: TextStyle(
                                      color: dirColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  TextSpan(
                                    text: entry.payload,
                                    style: TextStyle(
                                      color: tokens.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      Positioned(
                        right: 6,
                        bottom: 6,
                        child: InkWell(
                          onTap: () => setState(() => _autoScroll = !_autoScroll),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: tokens.surface.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: tokens.border),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _autoScroll
                                      ? Icons.vertical_align_bottom_rounded
                                      : Icons.pause_rounded,
                                  size: 13,
                                  color: _autoScroll
                                      ? tokens.emerald
                                      : tokens.textSecondary,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _autoScroll
                                      ? l10n.liveScroll
                                      : l10n.pausedScroll,
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    color: tokens.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _txController,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12.5,
                  color: tokens.textPrimary,
                ),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: l10n.sendSerialHint,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                ),
                onSubmitted: (_) => _submitCommand(),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: _submitCommand,
              style: FilledButton.styleFrom(
                backgroundColor: tokens.emerald,
                foregroundColor: tokens.onEmerald,
                minimumSize: const Size(64, 48),
              ),
              child: Text(
                l10n.txBtn,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
