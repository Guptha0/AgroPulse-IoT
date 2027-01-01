import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/theme.dart';
import '../../core/models/device_endpoint.dart';
import '../../core/models/mqtt_config.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';

enum ScannerSheetMode {
  bluetooth,
  wifi,
  cloud,
}

/// Focused modal sheets for Cloud Internet (MQTT), Local Wi-Fi (TCP), and Bluetooth (BLE / HC-05).
class DeviceScannerSheet extends StatefulWidget {
  const DeviceScannerSheet({super.key, required this.mode});

  final ScannerSheetMode mode;

  static Future<void> showBluetooth(
    BuildContext context,
    GreenhouseController controller,
  ) {
    return _showSheet(context, controller, ScannerSheetMode.bluetooth);
  }

  static Future<void> showWifi(
    BuildContext context,
    GreenhouseController controller,
  ) {
    return _showSheet(context, controller, ScannerSheetMode.wifi);
  }

  static Future<void> showCloud(
    BuildContext context,
    GreenhouseController controller,
  ) {
    return _showSheet(context, controller, ScannerSheetMode.cloud);
  }

  static Future<void> _showSheet(
    BuildContext context,
    GreenhouseController controller,
    ScannerSheetMode mode,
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
        child: DeviceScannerSheet(mode: mode),
      ),
    );
  }

  @override
  State<DeviceScannerSheet> createState() => _DeviceScannerSheetState();
}

class _DeviceScannerSheetState extends State<DeviceScannerSheet> {
  late final TextEditingController _hostController;
  late final TextEditingController _portController;
  late final TextEditingController _brokerController;
  late final TextEditingController _mqttPortController;
  late final TextEditingController _deviceIdController;
  late final TextEditingController _mqttUserController;
  late final TextEditingController _mqttPassController;
  late final TextEditingController _provSsidController;
  late final TextEditingController _provPassController;
  late bool _mqttUseTls;
  String? _bannerError;
  String? _bannerSuccess;
  bool _connecting = false;

