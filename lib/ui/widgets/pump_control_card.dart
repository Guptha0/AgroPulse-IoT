import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/models/telemetry_snapshot.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';

/// Farmer-friendly giant one-tap Pump Control Cards with clear AUTO/MANUAL toggle
/// and dry-run protection lock alerts.
class PumpControlCard extends StatelessWidget {
  const PumpControlCard({
    super.key,
    required this.controller,
  });

  final GreenhouseController controller;

  void _showToast(
    BuildContext context,
    String message, {
    bool isWarning = false,
  }) {
    final tokens = AgroThemeTokens.of(context);
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        backgroundColor:
            isWarning ? tokens.dangerDim : tokens.surfaceRaised,
        content: Row(
          children: [
            Icon(
              isWarning
                  ? Icons.warning_amber_rounded
                  : Icons.info_outline_rounded,
              color: isWarning ? tokens.amber : tokens.waterBlue,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  color: tokens.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _handleModeChange(
    BuildContext context,
    ControlMode targetMode,
    AppLocalizations l10n,
  ) async {
    final err = await controller.setMode(targetMode, l10n: l10n);
    if (context.mounted && err != null) {
      _showToast(context, err, isWarning: true);
    }
  }

  Future<void> _handlePump1Toggle(
    BuildContext context,
    bool nextValue,
    AppLocalizations l10n,
  ) async {
    final err = await controller.setPump1(nextValue, l10n: l10n);
    if (context.mounted && err != null) {
      _showToast(context, err, isWarning: true);
    }
  }

  Future<void> _handlePump2Toggle(
    BuildContext context,
    bool nextValue,
    AppLocalizations l10n,
  ) async {
    final err = await controller.setPump2(nextValue, l10n: l10n);
    if (context.mounted && err != null) {
      _showToast(context, err, isWarning: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final telemetry = controller.latestTelemetry;
    final config = controller.config;
    final linked = controller.connectionStatus.isLinkReady;
    final mode = controller.effectiveMode;
    final isManual = mode == ControlMode.manual;
    final dryRunLocked = telemetry?.isDryRunLocked ?? false;
    final pump1Known = telemetry?.hasPump1 ?? false;
    final pump2Known = telemetry?.hasPump2 ?? false;
    final pump1On = controller.effectivePump1On;
    final pump2On = controller.effectivePump2On;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.power_settings_new_rounded,
                  size: 20,
                  color: tokens.emerald,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.pumpControlTitle,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: tokens.textPrimary,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: (isManual ? tokens.amber : tokens.emerald)
                        .withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: (isManual ? tokens.amber : tokens.emerald)
                          .withValues(alpha: 0.45),
                    ),
                  ),
                  child: Text(
                    isManual ? l10n.modeBadgeManual : l10n.modeBadgeAuto,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: isManual ? tokens.amber : tokens.emerald,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: tokens.surfaceRaised,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: tokens.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _ModeOptionButton(
                      key: const Key('mode_auto_btn'),
                      label: l10n.modeAutoLabel,
                      subtitle: l10n.modeAutoSub,
                      icon: Icons.auto_mode_rounded,
                      selected: !isManual,
                      pending: controller.isModePending && mode == ControlMode.auto,
                      accent: tokens.emerald,
                      onTap: () =>
                          _handleModeChange(context, ControlMode.auto, l10n),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _ModeOptionButton(
                      key: const Key('mode_manual_btn'),
                      label: l10n.modeManualLabel,
                      subtitle: l10n.modeManualSub,
                      icon: Icons.touch_app_rounded,
                      selected: isManual,
                      pending: controller.isModePending && mode == ControlMode.manual,
                      accent: tokens.amber,
                      onTap: () =>
                          _handleModeChange(context, ControlMode.manual, l10n),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _BigPumpActionCard(
              key: const Key('pump1_control_tile'),
              buttonKey: const Key('pump1_action_btn'),
              title: l10n.pump1Title,
              subtitle: dryRunLocked
                  ? l10n.pump1SubLocked
                  : (isManual
                      ? l10n.pump1SubManual
                      : l10n.pump1SubAuto(
                          config.soilStartPct,
                          config.soilStopPct,
                        )),
              icon: Icons.shower_rounded,
              activeColor: tokens.emerald,
              onActiveColor: tokens.onEmerald,
              isOn: pump1On,
              pending: controller.isPump1Pending,
              enabled: linked && isManual && !dryRunLocked,
              lockedBySafety: dryRunLocked,
              statusBadgeText: dryRunLocked
                  ? l10n.pumpLocked
                  : (telemetry != null && !pump1Known && !controller.isPump1Pending
                      ? '--'
                      : (pump1On ? l10n.pumpRunning : l10n.pumpStopped)),
              actionButtonLabel: dryRunLocked
                  ? l10n.pumpLocked
                  : (pump1On ? l10n.turnOffWatering : l10n.turnOnWatering),
              onPressed: () => _handlePump1Toggle(context, !pump1On, l10n),
              onDisabledTap: () {
                if (!linked) {
                  _showToast(context, l10n.toastConnectFirst, isWarning: true);
                } else if (dryRunLocked) {
                  _showToast(context, l10n.toastDryRunLocked, isWarning: true);
                } else if (!isManual) {
                  _showToast(context, l10n.toastSwitchToManual);
                }
              },
            ),
            const SizedBox(height: 12),
            _BigPumpActionCard(
              key: const Key('pump2_control_tile'),
              buttonKey: const Key('pump2_action_btn'),
              title: l10n.pump2Title,
              subtitle: isManual ? l10n.pump2SubManual : l10n.pump2SubAuto,
              icon: Icons.water_rounded,
              activeColor: tokens.waterBlue,
              onActiveColor: Colors.white,
              isOn: pump2On,
              pending: controller.isPump2Pending,
              enabled: linked && isManual,
              lockedBySafety: false,
              statusBadgeText:
                  telemetry != null && !pump2Known && !controller.isPump2Pending
                      ? '--'
                      : (pump2On ? l10n.pumpRunning : l10n.pumpStopped),
              actionButtonLabel:
                  pump2On ? l10n.turnOffRefill : l10n.turnOnRefill,
              onPressed: () => _handlePump2Toggle(context, !pump2On, l10n),
              onDisabledTap: () {
                if (!linked) {
                  _showToast(context, l10n.toastConnectFirst, isWarning: true);
                } else if (!isManual) {
                  _showToast(context, l10n.toastSwitchToManual);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ModeOptionButton extends StatelessWidget {
  const _ModeOptionButton({
    super.key,
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.selected,
    this.pending = false,
    required this.accent,
    required this.onTap,
  });

  final String label;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final bool pending;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Material(
      color: selected ? accent.withValues(alpha: 0.16) : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 54),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selected
                    ? accent.withValues(alpha: 0.65)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (pending)
                  SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: accent,
                    ),
                  )
                else
                  Icon(
                    icon,
                    size: 20,
                    color: selected ? accent : tokens.textSecondary,
                  ),
                const SizedBox(width: 8),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: selected ? accent : tokens.textPrimary,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 11,
                          color: tokens.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BigPumpActionCard extends StatelessWidget {
  const _BigPumpActionCard({
    super.key,
    required this.buttonKey,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.activeColor,
    required this.onActiveColor,
    required this.isOn,
    this.pending = false,
    required this.enabled,
    required this.lockedBySafety,
    required this.statusBadgeText,
    required this.actionButtonLabel,
    required this.onPressed,
    required this.onDisabledTap,
  });

  final Key buttonKey;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color activeColor;
  final Color onActiveColor;
  final bool isOn;
  final bool pending;
  final bool enabled;
  final bool lockedBySafety;
  final String statusBadgeText;
  final String actionButtonLabel;
  final VoidCallback onPressed;
  final VoidCallback onDisabledTap;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    final badgeColor = lockedBySafety
        ? tokens.danger
        : (isOn ? activeColor : tokens.textMuted);
    final buttonBg = lockedBySafety
        ? tokens.dangerDim
        : (!enabled
            ? tokens.surface
            : (isOn ? tokens.danger : activeColor));
    final buttonFg = lockedBySafety
        ? tokens.danger
        : (!enabled
            ? tokens.textMuted
            : (isOn ? Colors.white : onActiveColor));

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: enabled ? null : onDisabledTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: tokens.surfaceRaised,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: lockedBySafety
                ? tokens.danger.withValues(alpha: 0.7)
                : (isOn
                    ? activeColor.withValues(alpha: 0.65)
                    : tokens.border),
            width: lockedBySafety || isOn ? 1.4 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    lockedBySafety ? Icons.lock_rounded : icon,
                    size: 24,
                    color: badgeColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: tokens.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.32,
                          color: lockedBySafety
                              ? tokens.danger
                              : tokens.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: badgeColor.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Text(
                    statusBadgeText,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: badgeColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: buttonKey,
                onPressed: pending
                    ? null
                    : (enabled ? onPressed : onDisabledTap),
                icon: pending
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: buttonFg,
                        ),
                      )
                    : Icon(
                        lockedBySafety
                            ? Icons.lock_outline_rounded
                            : (isOn
                                ? Icons.stop_circle_outlined
                                : Icons.play_circle_fill_rounded),
                        size: 22,
                      ),
                label: Text(
                  actionButtonLabel,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(54),
                  backgroundColor: buttonBg,
                  foregroundColor: buttonFg,
                  side: BorderSide(
                    color: lockedBySafety
                        ? tokens.danger.withValues(alpha: 0.65)
                        : (enabled ? Colors.transparent : tokens.border),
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
