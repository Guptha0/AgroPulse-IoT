import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/theme.dart';
import '../../core/models/device_endpoint.dart';
import '../../l10n/app_localizations.dart';
import '../../services/transport/simulated_greenhouse_transport.dart';
import '../../state/greenhouse_controller.dart';
import 'device_scanner_sheet.dart';

/// Persistent top header bar featuring equal first-class Bluetooth & Wi-Fi
/// connection controls, active transport badge, Language Selector Pill, and Demo toggle.
class ConnectionStatusBar extends StatefulWidget {
  const ConnectionStatusBar({super.key, required this.controller});

  final GreenhouseController controller;

  @override
  State<ConnectionStatusBar> createState() => _ConnectionStatusBarState();
}

class _ConnectionStatusBarState extends State<ConnectionStatusBar> {
  Timer? _ageTimer;
  bool _rawDebugExpanded = false;

  @override
  void initState() {
    super.initState();
    _ageTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && widget.controller.lastUpdatedAt != null) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _ageTimer?.cancel();
    super.dispose();
  }

  String _nativeLanguageLabel(Locale locale, AppLocalizations l10n) {
    return switch (locale.languageCode) {
      'kn' => l10n.langKannada,
      'hi' => l10n.langHindi,
      'te' => l10n.langTelugu,
      _ => l10n.langEnglish,
    };
  }

  String _localizedStatusLabel(
    ConnectionStatus status,
    AppLocalizations l10n,
  ) {
    return switch (status) {
      ConnectionStatus.connected => l10n.statusConnected,
      ConnectionStatus.demo => l10n.statusDemo,
      ConnectionStatus.scanning => l10n.statusScanning,
      ConnectionStatus.connecting => l10n.statusConnecting,
      ConnectionStatus.disconnected => l10n.statusDisconnected,
      ConnectionStatus.error => l10n.statusError,
    };
  }

  String _localizedScenarioLabel(
    DemoScenario scenario,
    AppLocalizations l10n,
  ) {
    return switch (scenario) {
      DemoScenario.normal => l10n.presetBalanced,
      DemoScenario.drySoil => l10n.presetDrySoil,
      DemoScenario.emptyTankDryRun => l10n.presetEmptyTank,
      DemoScenario.wetSoil => l10n.presetWetSoil,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final c = widget.controller;
    final status = c.connectionStatus;
    final device = c.connectedDevice;
    final lastUpdated = c.lastUpdatedAt;

    final isCloudActive = status == ConnectionStatus.connected &&
        device?.kind == TransportKind.mqttCloud;
    final isWifiActive = status == ConnectionStatus.connected &&
        device?.kind == TransportKind.wifiTcp;
    final isBtActive = status == ConnectionStatus.connected &&
        (device?.kind == TransportKind.bluetoothClassic ||
            device?.kind == TransportKind.bluetoothBle);

    final cloudColor = tokens.purple;
    final statusColor = switch (status) {
      ConnectionStatus.connected => isCloudActive
          ? cloudColor
          : (isWifiActive ? tokens.waterBlue : tokens.emerald),
      ConnectionStatus.demo => tokens.waterBlue,
      ConnectionStatus.scanning || ConnectionStatus.connecting => tokens.amber,
      ConnectionStatus.error => tokens.danger,
      ConnectionStatus.disconnected => tokens.textMuted,
    };

    final ageSeconds = lastUpdated == null
        ? null
        : DateTime.now().difference(lastUpdated).inSeconds;
    final isStale = c.isTelemetryStale ||
        (status.isLinkReady && ageSeconds != null && ageSeconds > 4);

    final subtitle = c.isSelfHealing
        ? l10n.selfHealingStatus
        : (c.isAutoReconnecting && status != ConnectionStatus.connected
            ? l10n.reconnectingStatus(
                c.reconnectAttempts,
                GreenhouseController.maxReconnectAttempts,
              )
            : switch (status) {
                ConnectionStatus.connected => isCloudActive
                    ? l10n.connectedViaCloud(c.mqttConfig.cleanDeviceId)
                    : (isWifiActive
                        ? l10n.connectedViaWifi(device?.address ?? c.tcpHost)
                        : l10n.connectedViaBluetooth(
                            device?.name ?? 'AgroPulse-ESP32',
                          )),
                ConnectionStatus.demo => l10n.connectSubtitleDemo,
                ConnectionStatus.connecting =>
                  l10n.connectSubtitleConnecting(device?.name ?? l10n.appTitle),
                ConnectionStatus.scanning => l10n.connectSubtitleScanning,
                ConnectionStatus.error => c.lastError ?? l10n.statusError,
                ConnectionStatus.disconnected => l10n.connectSubtitleOffline,
              });

    final localeCode = Localizations.localeOf(context).languageCode;
    final formattedTime = lastUpdated == null
        ? ''
        : DateFormat('HH:mm:ss', localeCode).format(lastUpdated);
    final updatedText = lastUpdated == null
        ? l10n.noTelemetryYet
        : (c.isTelemetryStale
            ? l10n.staleDataWarning(ageSeconds ?? 4)
            : (ageSeconds == 0
                ? l10n.updatedLive(formattedTime)
                : l10n.updatedSecondsAgo(formattedTime, ageSeconds ?? 0)));

    return Container(
      decoration: BoxDecoration(
        color: tokens.surface,
        border: Border(
          bottom: BorderSide(color: tokens.border, width: 1),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top logo + identity + active transport badge + Language Pill + Signal
            Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClipOval(
                      child: Image.asset(
                        'assets/branding/agropulse_logo.png',
                        key: const Key('header_app_logo'),
                        width: 34,
                        height: 34,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: tokens.emerald.withValues(alpha: 0.2),
                          ),
                          child: Icon(
                            Icons.eco_rounded,
                            size: 20,
                            color: tokens.emerald,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: -1,
                      bottom: -1,
                      child: _StatusBeacon(
                        color: statusColor,
                        pulse: status.isLinkReady,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            device?.name ?? l10n.appTitle,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: tokens.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          _StatusChip(
                            label: _localizedStatusLabel(status, l10n),
                            color: statusColor,
                          ),
                          if (isCloudActive && c.cloudDeviceOnline != null)
                            _StatusChip(
                              label: c.cloudDeviceOnline!
                                  ? l10n.cloudDeviceOnlineBadge
                                  : l10n.cloudDeviceOfflineBadge,
                              color: c.cloudDeviceOnline!
                                  ? tokens.emerald
                                  : tokens.danger,
                            ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          if (c.isSelfHealing) ...[
                            SizedBox(
                              width: 11,
                              height: 11,
                              child: CircularProgressIndicator(
                                strokeWidth: 1.8,
                                color: tokens.amber,
                              ),
                            ),
                            const SizedBox(width: 5),
                          ],
                          Expanded(
                            child: Text(
                              subtitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: (c.isSelfHealing ||
                                        (c.isAutoReconnecting &&
                                            status != ConnectionStatus.connected))
                                    ? tokens.amber
                                    : (status == ConnectionStatus.connected
                                        ? statusColor
                                        : tokens.textSecondary),
                                fontWeight: status == ConnectionStatus.connected ||
                                        c.isAutoReconnecting ||
                                        c.isSelfHealing
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                PopupMenuButton<Locale>(
                  key: const Key('language_selector_pill'),
                  tooltip: l10n.selectLanguage,
                  color: tokens.surfaceRaised,
                  initialValue: c.locale,
                  onSelected: (locale) => c.setLocale(locale),
                  itemBuilder: (context) => [
                    for (final loc in GreenhouseController.supportedLocales)
                      PopupMenuItem<Locale>(
                        value: loc,
                        height: 48,
                        child: Row(
                          children: [
                            Icon(
                              c.locale == loc
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              size: 18,
                              color: c.locale == loc
                                  ? tokens.emerald
                                  : tokens.textMuted,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              _nativeLanguageLabel(loc, l10n),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: c.locale == loc
                                    ? FontWeight.w800
                                    : FontWeight.w500,
                                color: tokens.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: tokens.emerald.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: tokens.emerald.withValues(alpha: 0.55),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.translate_rounded,
                          size: 15,
                          color: tokens.emerald,
                        ),
                        const SizedBox(width: 4),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 68),
                          child: Text(
                            _nativeLanguageLabel(c.locale, l10n),
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: tokens.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 1),
                        Icon(
                          Icons.arrow_drop_down_rounded,
                          size: 16,
                          color: tokens.emerald,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                _SignalIndicator(
                  active: status.isLinkReady,
                  rssi: c.signalRssi,
                  bars: status.isLinkReady ? _barsFromRssi(c.signalRssi) : 0,
                ),
              ],
            ),
            const SizedBox(height: 9),
            // 3-Mode Connection Bar: Cloud (Long-Range), Local Wi-Fi, Bluetooth
            Row(
              children: [
                Expanded(
                  child: _DualTransportButton(
                    key: const Key('header_cloud_button'),
                    icon: Icons.cloud_outlined,
                    title: l10n.cloudConnectChipTitle,
                    subtitle: l10n.cloudConnectChipSub,
                    accentColor: cloudColor,
                    active: isCloudActive,
                    onTap: () => DeviceScannerSheet.showCloud(context, c),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: _DualTransportButton(
                    key: const Key('header_wifi_button'),
                    icon: Icons.wifi_rounded,
                    title: l10n.wifiConnectChipTitle,
                    subtitle: l10n.wifiLocalSub,
                    accentColor: tokens.waterBlue,
                    active: isWifiActive,
                    onTap: () => DeviceScannerSheet.showWifi(context, c),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: _DualTransportButton(
                    key: const Key('header_bluetooth_button'),
                    icon: Icons.bluetooth_rounded,
                    title: l10n.btConnectChipTitle,
                    subtitle: l10n.btConnectChipSub,
                    accentColor: tokens.emerald,
                    active: isBtActive,
                    onTap: () => DeviceScannerSheet.showBluetooth(context, c),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Telemetry freshness + Demo Mode switch + Disconnect button
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  isStale ? Icons.warning_amber_rounded : Icons.schedule_rounded,
                  size: 14,
                  color: isStale ? tokens.amber : tokens.textMuted,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    updatedText,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      fontFeatures: const [FontFeature.tabularFigures()],
                      color: isStale ? tokens.amber : tokens.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  flex: 0,
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    alignment: WrapAlignment.end,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Tooltip(
                        message: l10n.refreshTooltip,
                        child: Material(
                          color: tokens.surfaceRaised,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                            side: BorderSide(color: tokens.border),
                          ),
                          child: InkWell(
                            key: const Key('header_refresh_button'),
                            borderRadius: BorderRadius.circular(18),
                            onTap: () => c.refreshNow(),
                            child: Padding(
                              padding: const EdgeInsets.all(6),
                              child: Icon(
                                Icons.refresh_rounded,
                                size: 17,
                                color: tokens.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: c.isDemoMode
                              ? tokens.waterBlue.withValues(alpha: 0.14)
                              : tokens.surfaceRaised,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: c.isDemoMode
                                ? tokens.waterBlue.withValues(alpha: 0.5)
                                : tokens.border,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              l10n.demoToggle,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: c.isDemoMode
                                    ? tokens.waterBlue
                                    : tokens.textSecondary,
                              ),
                            ),
                            const SizedBox(width: 5),
                            SizedBox(
                              height: 24,
                              width: 40,
                              child: FittedBox(
                                fit: BoxFit.contain,
                                child: Switch(
                                  value: c.isDemoMode,
                                  onChanged: (val) => c.setDemoMode(val),
                                  activeThumbColor: Colors.white,
                                  activeTrackColor: tokens.waterDeep,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (status == ConnectionStatus.connected ||
                          status == ConnectionStatus.connecting ||
                          c.isAutoReconnecting)
                        OutlinedButton.icon(
                          onPressed: () => c.disconnect(),
                          icon: const Icon(Icons.link_off_rounded, size: 15),
                          label: Text(l10n.disconnectBtn),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: tokens.danger,
                            side: BorderSide(
                              color: tokens.danger.withValues(alpha: 0.5),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            minimumSize: const Size(0, 34),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            textStyle: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            if (c.isDemoMode) ...[
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Text(
                      l10n.simPresetLabel,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: tokens.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    for (final scenario in DemoScenario.values) ...[
                      ChoiceChip(
                        label: Text(_localizedScenarioLabel(scenario, l10n)),
                        selected: c.activeDemoScenario == scenario,
                        onSelected: (_) => c.applyDemoScenario(scenario),
                        visualDensity: VisualDensity.compact,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        labelStyle: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: c.activeDemoScenario == scenario
                              ? tokens.waterBlue
                              : tokens.textSecondary,
                        ),
                        selectedColor: tokens.waterBlue.withValues(alpha: 0.16),
                        backgroundColor: tokens.surfaceRaised,
                        side: BorderSide(
                          color: c.activeDemoScenario == scenario
                              ? tokens.waterBlue.withValues(alpha: 0.6)
                              : tokens.border,
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                  ],
                ),
              ),
            ],
            if (status == ConnectionStatus.connected ||
                (c.lastRawPacket != null &&
                    c.lastRawPacket!.trimLeft().startsWith('{'))) ...[
              const SizedBox(height: 6),
              InkWell(
                key: const Key('live_raw_debug_strip'),
                borderRadius: BorderRadius.circular(8),
                onTap: () =>
                    setState(() => _rawDebugExpanded = !_rawDebugExpanded),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: tokens.terminalBg,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: tokens.border),
                  ),
                  child: Row(
                    crossAxisAlignment: _rawDebugExpanded
                        ? CrossAxisAlignment.start
                        : CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.terminal_rounded,
                        size: 12,
                        color: c.lastRawPacket != null
                            ? tokens.emerald
                            : tokens.textMuted,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        c.lastRawPacketAt == null
                            ? '--:--:--'
                            : DateFormat('HH:mm:ss', localeCode)
                                .format(c.lastRawPacketAt!),
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: tokens.textMuted,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          c.lastRawPacket ?? l10n.waitingJsonPacket,
                          maxLines: _rawDebugExpanded ? 4 : 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 10.5,
                            color: c.lastRawPacket != null
                                ? tokens.textPrimary
                                : tokens.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  int _barsFromRssi(int? rssi) {
    if (rssi == null) return 3;
    if (rssi >= -55) return 4;
    if (rssi >= -67) return 3;
    if (rssi >= -78) return 2;
    if (rssi >= -90) return 1;
    return 0;
  }
}

class _DualTransportButton extends StatelessWidget {
  const _DualTransportButton({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Material(
      color: active
          ? accentColor.withValues(alpha: 0.16)
          : tokens.surfaceRaised,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          constraints: const BoxConstraints(minHeight: 50),
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: active ? accentColor : tokens.border,
              width: active ? 1.4 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(4.5),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 15, color: accentColor),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: active ? accentColor : tokens.textPrimary,
                      ),
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 9.5,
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
    );
  }
}

class _StatusBeacon extends StatelessWidget {
  const _StatusBeacon({required this.color, required this.pulse});

  final Color color;
  final bool pulse;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 11,
      height: 11,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: pulse
            ? [
                BoxShadow(
                  color: color.withValues(alpha: 0.65),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _SignalIndicator extends StatelessWidget {
  const _SignalIndicator({
    required this.active,
    required this.rssi,
    required this.bars,
  });

  final bool active;
  final int? rssi;
  final int bars;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    final activeColor = bars >= 3
        ? tokens.emerald
        : (bars >= 2 ? tokens.amber : tokens.danger);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
      decoration: BoxDecoration(
        color: tokens.surfaceRaised,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: tokens.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(4, (idx) {
              final lit = active && idx < bars;
              return Container(
                width: 3,
                height: 5.0 + (idx * 3.0),
                margin: const EdgeInsets.symmetric(horizontal: 1),
                decoration: BoxDecoration(
                  color: lit
                      ? activeColor
                      : tokens.textMuted.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(1.5),
                ),
              );
            }),
          ),
          if (active && rssi != null) ...[
            const SizedBox(width: 4),
            Text(
              '${rssi}dBm',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: tokens.textSecondary,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
