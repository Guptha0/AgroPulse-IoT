import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';
import '../widgets/climate_telemetry_card.dart';
import '../widgets/device_scanner_sheet.dart';
import '../widgets/dry_run_alert_banner.dart';
import '../widgets/error_help_sheet.dart';
import '../widgets/farm_status_hero_card.dart';
import '../widgets/pump_control_card.dart';
import '../widgets/soil_moisture_gauge_card.dart';
import '../widgets/technical_details_card.dart';
import '../widgets/telemetry_history_card.dart';
import '../widgets/water_tank_level_card.dart';
import '../widgets/weather_et0_banner.dart';

/// Home tab designed for farmers: plain-language Traffic-Light Hero Banner,
/// hyperlocal Open-Meteo ET0 & rain-skip banner, live gauges, pump controls, and trends.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GreenhouseController>();
    final telemetry = controller.latestTelemetry;
    final linked = controller.connectionStatus.isLinkReady;
    final activeErr = controller.activeErrorCategory;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        FarmStatusHeroCard(
          telemetry: telemetry,
          config: controller.config,
          isLinked: linked,
        ),
        const SizedBox(height: 14),
        if (activeErr != null &&
            activeErr != AgroErrorCategory.dryRunLockout) ...[
          _ErrorRecoveryBanner(
            controller: controller,
            category: activeErr,
          ),
          const SizedBox(height: 14),
        ],
        WeatherEt0Banner(controller: controller),
        const SizedBox(height: 14),
        if (!linked && telemetry == null)
          _AwaitingHardwareBanner(
            onCloudTap: () => DeviceScannerSheet.showCloud(context, controller),
            onWifiTap: () => DeviceScannerSheet.showWifi(context, controller),
            onBluetoothTap: () =>
                DeviceScannerSheet.showBluetooth(context, controller),
            onDemoTap: () => controller.setDemoMode(true),
          ),
        if (telemetry != null && telemetry.isDryRunLocked) ...[
          DryRunAlertBanner(
            telemetry: telemetry,
            controller: controller,
          ),
          const SizedBox(height: 14),
        ],
        LayoutBuilder(
          builder: (context, constraints) {
            final twoColumn = constraints.maxWidth >= 560;
            if (twoColumn) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SoilMoistureGaugeCard(
                      telemetry: telemetry,
                      config: controller.config,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: WaterTankLevelCard(
                      telemetry: telemetry,
                      config: controller.config,
                    ),
                  ),
                ],
              );
            }
            return Column(
              children: [
                SoilMoistureGaugeCard(
                  telemetry: telemetry,
                  config: controller.config,
                ),
                const SizedBox(height: 14),
                WaterTankLevelCard(
                  telemetry: telemetry,
                  config: controller.config,
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 14),
        ClimateTelemetryCard(telemetry: telemetry),
        const SizedBox(height: 14),
        PumpControlCard(controller: controller),
        const SizedBox(height: 14),
        TelemetryHistoryCard(controller: controller),
        const SizedBox(height: 14),
        TechnicalDetailsCard(
          telemetry: telemetry,
          config: controller.config,
          lastRawPacket: controller.lastRawPacket,
          lastRawPacketAt: controller.lastRawPacketAt,
        ),
      ],
    );
  }
}

class _AwaitingHardwareBanner extends StatelessWidget {
  const _AwaitingHardwareBanner({
    required this.onCloudTap,
    required this.onWifiTap,
    required this.onBluetoothTap,
    required this.onDemoTap,
  });

  final VoidCallback onCloudTap;
  final VoidCallback onWifiTap;
  final VoidCallback onBluetoothTap;
  final VoidCallback onDemoTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tokens.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tokens.emerald.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.sensors_rounded,
                size: 20,
                color: tokens.emerald,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.awaitingTitle,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: tokens.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.awaitingBody,
            style: TextStyle(
              fontSize: 13,
              height: 1.38,
              color: tokens.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: onCloudTap,
                  icon: const Icon(Icons.cloud_outlined, size: 16),
                  label: Text(
                    l10n.cloudConnectChipTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: tokens.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: FilledButton.icon(
                  onPressed: onWifiTap,
                  icon: const Icon(Icons.wifi_rounded, size: 16),
                  label: Text(
                    l10n.wifiConnectChipTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: tokens.waterDeep,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: FilledButton.icon(
                  onPressed: onBluetoothTap,
                  icon: const Icon(Icons.bluetooth_rounded, size: 16),
                  label: Text(
                    l10n.btConnectChipTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: tokens.emerald,
                    foregroundColor: tokens.onEmerald,
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onDemoTap,
              icon: const Icon(Icons.science_outlined, size: 18),
              label: Text(l10n.startDemoBtn),
              style: OutlinedButton.styleFrom(
                foregroundColor: tokens.waterBlue,
                side: BorderSide(
                  color: tokens.waterBlue.withValues(alpha: 0.55),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorRecoveryBanner extends StatelessWidget {
  const _ErrorRecoveryBanner({
    required this.controller,
    required this.category,
  });

  final GreenhouseController controller;
  final AgroErrorCategory category;

  String _titleFor(AppLocalizations l10n) {
    return switch (category) {
      AgroErrorCategory.wifiUnreachable => l10n.errHelpWifiTitle,
      AgroErrorCategory.bluetoothDisconnected => l10n.errHelpBtTitle,
      AgroErrorCategory.dryRunLockout => l10n.errHelpDryRunTitle,
      AgroErrorCategory.staleTelemetry ||
      AgroErrorCategory.malformedFrame =>
        l10n.errHelpStaleTitle,
      AgroErrorCategory.commandTimeout => l10n.errHelpTimeoutTitle,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);

    return Container(
      key: const Key('error_recovery_banner'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tokens.amberDim,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tokens.amber.withValues(alpha: 0.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              controller.isSelfHealing
                  ? SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: tokens.amber,
                      ),
                    )
                  : Icon(
                      Icons.warning_amber_rounded,
                      color: tokens.amber,
                      size: 20,
                    ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  controller.isSelfHealing
                      ? l10n.selfHealingStatus
                      : _titleFor(l10n),
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: tokens.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          if (controller.lastError != null &&
              controller.lastError!.trim().isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              controller.lastError!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                color: tokens.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                key: const Key('error_retry_btn'),
                onPressed: controller.isSelfHealing
                    ? null
                    : () => controller.retryFixNow(),
                style: FilledButton.styleFrom(
                  backgroundColor: tokens.emerald,
                  foregroundColor: tokens.onEmerald,
                  minimumSize: const Size(0, 38),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                icon: const Icon(Icons.refresh_rounded, size: 17),
                label: Text(l10n.fixRetryBtn),
              ),
              OutlinedButton.icon(
                key: const Key('error_help_btn'),
                onPressed: () => ErrorHelpSheet.show(
                  context,
                  category: category,
                  controller: controller,
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: tokens.textPrimary,
                  side: BorderSide(color: tokens.border),
                  minimumSize: const Size(0, 38),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                icon: const Icon(Icons.help_outline_rounded, size: 17),
                label: Text(l10n.howToFixBtn),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
