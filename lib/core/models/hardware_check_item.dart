import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Interactive hardware protection & wiring check item.
@immutable
class HardwareCheckItem {
  const HardwareCheckItem({
    required this.keyId,
    required this.icon,
  });

  final String keyId;
  final IconData icon;

  String title(AppLocalizations l10n) => switch (keyId) {
        'level_shifter' => l10n.chkLevelShifterTitle,
        'flyback_diodes' => l10n.chkFlybackTitle,
        'external_power' => l10n.chkExternalPowerTitle,
        'waterproof_probes' => l10n.chkWaterproofTitle,
        'manual_buttons' => l10n.chkManualButtonsTitle,
        _ => keyId,
      };

  String description(AppLocalizations l10n) => switch (keyId) {
        'level_shifter' => l10n.chkLevelShifterDesc,
        'flyback_diodes' => l10n.chkFlybackDesc,
        'external_power' => l10n.chkExternalPowerDesc,
        'waterproof_probes' => l10n.chkWaterproofDesc,
        'manual_buttons' => l10n.chkManualButtonsDesc,
        _ => '',
      };

  static const List<HardwareCheckItem> items = [
    HardwareCheckItem(
      keyId: 'level_shifter',
      icon: Icons.electrical_services_rounded,
    ),
    HardwareCheckItem(
      keyId: 'flyback_diodes',
      icon: Icons.bolt_rounded,
    ),
    HardwareCheckItem(
      keyId: 'external_power',
      icon: Icons.battery_charging_full_rounded,
    ),
    HardwareCheckItem(
      keyId: 'waterproof_probes',
      icon: Icons.water_damage_rounded,
    ),
    HardwareCheckItem(
      keyId: 'manual_buttons',
      icon: Icons.radio_button_checked_rounded,
    ),
  ];
}