  @override
  void initState() {
    super.initState();
    final controller = context.read<GreenhouseController>();
    final mqtt = controller.mqttConfig;
    _hostController = TextEditingController(
      text: controller.tcpHost.isNotEmpty ? controller.tcpHost : '192.168.4.1',
    );
    _portController = TextEditingController(
      text: '${controller.tcpPort > 0 ? controller.tcpPort : 8888}',
    );
    _brokerController = TextEditingController(text: mqtt.brokerHost);
    _mqttPortController = TextEditingController(text: '${mqtt.port}');
    _deviceIdController = TextEditingController(text: mqtt.deviceId);
    _mqttUserController = TextEditingController(text: mqtt.username);
    _mqttPassController = TextEditingController(text: mqtt.password);
    _provSsidController = TextEditingController();
    _provPassController = TextEditingController();
    _mqttUseTls = mqtt.useTls;
    if (widget.mode == ScannerSheetMode.bluetooth) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          controller.loadPairedBluetoothDevices();
        }
      });
    }
  }

  @override
  void dispose() {
    _hostController.dispose();
    _portController.dispose();
    _brokerController.dispose();
    _mqttPortController.dispose();
    _deviceIdController.dispose();
    _mqttUserController.dispose();
    _mqttPassController.dispose();
    _provSsidController.dispose();
    _provPassController.dispose();
    super.dispose();
  }

  Future<void> _startScan() async {
    setState(() => _bannerError = null);
    final err =
        await context.read<GreenhouseController>().scanForBluetoothDevices();
    if (mounted && err != null) {
      setState(() => _bannerError = err);
    }
  }

  Future<void> _connectEndpoint(DeviceEndpoint endpoint) async {
    setState(() {
      _bannerError = null;
      _connecting = true;
    });
    final err =
        await context.read<GreenhouseController>().connectToDevice(endpoint);
    if (!mounted) return;
    setState(() => _connecting = false);
    if (err != null) {
      setState(() => _bannerError = err);
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _connectWifiTcp(AppLocalizations l10n) async {
    final port = int.tryParse(_portController.text.trim()) ?? -1;
    setState(() {
      _bannerError = null;
      _bannerSuccess = null;
      _connecting = true;
    });
    final err = await context
        .read<GreenhouseController>()
        .connectWifiBridge(_hostController.text, port, l10n: l10n);
    if (!mounted) return;
    setState(() => _connecting = false);
    if (err != null) {
      setState(() => _bannerError = err);
    } else {
      Navigator.of(context).pop();
    }
  }

  MqttConfig _buildMqttConfigFromFields() {
    final port =
        int.tryParse(_mqttPortController.text.trim()) ?? (_mqttUseTls ? 8883 : 1883);
    return MqttConfig(
      brokerHost: _brokerController.text.trim(),
      port: port,
      useTls: _mqttUseTls,
      deviceId: _deviceIdController.text.trim(),
      username: _mqttUserController.text.trim(),
      password: _mqttPassController.text,
    );
  }

  Future<void> _connectCloudMqtt(AppLocalizations l10n) async {
    setState(() {
      _bannerError = null;
      _bannerSuccess = null;
      _connecting = true;
    });
    final cfg = _buildMqttConfigFromFields();
    final err = await context
        .read<GreenhouseController>()
        .connectCloudMqtt(cfg, l10n: l10n);
    if (!mounted) return;
    setState(() => _connecting = false);
    if (err != null) {
      setState(() => _bannerError = err);
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _provisionEsp32(AppLocalizations l10n) async {
    setState(() {
      _bannerError = null;
      _bannerSuccess = null;
      _connecting = true;
    });
    final err = await context.read<GreenhouseController>().provisionEsp32CloudWifi(
          ssid: _provSsidController.text,
          wifiPassword: _provPassController.text,
          mqttConfig: _buildMqttConfigFromFields(),
          l10n: l10n,
        );
    if (!mounted) return;
    setState(() {
      _connecting = false;
      if (err != null) {
        _bannerError = err;
      } else {
        _bannerSuccess = l10n.wifiSavedFeedback;
      }
    });
  }

  String _localizedTransportKind(TransportKind kind, AppLocalizations l10n) {
    return switch (kind) {
      TransportKind.bluetoothClassic ||
      TransportKind.bluetoothBle =>
        l10n.btConnectChipTitle,
      TransportKind.wifiTcp => l10n.wifiConnectChipTitle,
      TransportKind.mqttCloud => l10n.cloudConnectChipTitle,
      TransportKind.simulator => l10n.demoToggle,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final c = context.watch<GreenhouseController>();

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
            switch (widget.mode) {
              ScannerSheetMode.bluetooth =>
                _buildBluetoothSection(context, l10n, tokens, c),
              ScannerSheetMode.wifi =>
                _buildWifiSection(context, l10n, tokens, c),
              ScannerSheetMode.cloud =>
                _buildCloudSection(context, l10n, tokens, c),
            },
            if (_bannerSuccess != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: tokens.emeraldDim.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: tokens.emerald.withValues(alpha: 0.5),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      color: tokens.emerald,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _bannerSuccess!,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: tokens.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (_bannerError != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: tokens.amberDim.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: tokens.amber.withValues(alpha: 0.5),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: tokens.amber,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _bannerError!,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: tokens.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _connecting
                    ? null
                    : () async {
                        await c.setDemoMode(true);
                        if (context.mounted) Navigator.of(context).pop();
                      },
                icon: const Icon(Icons.science_outlined, size: 18),
                label: Text(l10n.runOfflineDemoBtn),
                style: OutlinedButton.styleFrom(
                  foregroundColor: tokens.waterBlue,
                  side: BorderSide(
                    color: tokens.waterBlue.withValues(alpha: 0.45),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBluetoothSection(
    BuildContext context,
    AppLocalizations l10n,
    AgroThemeTokens tokens,
    GreenhouseController c,
  ) {
    final devices = c.discoveredDevices;
    final lastKnown = c.lastKnownDevice != null &&
            c.lastKnownDevice!.kind != TransportKind.wifiTcp
        ? c.lastKnownDevice
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.bluetooth_connected_rounded,
              color: tokens.emerald,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.btSheetTitle,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: tokens.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            if (c.isScanning)
              TextButton(
                onPressed: () => c.stopBluetoothScan(),
                child: Text(l10n.stopScanBtn),
              )
            else
              FilledButton.icon(
                onPressed: _connecting ? null : _startScan,
                icon: const Icon(Icons.search_rounded, size: 18),
                label: Text(l10n.scanBtBtn),
                style: FilledButton.styleFrom(
                  backgroundColor: tokens.emerald,
                  foregroundColor: tokens.onEmerald,
                  minimumSize: const Size(0, 44),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          l10n.btSheetSubtitle,
          style: TextStyle(
            fontSize: 12.5,
            color: tokens.textSecondary,
          ),
        ),
        if (c.isScanning) ...[
          const SizedBox(height: 12),
          LinearProgressIndicator(
            color: tokens.emerald,
            backgroundColor: tokens.surfaceRaised,
          ),
        ],
        if (lastKnown != null && devices.isEmpty) ...[
          const SizedBox(height: 16),
          Text(
            l10n.lastPairedLabel,
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 0.6,
              fontWeight: FontWeight.w700,
              color: tokens.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          _DeviceTile(
            device: lastKnown,
            kindLabel: _localizedTransportKind(lastKnown.kind, l10n),
            pairedLabel: l10n.pairedBadge,
            busy: _connecting,
            onTap: () => _connectEndpoint(lastKnown),
          ),
        ],
        const SizedBox(height: 16),
        Text(
          l10n.bluetoothDevicesCount(devices.length),
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 0.6,
            fontWeight: FontWeight.w700,
            color: tokens.textMuted,
          ),
        ),
        const SizedBox(height: 8),
        if (devices.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: tokens.surfaceRaised,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: tokens.border),
            ),
            child: Text(
              l10n.noDevicesFoundHint,
              style: TextStyle(
                fontSize: 13,
                color: tokens.textSecondary,
              ),
            ),
          )
        else
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 240),
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: devices.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final dev = devices[index];
                return _DeviceTile(
                  device: dev,
                  kindLabel: _localizedTransportKind(dev.kind, l10n),
                  pairedLabel: l10n.pairedBadge,
                  busy: _connecting,
                  onTap: () => _connectEndpoint(dev),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildWifiSection(
    BuildContext context,
    AppLocalizations l10n,
    AgroThemeTokens tokens,
    GreenhouseController c,
  ) {
    final recents = c.recentWifiEndpoints;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.wifi_rounded,
              color: tokens.waterBlue,
              size: 24,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.wifiSheetTitle,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: tokens.textPrimary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          l10n.wifiSheetSubtitle,
          style: TextStyle(
            fontSize: 13,
            color: tokens.textSecondary,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: tokens.waterBlue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: tokens.waterBlue.withValues(alpha: 0.4),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.wifiHotspotCardTitle,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  color: tokens.waterBlue,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${l10n.wifiSsidHint}  ·  ${l10n.wifiPasswordHint}',
                style: TextStyle(
                  fontSize: 12.5,
                  fontFamily: 'monospace',
                  color: tokens.textPrimary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: TextField(
                key: const Key('wifi_host_input'),
                controller: _hostController,
                decoration: InputDecoration(
                  labelText: l10n.bridgeIpLabel,
                  hintText: '192.168.4.1',
                ),
                keyboardType: TextInputType.url,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: TextField(
                key: const Key('wifi_port_input'),
                controller: _portController,
                decoration: InputDecoration(
                  labelText: l10n.bridgePortLabel,
                  hintText: '8888',
                ),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        if (recents.isNotEmpty) ...[
          const SizedBox(height: 14),
          Text(
            l10n.recentWifiLabel,
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 0.6,
              fontWeight: FontWeight.w700,
              color: tokens.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final endpoint in recents)
                ActionChip(
                  avatar: Icon(
                    Icons.history_rounded,
                    size: 16,
                    color: tokens.waterBlue,
                  ),
                  label: Text(
                    '${endpoint.$1}:${endpoint.$2}',
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  backgroundColor: tokens.surfaceRaised,
                  side: BorderSide(color: tokens.border),
                  onPressed: () {
                    _hostController.text = endpoint.$1;
                    _portController.text = '${endpoint.$2}';
                  },
                ),
            ],
          ),
        ],
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            key: const Key('wifi_connect_now_btn'),
            onPressed: _connecting ? null : () => _connectWifiTcp(l10n),
            icon: _connecting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.wifi_tethering_rounded),
            label: Text(
              l10n.wifiConnectNowBtn,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: tokens.waterDeep,
              foregroundColor: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            key: const Key('wifi_open_settings_btn'),
            onPressed: () async {
              final opened = await c.openWifiSettings();
              if (!opened && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.wifiConnectHintManual)),
                );
              }
            },
            icon: const Icon(Icons.wifi_find_rounded, size: 18),
            label: Text(l10n.openWifiSettingsBtn),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.wifiConnectHintManual,
          style: TextStyle(
            fontSize: 12,
            height: 1.35,
            color: tokens.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildCloudSection(
    BuildContext context,
    AppLocalizations l10n,
    AgroThemeTokens tokens,
    GreenhouseController c,
  ) {
    final cloudPurple = tokens.purple;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.cloud_outlined, color: cloudPurple, size: 24),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.cloudSheetTitle,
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
          l10n.cloudSheetSubtitle,
          style: TextStyle(
            fontSize: 12.5,
            height: 1.35,
            color: tokens.textSecondary,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: TextField(
                key: const Key('mqtt_broker_input'),
                controller: _brokerController,
                decoration: InputDecoration(
                  labelText: l10n.mqttBrokerLabel,
                  hintText: 'broker.hivemq.com',
                ),
                keyboardType: TextInputType.url,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: TextField(
                key: const Key('mqtt_port_input'),
                controller: _mqttPortController,
                decoration: InputDecoration(
                  labelText: l10n.bridgePortLabel,
                  hintText: '8883',
                ),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        TextField(
          key: const Key('mqtt_device_id_input'),
          controller: _deviceIdController,
          decoration: InputDecoration(
            labelText: l10n.mqttDeviceIdLabel,
            hintText: 'agropulse-01',
          ),
        ),
        const SizedBox(height: 6),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _mqttUseTls,
          onChanged: (val) {
            setState(() {
              _mqttUseTls = val;
              final cur = _mqttPortController.text.trim();
              if (val && cur == '1883') {
                _mqttPortController.text = '8883';
              } else if (!val && cur == '8883') {
                _mqttPortController.text = '1883';
              }
            });
          },
          title: Text(
            l10n.mqttUseTlsLabel,
            style: TextStyle(fontSize: 13.5, color: tokens.textPrimary),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _mqttUserController,
                decoration: InputDecoration(labelText: l10n.mqttUserLabel),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _mqttPassController,
                obscureText: true,
                decoration: InputDecoration(labelText: l10n.mqttPassLabel),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            key: const Key('mqtt_connect_btn'),
            onPressed: _connecting ? null : () => _connectCloudMqtt(l10n),
            icon: _connecting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.cloud_done_rounded),
            label: Text(
              l10n.connectCloudBtn,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: cloudPurple,
              foregroundColor: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Provisioning farm router + MQTT credentials straight into ESP32 NVS
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: tokens.surfaceRaised,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: tokens.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.router_rounded,
                    color: tokens.emerald,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.espProvisionTitle,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: tokens.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                l10n.espProvisionSub,
                style: TextStyle(
                  fontSize: 12,
                  color: tokens.textSecondary,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                key: const Key('prov_ssid_input'),
                controller: _provSsidController,
                decoration: InputDecoration(labelText: l10n.routerSsidLabel),
              ),
              const SizedBox(height: 8),
              TextField(
                key: const Key('prov_pass_input'),
                controller: _provPassController,
                obscureText: true,
                decoration: InputDecoration(labelText: l10n.routerPassLabel),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  key: const Key('prov_send_btn'),
                  onPressed: _connecting ? null : () => _provisionEsp32(l10n),
                  icon: const Icon(Icons.save_alt_rounded, size: 18),
                  label: Text(l10n.sendToEsp32Btn),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: tokens.emerald,
                    side: BorderSide(
                      color: tokens.emerald.withValues(alpha: 0.5),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DeviceTile extends StatelessWidget {
  const _DeviceTile({
    required this.device,
    required this.kindLabel,
    required this.pairedLabel,
    required this.busy,
    required this.onTap,
  });

  final DeviceEndpoint device;
  final String kindLabel;
  final String pairedLabel;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = AgroThemeTokens.of(context);
    return Material(
      color: tokens.surfaceRaised,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: busy ? null : onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: device.isLikelyArduinoModule
                  ? tokens.emerald.withValues(alpha: 0.45)
                  : tokens.border,
            ),
          ),
          child: Row(
            children: [
              Icon(
                device.kind == TransportKind.bluetoothBle
                    ? Icons.bluetooth_audio_rounded
                    : Icons.bluetooth_rounded,
                color: device.isLikelyArduinoModule
                    ? tokens.emerald
                    : tokens.waterBlue,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            device.name,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: tokens.textPrimary,
                            ),
                          ),
                        ),
                        if (device.bonded) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: tokens.emerald.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              pairedLabel,
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w700,
                                color: tokens.emerald,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${device.address} · $kindLabel',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: tokens.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (device.rssi != null)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text(
                    '${device.rssi} dBm',
                    style: TextStyle(
                      fontSize: 11,
                      color: tokens.textSecondary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              Icon(
                Icons.chevron_right_rounded,
                color: tokens.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
