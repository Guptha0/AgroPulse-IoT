import 'dart:async';
import 'dart:collection';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'
    show MethodChannel, MissingPluginException, PlatformException;

import '../core/models/crop_guide.dart';
import '../core/models/device_endpoint.dart';
import '../core/models/hardware_check_item.dart';
import '../core/models/log_entry.dart';
import '../core/models/mqtt_config.dart';
import '../core/models/telemetry_snapshot.dart';
import '../core/models/threshold_config.dart';
import '../core/models/weather_models.dart';
import '../core/protocol/serial_protocol.dart';
import '../l10n/app_localizations.dart';
import '../services/agronomy/online_advisory_service.dart';
import '../services/network/connectivity_service.dart';
import '../services/storage/settings_repository.dart';
import '../services/storage/telemetry_history_repository.dart';
import '../services/transport/bluetooth_serial_transport.dart';
import '../services/transport/greenhouse_transport.dart';
import '../services/transport/mqtt_cloud_transport.dart';
import '../services/transport/simulated_greenhouse_transport.dart';
import '../services/transport/wifi_tcp_transport.dart';
import '../services/weather/open_meteo_service.dart';

/// Categories used for contextual error self-recovery & in-app troubleshooting.
enum AgroErrorCategory {
  wifiUnreachable,
  bluetoothDisconnected,
  dryRunLockout,
  staleTelemetry,
  commandTimeout,
  malformedFrame,
}

/// Central application state coordinator for telemetry, hybrid local/cloud
/// transports, live ET0 weather, history charts, custom crops, localization, and safety rules.
class GreenhouseController extends ChangeNotifier {
  GreenhouseController({
    BluetoothSerialTransport? bluetoothTransport,
    GreenhouseTransport? wifiTransport,
    MqttCloudTransport? mqttTransport,
    SimulatedGreenhouseTransport? simulatorTransport,
    SettingsRepository? settingsRepository,
    TelemetryHistoryRepository? historyRepository,
    ConnectivityService? connectivityService,
    OpenMeteoService? openMeteoService,
    OnlineAdvisoryService? advisoryService,
    bool autoLoadSettings = true,
    this.staleTelemetryTimeout = const Duration(seconds: 4),
    this.reconnectBaseDelay = const Duration(seconds: 3),
    this.commandTimeout = const Duration(seconds: 3),
    this.selfHealCooldown = const Duration(seconds: 8),
    Locale initialLocale = const Locale('en'),
    ThemeMode initialThemeMode = ThemeMode.system,
  })  : _bluetoothTransport = bluetoothTransport ?? BluetoothSerialTransport(),
        _wifiTransport = wifiTransport ?? WifiTcpTransport(),
        _mqttTransport = mqttTransport ?? MqttCloudTransport(),
        _simulatorTransport =
            simulatorTransport ?? SimulatedGreenhouseTransport(),
        _settingsRepository = settingsRepository ?? SettingsRepository(),
        _historyRepository = historyRepository ?? TelemetryHistoryRepository(),
        _connectivityService = connectivityService ?? ConnectivityService(),
        _openMeteoService = openMeteoService ?? OpenMeteoService(),
        _advisoryService = advisoryService ?? OnlineAdvisoryService(),
        _locale = initialLocale,
        _themeMode = initialThemeMode {
    _bindDiscoveryStreams();
    if (autoLoadSettings) {
      unawaited(initialize());
    }
  }

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('kn'),
    Locale('hi'),
    Locale('te'),
  ];

  final Duration staleTelemetryTimeout;
  final Duration reconnectBaseDelay;
  final Duration commandTimeout;
  final Duration selfHealCooldown;

  static const String appVersion = '1.0.0+1';
  static const int maxReconnectAttempts = 5;
  static const MethodChannel _diagnosticsChannel =
      MethodChannel('com.greenhouse.iot/diagnostics');
  static const int _maxActivityEntries = 200;
  static const int _maxSerialEntries = 400;
  static const int _maxTrendSamples = 36;

  static const DeviceEndpoint demoEndpoint = DeviceEndpoint(
    id: 'sim-uno-01',
    name: 'AgroPulse Demo Box',
    address: 'SIMULATED:9600',
    kind: TransportKind.simulator,
    bonded: true,
    rssi: -52,
  );

  final BluetoothSerialTransport _bluetoothTransport;
  final GreenhouseTransport _wifiTransport;
  final MqttCloudTransport _mqttTransport;
  final SimulatedGreenhouseTransport _simulatorTransport;
  final SettingsRepository _settingsRepository;
  final TelemetryHistoryRepository _historyRepository;
  final ConnectivityService _connectivityService;
  final OpenMeteoService _openMeteoService;
  final OnlineAdvisoryService _advisoryService;

  GreenhouseTransport? _activeTransport;
  StreamSubscription<String>? _lineSub;
  StreamSubscription<ConnectionStatus>? _statusSub;
  StreamSubscription<int?>? _rssiSub;
  StreamSubscription<String>? _errorSub;
  StreamSubscription<DeviceEndpoint>? _discoveryDeviceSub;
  StreamSubscription<bool>? _discoveryStateSub;
  StreamSubscription<bool?>? _cloudDeviceOnlineSub;
  StreamSubscription<bool>? _connectivitySub;

  Locale _locale;
  ThemeMode _themeMode;
  ThresholdConfig _config = const ThresholdConfig();
  MqttConfig _mqttConfig = const MqttConfig();
  FarmLocation _farmLocation = FarmLocation.defaultLocation;
  WeatherForecastSnapshot? _weatherForecast;
  bool _isWeatherLoading = false;
  bool? _cloudDeviceOnline;
  final Map<String, OnlineCropAdvisory> _cropAdvisories = {};
  TelemetrySnapshot? _latestTelemetry;
  TelemetrySnapshot? _previousTelemetry;
  ConnectionStatus _connectionStatus = ConnectionStatus.disconnected;
  DeviceEndpoint? _connectedDevice;
  DeviceEndpoint? _lastKnownDevice;
  int? _signalRssi;
  DateTime? _lastUpdatedAt;
  String? _lastRawPacket;
  DateTime? _lastRawPacketAt;
  bool _isDemoMode = false;
  bool _isScanning = false;
  bool _isConsoleExpanded = false;
  String? _lastError;
  String _tcpHost = '192.168.4.1';
  int _tcpPort = 8888;
  List<(String, int)> _recentWifiEndpoints = const [('192.168.4.1', 8888)];
  DemoScenario _activeDemoScenario = DemoScenario.normal;
  bool _isTelemetryStale = false;
  Timer? _staleWatchdogTimer;
  bool _autoReconnectEnabled = true;
  bool _userRequestedDisconnect = false;
  int _reconnectAttempts = 0;
  bool _isAutoReconnecting = false;
  Timer? _reconnectTimer;
  DeviceEndpoint? _reconnectTarget;
  int _lastScheduledReconnectOpId = -1;
  bool _isSelfHealing = false;
  AgroErrorCategory? _activeErrorCategory;
  DateTime? _lastSelfHealAt;
  int _consecutiveMalformedLines = 0;
  bool _pendingMode = false;
  bool _pendingPump1 = false;
  bool _pendingPump2 = false;
  ControlMode? _optimisticMode;
  DateTime? _optimisticModeUntil;
  bool? _optimisticPump1;
  DateTime? _optimisticPump1Until;
  bool? _optimisticPump2;
  DateTime? _optimisticPump2Until;
  List<CustomCropInput> _customCrops = [];
  bool _disposed = false;
  int _connectionOpId = 0;

  @override
  void notifyListeners() {
    if (!_disposed) {
      super.notifyListeners();
    }
  }

  void _safeNotify() => notifyListeners();

  void _clearOptimisticState() {
    _pendingMode = false;
    _pendingPump1 = false;
    _pendingPump2 = false;
    _optimisticMode = null;
    _optimisticModeUntil = null;
    _optimisticPump1 = null;
    _optimisticPump1Until = null;
    _optimisticPump2 = null;
    _optimisticPump2Until = null;
  }

  void _clearLiveTelemetryState() {
    _latestTelemetry = null;
    _previousTelemetry = null;
    _lastUpdatedAt = null;
    _lastRawPacket = null;
    _lastRawPacketAt = null;
    _isTelemetryStale = false;
    _consecutiveMalformedLines = 0;
    _clearOptimisticState();
  }

  final Map<String, DeviceEndpoint> _discoveredMap = {};
  final Map<String, bool> _checklistState = {
    for (final item in HardwareCheckItem.items) item.keyId: false,
  };
  final ListQueue<ActivityEvent> _activityLog = ListQueue<ActivityEvent>();
  final ListQueue<SerialFrameEntry> _serialLog = ListQueue<SerialFrameEntry>();
  final ListQueue<int> _soilHistory = ListQueue<int>();
  final ListQueue<int> _tankHistory = ListQueue<int>();

  Locale get locale => _locale;
  ThresholdConfig get config => _config;
  TelemetrySnapshot? get latestTelemetry => _latestTelemetry;
  ConnectionStatus get connectionStatus => _connectionStatus;
  DeviceEndpoint? get connectedDevice => _connectedDevice;
  DeviceEndpoint? get lastKnownDevice => _lastKnownDevice;
  int? get signalRssi => _signalRssi;
  DateTime? get lastUpdatedAt => _lastUpdatedAt;
  String? get lastRawPacket => _lastRawPacket;
  DateTime? get lastRawPacketAt => _lastRawPacketAt;
  bool get isDemoMode => _isDemoMode;
  bool get isScanning => _isScanning;
  bool get isConsoleExpanded => _isConsoleExpanded;
  String? get lastError => _lastError;
  String get tcpHost => _tcpHost;
  int get tcpPort => _tcpPort;
  List<(String, int)> get recentWifiEndpoints =>
      List.unmodifiable(_recentWifiEndpoints);
  DemoScenario get activeDemoScenario => _activeDemoScenario;
  bool get isTelemetryStale => _isTelemetryStale;
  bool get autoReconnectEnabled => _autoReconnectEnabled;
  bool get isAutoReconnecting => _isAutoReconnecting;
  int get reconnectAttempts => _reconnectAttempts;
  bool get isSelfHealing => _isSelfHealing;
  bool get isModePending => _pendingMode;
  bool get isPump1Pending => _pendingPump1;
  bool get isPump2Pending => _pendingPump2;
  List<CustomCropInput> get customCrops => List.unmodifiable(_customCrops);
  List<CropGuideEntry> get allCrops => List.unmodifiable([
        for (final custom in _customCrops) custom.toCropGuideEntry(),
        ...CropGuideEntry.builtInCrops,
      ]);

  ControlMode get effectiveMode {
    if (_optimisticMode != null &&
        _optimisticModeUntil != null &&
        DateTime.now().isBefore(_optimisticModeUntil!)) {
      return _optimisticMode!;
    }
    return _latestTelemetry?.mode ?? ControlMode.auto;
  }

  bool get effectivePump1On {
    if (_latestTelemetry?.isDryRunLocked == true) return false;
    if (_optimisticPump1 != null &&
        _optimisticPump1Until != null &&
        DateTime.now().isBefore(_optimisticPump1Until!)) {
      return _optimisticPump1!;
    }
    return _latestTelemetry?.pump1On ?? false;
  }

  bool get effectivePump2On {
    if (_optimisticPump2 != null &&
        _optimisticPump2Until != null &&
        DateTime.now().isBefore(_optimisticPump2Until!)) {
      return _optimisticPump2!;
    }
    return _latestTelemetry?.pump2On ?? false;
  }

  AgroErrorCategory? get activeErrorCategory {
    if (_latestTelemetry?.isDryRunLocked == true) {
      return AgroErrorCategory.dryRunLockout;
    }
    if (_activeErrorCategory != null) return _activeErrorCategory;
    if (_isTelemetryStale) return AgroErrorCategory.staleTelemetry;
    return null;
  }
  Map<String, bool> get checklistState => Map.unmodifiable(_checklistState);
  int get completedChecklistCount =>
      _checklistState.values.where((checked) => checked).length;

  List<DeviceEndpoint> get discoveredDevices {
    final items = _discoveredMap.values.toList();
    items.sort((a, b) {
      if (a.isLikelyArduinoModule != b.isLikelyArduinoModule) {
        return a.isLikelyArduinoModule ? -1 : 1;
      }
      if (a.bonded != b.bonded) {
        return a.bonded ? -1 : 1;
      }
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
    return List.unmodifiable(items);
  }

  List<ActivityEvent> get activityLog => List.unmodifiable(_activityLog);
  List<SerialFrameEntry> get serialLog => List.unmodifiable(_serialLog);
  List<int> get soilHistory => List.unmodifiable(_soilHistory);
  List<int> get tankHistory => List.unmodifiable(_tankHistory);
  ThemeMode get themeMode => _themeMode;
  MqttConfig get mqttConfig => _mqttConfig;
  FarmLocation get farmLocation => _farmLocation;
  WeatherForecastSnapshot? get weatherForecast => _weatherForecast;
  bool get isWeatherLoading => _isWeatherLoading;
  bool get isInternetOnline => _connectivityService.isOnline;
  bool? get cloudDeviceOnline => _cloudDeviceOnline;
  List<TelemetryHistoryPoint> get persistentHistory =>
      _historyRepository.allPoints;
  List<TelemetryHistoryPoint> historyWithin(Duration window) =>
      _historyRepository.pointsWithin(window);
  OnlineCropAdvisory? cachedAdvisoryFor(String cropId) =>
      _cropAdvisories[cropId];
  bool get canProvisionEsp32Wifi =>
      _connectionStatus == ConnectionStatus.connected &&
      (_connectedDevice?.kind == TransportKind.bluetoothClassic ||
          _connectedDevice?.kind == TransportKind.bluetoothBle ||
          _connectedDevice?.kind == TransportKind.wifiTcp);

  Future<void> initialize() async {
    final savedCode = await _settingsRepository.loadLocaleCode();
    if (_disposed) return;
    if (supportedLocales.any((l) => l.languageCode == savedCode)) {
      _locale = Locale(savedCode);
    }
    _themeMode = await _settingsRepository.loadThemeMode();
    if (_disposed) return;
    _autoReconnectEnabled = await _settingsRepository.loadAutoReconnect();
    if (_disposed) return;
    _customCrops = await _settingsRepository.loadCustomCrops();
    if (_disposed) return;
    _config = await _settingsRepository.loadThresholds();
    final (host, port) = await _settingsRepository.loadTcpEndpoint();
    _tcpHost = host;
    _tcpPort = port;
    _recentWifiEndpoints = await _settingsRepository.loadRecentWifiEndpoints();
    _lastKnownDevice = await _settingsRepository.loadLastDevice();
    _mqttConfig = await _settingsRepository.loadMqttConfig();
    _farmLocation = await _settingsRepository.loadFarmLocation();
    _weatherForecast = await _settingsRepository.loadCachedWeather();
    await _historyRepository.loadHistory();
    if (_disposed) return;
    final savedChecklist = await _settingsRepository.loadChecklistState(
      HardwareCheckItem.items.map((e) => e.keyId).toList(),
    );
    if (_disposed) return;
    _checklistState.addAll(savedChecklist);

    await _connectivityService.initialize();
    if (_disposed) return;
    if (_connectivityService.isOnline) {
      unawaited(refreshWeather());
    }

    _addActivity(
      'App ready. Connect device or enable Demo Mode.',
      ActivityCategory.connection,
      code: ActivityEventCode.initialized,
    );
    _safeNotify();
  }

  Future<String?> addCustomCrop(
    CustomCropInput input, {
    AppLocalizations? l10n,
  }) async {
    final err = input.validate(l10n);
    if (err != null) return err;
    final created = input.copyWith(
      id: input.id.trim().isNotEmpty
          ? input.id.trim()
          : 'custom_${DateTime.now().microsecondsSinceEpoch}',
      name: input.name.trim(),
      notes: input.notes.trim(),
      createdAtMillis: DateTime.now().millisecondsSinceEpoch,
    );
    _customCrops = [created, ..._customCrops];
    _safeNotify();
    await _settingsRepository.saveCustomCrops(_customCrops);
    return null;
  }

  Future<String?> updateCustomCrop(
    CustomCropInput input, {
    AppLocalizations? l10n,
  }) async {
    final err = input.validate(l10n);
    if (err != null) return err;
    final idx = _customCrops.indexWhere((c) => c.id == input.id);
    if (idx < 0) {
      return addCustomCrop(input, l10n: l10n);
    }
    final nextList = [..._customCrops];
    nextList[idx] = input.copyWith(
      name: input.name.trim(),
      notes: input.notes.trim(),
    );
    _customCrops = nextList;
    _safeNotify();
    await _settingsRepository.saveCustomCrops(_customCrops);
    return null;
  }

  Future<void> deleteCustomCrop(String id) async {
    _customCrops = _customCrops.where((c) => c.id != id).toList();
    _safeNotify();
    await _settingsRepository.saveCustomCrops(_customCrops);
  }

  Future<String?> retryFixNow() async {
    if (_disposed) return null;
    _lastSelfHealAt = null;
    _consecutiveMalformedLines = 0;
    _activeErrorCategory = null;
    _isSelfHealing = true;
    _safeNotify();

    try {
      if (_connectivityService.isOnline) {
        unawaited(refreshWeather());
      }
      if (_connectionStatus.isLinkReady && _activeTransport != null) {
        final refreshErr = await _sendCommand(
          'REFRESH\n',
          logErrorToActivity: false,
          triggerRecoveryOnError: false,
        );
        if (refreshErr == null) {
          await _sendCommand(
            'PING\n',
            logErrorToActivity: false,
            triggerRecoveryOnError: false,
          );
          _isTelemetryStale = false;
          _lastError = null;
          return null;
        }
        final target = _reconnectTarget ?? _lastKnownDevice;
        if (target != null && target.kind != TransportKind.simulator) {
          return connectToDevice(target);
        }
        return refreshErr;
      }

      final target = _reconnectTarget ?? _lastKnownDevice;
      if (target != null && target.kind != TransportKind.simulator) {
        return connectToDevice(target);
      }
      return null;
    } finally {
      _isSelfHealing = false;
      _safeNotify();
    }
  }

  String buildDiagnosticReport({
    required String category,
    String description = '',
  }) {
    final osInfo = kIsWeb
        ? 'Web'
        : '${Platform.operatingSystem} ${Platform.operatingSystemVersion}';
    final deviceLabel = _connectedDevice == null
        ? 'None (last: ${_lastKnownDevice?.name ?? "None"})'
        : '${_connectedDevice!.name} [${_connectedDevice!.kind.name}]';
    final telemetrySummary = _latestTelemetry == null
        ? 'No active telemetry (stale=$_isTelemetryStale)'
        : 'Soil1=${_latestTelemetry!.soil1Pct ?? "--"}%, '
            'Soil2=${_latestTelemetry!.soil2Pct ?? "--"}%, '
            'Tank=${_latestTelemetry!.tankPct ?? "--"}% (raw=${_latestTelemetry!.tankRaw}), '
            'Temp=${_latestTelemetry!.temperatureC?.toStringAsFixed(1) ?? "--"}C, '
            'Hum=${_latestTelemetry!.humidityPct?.toStringAsFixed(1) ?? "--"}%, '
            'P1=${_latestTelemetry!.pump1On ? 1 : 0}, '
            'P2=${_latestTelemetry!.pump2On ? 1 : 0}, '
            'Mode=${_latestTelemetry!.mode.wireValue}';
    final recentSerial = _serialLog.length <= 20
        ? _serialLog.toList()
        : _serialLog.toList().sublist(_serialLog.length - 20);

    final buf = StringBuffer()
      ..writeln('=== AgroPulse IoT Diagnostic Report ===')
      ..writeln('Timestamp: ${DateTime.now().toIso8601String()}')
      ..writeln('App Version: $appVersion')
      ..writeln('Category: $category')
      ..writeln(
        'Description: ${description.trim().isEmpty ? "(none provided)" : description.trim()}',
      )
      ..writeln('Phone OS: $osInfo')
      ..writeln('Language: ${_locale.languageCode} | Theme: ${_themeMode.name}')
      ..writeln('Connection: ${_connectionStatus.name} | Demo: $_isDemoMode')
      ..writeln('Device / Transport: $deviceLabel')
      ..writeln('Error Category: ${_activeErrorCategory?.name ?? "none"}')
      ..writeln('Last Error: ${_lastError ?? "none"}')
      ..writeln('Telemetry: $telemetrySummary')
      ..writeln('--- Last ${recentSerial.length} Serial Frames ---');
    for (final line in recentSerial) {
      buf.writeln('[${line.direction.label}] ${line.payload}');
    }
    return buf.toString();
  }

  Future<bool> shareDiagnosticReport({
    required String subject,
    required String body,
  }) async {
    try {
      return await _diagnosticsChannel.invokeMethod<bool>(
            'shareReport',
            {'subject': subject, 'body': body},
          ) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    _safeNotify();
    await _settingsRepository.saveThemeMode(mode);
  }

  Future<void> setAutoReconnect(bool enabled) async {
    if (_autoReconnectEnabled == enabled) return;
    _autoReconnectEnabled = enabled;
    if (!enabled) {
      _cancelAutoReconnect();
    }
    _safeNotify();
    await _settingsRepository.saveAutoReconnect(enabled);
  }

  Future<bool> openWifiSettings() async {
    if (_wifiTransport is WifiTcpTransport) {
      return _wifiTransport.openWifiSettings();
    }
    return false;
  }

  /// Requests fresh telemetry immediately when connected/demo, or retries the
  /// last hardware endpoint when offline.
  Future<String?> refreshNow() async {
    if (_disposed) return null;
    if (_connectivityService.isOnline) {
      unawaited(refreshWeather());
    }

    if (_isDemoMode ||
        (_connectionStatus == ConnectionStatus.connected &&
            _activeTransport != null)) {
      return _sendCommand('REFRESH\n', logErrorToActivity: false);
    }

    final target = _reconnectTarget ?? _lastKnownDevice;
    if (!_connectionStatus.isLinkReady &&
        _connectionStatus != ConnectionStatus.connecting &&
        _connectionStatus != ConnectionStatus.scanning &&
        target != null &&
        target.kind != TransportKind.simulator) {
      _userRequestedDisconnect = false;
      _reconnectAttempts = 0;
      _cancelAutoReconnect();
      return connectToDevice(target);
    }
    return null;
  }

  /// Re-evaluates link state when returning from Android Settings or background.
  void handleAppResumed() {
    if (_disposed) return;
    if (_connectivityService.isOnline && !_isWeatherLoading) {
      unawaited(refreshWeather());
    }
    if (_autoReconnectEnabled &&
        !_userRequestedDisconnect &&
        !_isDemoMode &&
        !_connectionStatus.isLinkReady &&
        _connectionStatus != ConnectionStatus.connecting &&
        _connectionStatus != ConnectionStatus.scanning) {
      final target = _reconnectTarget ?? _lastKnownDevice;
      if (target != null && target.kind != TransportKind.simulator) {
        _reconnectAttempts = 0;
        _cancelAutoReconnect();
        unawaited(
          _connectInternal(target, resetAttemptCounter: false),
        );
      }
    }
  }

  Future<void> setFarmLocation(FarmLocation location) async {
    _farmLocation = location;
    _safeNotify();
    await _settingsRepository.saveFarmLocation(location);
    if (_disposed) return;
    if (_connectivityService.isOnline) {
      await refreshWeather(overrideLocation: location);
    }
  }

  Future<String?> refreshWeather({FarmLocation? overrideLocation}) async {
    if (_disposed) return null;
    final target = overrideLocation ?? _farmLocation;
    _isWeatherLoading = true;
    _safeNotify();
    try {
      final fetched = await _openMeteoService.fetchForecast(target);
      if (_disposed) return null;
      _weatherForecast = fetched;
      await _settingsRepository.saveCachedWeather(fetched);
      if (_disposed) return null;
      _isWeatherLoading = false;
      _safeNotify();
      return null;
    } catch (e) {
      if (_disposed) return null;
      _isWeatherLoading = false;
      _safeNotify();
      return 'Weather refresh failed: $e';
    }
  }

  Future<OnlineCropAdvisory?> loadOrFetchAdvisory(
    CropGuideEntry crop, {
    bool forceRefresh = false,
  }) async {
    if (_disposed) return null;
    if (!forceRefresh) {
      final mem = _cropAdvisories[crop.id];
      if (mem != null) return mem;
      final stored = await _settingsRepository.loadCropAdvisory(crop.id);
      if (_disposed) return stored;
      if (stored != null) {
        _cropAdvisories[crop.id] = stored;
        _safeNotify();
        if (!_connectivityService.isOnline) return stored;
      }
    }

    if (!_connectivityService.isOnline && !forceRefresh) {
      return _cropAdvisories[crop.id];
    }

    final advisory = await _advisoryService.fetchExtendedAdvisory(
      crop: crop,
      weather: _weatherForecast,
    );
    if (_disposed) return advisory;
    _cropAdvisories[crop.id] = advisory;
    await _settingsRepository.saveCropAdvisory(advisory);
    _safeNotify();
    return advisory;
  }

  Future<void> recordHistorySnapshotForTest(
    TelemetrySnapshot snapshot, {
    bool force = true,
  }) async {
    await _historyRepository.recordSnapshot(snapshot, force: force);
    notifyListeners();
  }

  Future<void> clearHistory() async {
    await _historyRepository.clearHistory();
    _soilHistory.clear();
    _tankHistory.clear();
    notifyListeners();
  }

  Future<void> setLocale(Locale nextLocale) async {
    if (_locale == nextLocale) return;
    _locale = nextLocale;
    notifyListeners();
    await _settingsRepository.saveLocaleCode(nextLocale.languageCode);
  }

  Future<void> toggleChecklistItem(String keyId, bool checked) async {
    _checklistState[keyId] = checked;
    notifyListeners();
    await _settingsRepository.saveChecklistItem(keyId, checked);
  }

  void _bindDiscoveryStreams() {
    _discoveryDeviceSub = _bluetoothTransport.discoveredDevices.listen((device) {
      if (_disposed) return;
      _discoveredMap['${device.kind.name}:${device.address}'] = device;
      notifyListeners();
    });
    _discoveryStateSub = _bluetoothTransport.scanningState.listen((scanning) {
      if (_disposed) return;
      if (_isScanning != scanning) {
        _isScanning = scanning;
        notifyListeners();
      }
    });
    _connectivitySub = _connectivityService.onlineStream.listen((online) {
      if (_disposed) return;
      if (online) {
        unawaited(refreshWeather());
      } else if (_connectionStatus == ConnectionStatus.connected &&
          _connectedDevice?.kind == TransportKind.mqttCloud) {
        _cloudDeviceOnline = false;
        _addActivity(
          'Internet connection dropped — showing cached farm telemetry & offline guides.',
          ActivityCategory.connection,
        );
      }
      notifyListeners();
    });
  }

  void toggleConsoleExpanded() {
    _isConsoleExpanded = !_isConsoleExpanded;
    notifyListeners();
  }

  void clearSerialConsole() {
    _serialLog.clear();
    notifyListeners();
  }

  void clearActivityLog() {
    _activityLog.clear();
    notifyListeners();
  }

  /// Toggles Demo/Simulation Mode cleanly, disconnecting active hardware if needed.
  Future<void> setDemoMode(bool enabled) async {
    if (_isDemoMode == enabled) return;

    _userRequestedDisconnect = true;
    _cancelAutoReconnect();
    final opId = ++_connectionOpId;
    await _teardownActiveTransport(logDisconnect: _connectionStatus.isLinkReady);
    if (_disposed || opId != _connectionOpId) return;

    _isDemoMode = enabled;

    if (enabled) {
      _activeDemoScenario = DemoScenario.normal;
      _connectedDevice = demoEndpoint;
      await _attachAndConnectTransport(_simulatorTransport, demoEndpoint, opId);
      if (_disposed || opId != _connectionOpId) return;

      _addActivity(
        'Demo Mode started (simulated farm hardware).',
        ActivityCategory.connection,
        code: ActivityEventCode.demoStarted,
      );
      await _sendCommand(
        CommandEncoder.encodeConfig(_config),
        logErrorToActivity: false,
      );
      if (_disposed || opId != _connectionOpId) return;
      await _sendCommand(
        CommandEncoder.encodeCalibration(_config),
        logErrorToActivity: false,
      );
    } else {
      _addActivity(
        'Demo Mode stopped.',
        ActivityCategory.connection,
        code: ActivityEventCode.demoStopped,
      );
    }
    _safeNotify();
  }

  void applyDemoScenario(DemoScenario scenario) {
    if (!_isDemoMode) return;
    _activeDemoScenario = scenario;
    _simulatorTransport.applyScenario(scenario);
    _addActivity(
      'Test scenario applied: ${scenario.label}',
      ActivityCategory.connection,
      code: ActivityEventCode.scenarioApplied,
      params: {'label': scenario.label},
    );
    notifyListeners();
  }

  /// Populates already-paired Bluetooth Classic / BLE controllers (e.g. AgroPulse-BT)
  /// without forcing an active inquiry scan.
  Future<void> loadPairedBluetoothDevices() async {
    try {
      final paired = await _bluetoothTransport.getPairedDevices();
      if (_disposed || paired.isEmpty) return;
      for (final dev in paired) {
        _discoveredMap['${dev.kind.name}:${dev.address}'] = dev;
      }
      notifyListeners();
    } catch (_) {
      // Ignore if permissions are not yet granted; user can tap Scan.
    }
  }

  /// Checks Android runtime permissions, enables BT if needed, and starts Classic + BLE scan.
  Future<String?> scanForBluetoothDevices() async {
    _lastError = null;
    final supported = await _bluetoothTransport.isBluetoothSupported();
    if (!supported) {
      const msg =
          'Bluetooth hardware unavailable on this host. Use Demo Mode or Wi-Fi TCP bridge.';
      _lastError = msg;
      notifyListeners();
      return msg;
    }

    final permStatus = await _bluetoothTransport.ensurePermissions();
    if (!permStatus.granted) {
      final msg = permStatus.permanentlyDenied
          ? 'Bluetooth permissions permanently denied. Enable Nearby Devices / Location in Android App Settings.'
          : 'Bluetooth scanning permission is required (${permStatus.missing.join(", ")}).';
      _lastError = msg;
      notifyListeners();
      return msg;
    }

    var enabled = await _bluetoothTransport.isBluetoothEnabled();
    if (!enabled) {
      enabled = await _bluetoothTransport.requestEnableBluetooth();
      if (!enabled) {
        const msg = 'Bluetooth must be enabled to scan for HC-05 / ESP32.';
        _lastError = msg;
        notifyListeners();
        return msg;
      }
    }

    _discoveredMap.clear();
    final paired = await _bluetoothTransport.getPairedDevices();
    for (final dev in paired) {
      _discoveredMap['${dev.kind.name}:${dev.address}'] = dev;
    }
    _isScanning = true;
    notifyListeners();

    try {
      await _bluetoothTransport.startScan();
      return null;
    } catch (e) {
      _isScanning = false;
      final msg = e.toString().replaceFirst('Bad state: ', '');
      _lastError = msg;
      notifyListeners();
      return msg;
    }
  }

  Future<void> stopBluetoothScan() async {
    await _bluetoothTransport.stopScan();
    _isScanning = false;
    notifyListeners();
  }

  /// Connects to an HC-05 / HC-06 / ESP32 BLE device, Wi-Fi TCP bridge, or Cloud MQTT.
  Future<String?> connectToDevice(DeviceEndpoint endpoint) {
    return _connectInternal(endpoint, resetAttemptCounter: true);
  }

  Future<String?> _connectInternal(
    DeviceEndpoint endpoint, {
    required bool resetAttemptCounter,
  }) async {
    final opId = ++_connectionOpId;
    _lastError = null;
    _userRequestedDisconnect = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    if (resetAttemptCounter) {
      _reconnectAttempts = 0;
      _isAutoReconnecting = false;
    }
    if (endpoint.kind != TransportKind.simulator) {
      _reconnectTarget = endpoint;
    }
    if (_isDemoMode) {
      _isDemoMode = false;
    }
    await _teardownActiveTransport(logDisconnect: _connectionStatus.isLinkReady);
    if (_disposed || opId != _connectionOpId) return null;
    if (_isScanning ||
        endpoint.kind == TransportKind.bluetoothClassic ||
        endpoint.kind == TransportKind.bluetoothBle) {
      await stopBluetoothScan();
      if (_disposed || opId != _connectionOpId) return null;
    }

    _connectedDevice = endpoint;
    _lastKnownDevice = endpoint;
    await _settingsRepository.saveLastDevice(endpoint);
    if (_disposed || opId != _connectionOpId) return null;

    if (endpoint.kind == TransportKind.wifiTcp) {
      _tcpHost = endpoint.address;
      _tcpPort = endpoint.tcpPort;
      await _settingsRepository.saveTcpEndpoint(_tcpHost, _tcpPort);
      _recentWifiEndpoints =
          await _settingsRepository.loadRecentWifiEndpoints();
      if (_disposed || opId != _connectionOpId) return null;
    }

    final transport = switch (endpoint.kind) {
      TransportKind.bluetoothClassic ||
      TransportKind.bluetoothBle =>
        _bluetoothTransport,
      TransportKind.wifiTcp => _wifiTransport,
      TransportKind.mqttCloud => _mqttTransport,
      TransportKind.simulator => _simulatorTransport,
    };

    try {
      await _attachAndConnectTransport(transport, endpoint, opId);
      if (_disposed || opId != _connectionOpId) return null;
      _addActivity(
        'Connecting to ${endpoint.name}...',
        ActivityCategory.connection,
        code: ActivityEventCode.connecting,
        params: {'name': endpoint.name},
      );
      _safeNotify();
      return null;
    } catch (e) {
      if (_disposed || opId != _connectionOpId) return null;
      final msg = e.toString().replaceFirst('Bad state: ', '');
      _lastError = msg;
      _connectedDevice = null;
      _signalRssi = null;
      _cloudDeviceOnline = null;
      _stopStaleWatchdog();
      _clearLiveTelemetryState();
      _connectionStatus = ConnectionStatus.error;
      _activeErrorCategory = _categoryForEndpoint(endpoint);
      _addActivity('Connection failed: $msg', ActivityCategory.connection);
      if (_autoReconnectEnabled &&
          !_userRequestedDisconnect &&
          endpoint.kind != TransportKind.simulator) {
        _scheduleAutoReconnect(endpoint, opId: opId);
      } else {
        _isAutoReconnecting = false;
      }
      _safeNotify();
      return msg;
    }
  }

  Future<String?> connectWifiBridge(
    String host,
    int port, {
    AppLocalizations? l10n,
  }) async {
    final trimmedHost = host.trim();
    if (trimmedHost.isEmpty || port < 1 || port > 65535) {
      return l10n?.invalidHostPort ??
          'Enter a valid IP/hostname and TCP port (1–65535).';
    }
    final endpoint = DeviceEndpoint(
      id: '$trimmedHost:$port',
      name: 'ESP Wi-Fi ($trimmedHost)',
      address: trimmedHost,
      kind: TransportKind.wifiTcp,
      tcpPort: port,
    );
    return connectToDevice(endpoint);
  }

  Future<String?> connectCloudMqtt(
    MqttConfig updatedConfig, {
    AppLocalizations? l10n,
  }) async {
    if (!updatedConfig.isValid) {
      return l10n?.invalidMqttConfig ??
          'Enter a valid MQTT broker host, port, and device ID.';
    }
    _mqttConfig = updatedConfig;
    await _settingsRepository.saveMqttConfig(updatedConfig);
    _mqttTransport.updateConfig(updatedConfig);

    final endpoint = DeviceEndpoint(
      id: 'mqtt-${updatedConfig.cleanDeviceId}',
      name: 'Cloud • ${updatedConfig.cleanDeviceId}',
      address: updatedConfig.brokerHost.trim(),
      kind: TransportKind.mqttCloud,
      tcpPort: updatedConfig.port,
    );
    return connectToDevice(endpoint);
  }

  /// Sends router SSID/password + MQTT broker settings over BLE or Local TCP
  /// to save into ESP32 NVS without reflashing firmware.
  Future<String?> provisionEsp32CloudWifi({
    required String ssid,
    required String wifiPassword,
    required MqttConfig mqttConfig,
    AppLocalizations? l10n,
  }) async {
    if (!canProvisionEsp32Wifi) {
      return l10n?.provisionRequiresLocal ??
          'Connect over Bluetooth or Local Wi-Fi first to push router settings to ESP32.';
    }
    if (ssid.trim().isEmpty || !mqttConfig.isValid) {
      return l10n?.invalidProvisionInput ??
          'Enter Wi-Fi SSID, MQTT broker host, and device ID.';
    }
    _mqttConfig = mqttConfig;
    await _settingsRepository.saveMqttConfig(mqttConfig);

    final cmd = CommandEncoder.encodeWifiProvisioning(
      ssid: ssid,
      wifiPassword: wifiPassword,
      brokerHost: mqttConfig.brokerHost,
      brokerPort: mqttConfig.port,
      mqttUser: mqttConfig.username,
      mqttPassword: mqttConfig.password,
      deviceId: mqttConfig.cleanDeviceId,
    );
    return _sendCommand(cmd);
  }

  Future<void> disconnect() async {
    _userRequestedDisconnect = true;
    _cancelAutoReconnect();
    _connectionOpId++;
    await _teardownActiveTransport(logDisconnect: true);
  }

  void _cancelAutoReconnect() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _reconnectAttempts = 0;
    _isAutoReconnecting = false;
    _lastScheduledReconnectOpId = -1;
  }

  void _scheduleAutoReconnect(DeviceEndpoint target, {int? opId}) {
    if (_disposed ||
        !_autoReconnectEnabled ||
        _userRequestedDisconnect ||
        target.kind == TransportKind.simulator) {
      _isAutoReconnecting = false;
      return;
    }
    if (opId != null && _lastScheduledReconnectOpId == opId) {
      return;
    }
    if (_reconnectAttempts >= maxReconnectAttempts) {
      _isAutoReconnecting = false;
      return;
    }
    if (opId != null) {
      _lastScheduledReconnectOpId = opId;
    }
    _reconnectTimer?.cancel();
    _reconnectAttempts += 1;
    _isAutoReconnecting = true;

    const multipliers = <int>[1, 2, 3, 5, 7];
    final mult = multipliers[(_reconnectAttempts - 1).clamp(0, multipliers.length - 1)];
    final delay = reconnectBaseDelay * mult;

    _reconnectTimer = Timer(delay, () {
      if (_disposed || !_autoReconnectEnabled || _userRequestedDisconnect) {
        _cancelAutoReconnect();
        _safeNotify();
        return;
      }
      if (_connectionStatus.isLinkReady ||
          _connectionStatus == ConnectionStatus.connecting) {
        return;
      }
      unawaited(_connectInternal(target, resetAttemptCounter: false));
    });
  }

  Future<void> _teardownActiveTransport({bool logDisconnect = false}) async {
    _stopStaleWatchdog();
    await _lineSub?.cancel();
    await _statusSub?.cancel();
    await _rssiSub?.cancel();
    await _errorSub?.cancel();
    await _cloudDeviceOnlineSub?.cancel();
    _lineSub = null;
    _statusSub = null;
    _rssiSub = null;
    _errorSub = null;
    _cloudDeviceOnlineSub = null;
    _cloudDeviceOnline = null;

    final prevTransport = _activeTransport;
    _activeTransport = null;
    if (prevTransport != null) {
      await prevTransport.disconnect();
    }

    final wasConnected = _connectionStatus.isLinkReady;
    _isDemoMode = false;
    _isSelfHealing = false;
    _activeErrorCategory = null;
    _connectionStatus = ConnectionStatus.disconnected;
    _connectedDevice = null;
    _signalRssi = null;
    _clearLiveTelemetryState();

    if (logDisconnect && wasConnected) {
      _addActivity(
        'Disconnected from controller.',
        ActivityCategory.connection,
        code: ActivityEventCode.disconnected,
      );
    }
    _safeNotify();
  }

  Future<void> _attachAndConnectTransport(
    GreenhouseTransport transport,
    DeviceEndpoint endpoint,
    int opId,
  ) async {
    _activeTransport = transport;
    _lineSub = transport.incomingLines.listen((line) {
      if (_disposed || opId != _connectionOpId) return;
      _handleIncomingLine(line);
    });
    _statusSub = transport.statusStream.listen((status) {
      if (_disposed || opId != _connectionOpId) return;
      final prev = _connectionStatus;
      _connectionStatus = status;
      if (status == ConnectionStatus.connected &&
          prev != ConnectionStatus.connected) {
        _cancelAutoReconnect();
        _activeErrorCategory = null;
        _isSelfHealing = false;
        _consecutiveMalformedLines = 0;
        _addActivity(
          'Connected to ${endpoint.name} (${endpoint.baudRate} baud).',
          ActivityCategory.connection,
          code: ActivityEventCode.connected,
          params: {'name': endpoint.name, 'baud': endpoint.baudRate},
        );
      } else if ((status == ConnectionStatus.disconnected ||
              status == ConnectionStatus.error) &&
          (prev == ConnectionStatus.connected ||
              prev == ConnectionStatus.connecting)) {
        _connectedDevice = null;
        _signalRssi = null;
        _cloudDeviceOnline = null;
        _stopStaleWatchdog();
        _clearLiveTelemetryState();
        _activeErrorCategory = _categoryForEndpoint(endpoint);
        if (prev == ConnectionStatus.connected) {
          _addActivity(
            'Disconnected from controller.',
            ActivityCategory.connection,
            code: ActivityEventCode.disconnected,
          );
        }
        if (!_userRequestedDisconnect &&
            _autoReconnectEnabled &&
            endpoint.kind != TransportKind.simulator) {
          _scheduleAutoReconnect(endpoint, opId: opId);
        }
      }
      _safeNotify();
    });
    _rssiSub = transport.rssiStream.listen((rssi) {
      if (_disposed || opId != _connectionOpId) return;
      _signalRssi = rssi;
      _safeNotify();
    });
    _errorSub = transport.errorMessages.listen((error) {
      if (_disposed || opId != _connectionOpId) return;
      _lastError = error;
      _appendSerialEntry(SerialDirection.sys, error);
      _addActivity(error, ActivityCategory.connection);
      _safeNotify();
    });
    if (transport is MqttCloudTransport) {
      _cloudDeviceOnline = transport.isCloudDeviceOnline;
      _cloudDeviceOnlineSub = transport.cloudDeviceOnlineStream.listen((online) {
        if (_disposed || opId != _connectionOpId) return;
        _cloudDeviceOnline = online;
        _safeNotify();
      });
    }

    await transport.connect(endpoint);
    if (_disposed || opId != _connectionOpId) {
      await transport.disconnect();
      return;
    }
    _connectionStatus = transport.currentStatus;
    _startStaleWatchdog();
  }

  void _startStaleWatchdog() {
    _staleWatchdogTimer?.cancel();
    _staleWatchdogTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => evaluateTelemetryStaleness(),
    );
  }

  void _stopStaleWatchdog() {
    _staleWatchdogTimer?.cancel();
    _staleWatchdogTimer = null;
  }

  AgroErrorCategory _categoryForEndpoint(DeviceEndpoint? endpoint) {
    if (endpoint == null) return AgroErrorCategory.wifiUnreachable;
    return switch (endpoint.kind) {
      TransportKind.bluetoothClassic ||
      TransportKind.bluetoothBle =>
        AgroErrorCategory.bluetoothDisconnected,
      TransportKind.wifiTcp ||
      TransportKind.mqttCloud =>
        AgroErrorCategory.wifiUnreachable,
      TransportKind.simulator => AgroErrorCategory.staleTelemetry,
    };
  }

  void _triggerSelfHeal(AgroErrorCategory category) {
    if (_disposed) return;
    _activeErrorCategory = category;
    final now = DateTime.now();
    if (_lastSelfHealAt != null &&
        now.difference(_lastSelfHealAt!) < selfHealCooldown) {
      _safeNotify();
      return;
    }
    _lastSelfHealAt = now;
    unawaited(_performSelfHeal(category));
  }

  Future<void> _performSelfHeal(AgroErrorCategory category) async {
    if (_disposed) return;
    _isSelfHealing = true;
    _safeNotify();

    try {
      if (_connectionStatus.isLinkReady && _activeTransport != null) {
        final refreshErr = await _sendCommand(
          'REFRESH\n',
          logErrorToActivity: false,
          triggerRecoveryOnError: false,
        );
        if (refreshErr == null) {
          return;
        }
        final target = _reconnectTarget ?? _connectedDevice;
        if (_autoReconnectEnabled &&
            !_userRequestedDisconnect &&
            target != null &&
            target.kind != TransportKind.simulator) {
          _scheduleAutoReconnect(target);
        }
        return;
      }

      final target = _reconnectTarget ?? _lastKnownDevice;
      if (_autoReconnectEnabled &&
          !_userRequestedDisconnect &&
          target != null &&
          target.kind != TransportKind.simulator) {
        _scheduleAutoReconnect(target);
      }
    } finally {
      _isSelfHealing = false;
      _safeNotify();
    }
  }

  /// Clears stale telemetry if no `DATA,` frame arrived within [staleTelemetryTimeout].
  @visibleForTesting
  void evaluateTelemetryStaleness({DateTime? now}) {
    if (!_connectionStatus.isLinkReady) return;
    final updatedAt = _lastUpdatedAt;
    if (updatedAt == null || _latestTelemetry == null) return;

    final elapsed = (now ?? DateTime.now()).difference(updatedAt);
    if (elapsed > staleTelemetryTimeout) {
      _latestTelemetry = null;
      _previousTelemetry = null;
      _isTelemetryStale = true;
      _addActivity(
        'No live reading for over 4 seconds — cleared old numbers.',
        ActivityCategory.connection,
        code: ActivityEventCode.staleCleared,
      );
      _triggerSelfHeal(AgroErrorCategory.staleTelemetry);
      notifyListeners();
    }
  }

  void _handleIncomingLine(String line) {
    final now = DateTime.now();
    final cleaned = line.replaceAll('\r', '').trim();
    if (cleaned.isEmpty) return;

    _lastRawPacket = cleaned;
    _lastRawPacketAt = now;
    _appendSerialEntry(SerialDirection.rx, cleaned);

    final parsed = TelemetryParser.parse(cleaned, timestamp: now);
    if (parsed != null) {
      _consecutiveMalformedLines = 0;
      _isSelfHealing = false;
      if (_activeErrorCategory != AgroErrorCategory.dryRunLockout) {
        _activeErrorCategory = null;
      }

      var effectiveSnapshot = parsed;
      if (!effectiveSnapshot.hasExplicitMode) {
        final retainedMode =
            _optimisticMode ?? _latestTelemetry?.mode ?? ControlMode.auto;
        effectiveSnapshot = effectiveSnapshot.copyWith(mode: retainedMode);
        if (_optimisticMode != null) {
          _optimisticMode = null;
          _optimisticModeUntil = null;
          _pendingMode = false;
        }
      } else if (_optimisticMode != null && _optimisticModeUntil != null) {
        if (effectiveSnapshot.mode == _optimisticMode ||
            !now.isBefore(_optimisticModeUntil!)) {
          _optimisticMode = null;
          _optimisticModeUntil = null;
          _pendingMode = false;
        } else {
          effectiveSnapshot =
              effectiveSnapshot.copyWith(mode: _optimisticMode!);
        }
      }

      if (cleaned.startsWith('{') && effectiveSnapshot.hasSoil1) {
        final p1 = effectiveSnapshot.soil1Pct ?? 0;
        final derivedStat = p1 < _config.soilStartPct
            ? SoilStatus.dry
            : (p1 > _config.soilStopPct ? SoilStatus.wet : SoilStatus.optimal);
        effectiveSnapshot = effectiveSnapshot.copyWith(soilStatus: derivedStat);
      }

      if (_optimisticPump1 != null && _optimisticPump1Until != null) {
        if (effectiveSnapshot.isDryRunLocked ||
            (effectiveSnapshot.hasPump1 &&
                effectiveSnapshot.pump1On == _optimisticPump1) ||
            !now.isBefore(_optimisticPump1Until!)) {
          _optimisticPump1 = null;
          _optimisticPump1Until = null;
          _pendingPump1 = false;
        } else {
          effectiveSnapshot =
              effectiveSnapshot.copyWith(pump1On: _optimisticPump1!);
        }
      }
      if (_optimisticPump2 != null && _optimisticPump2Until != null) {
        if ((effectiveSnapshot.hasPump2 &&
                effectiveSnapshot.pump2On == _optimisticPump2) ||
            !now.isBefore(_optimisticPump2Until!)) {
          _optimisticPump2 = null;
          _optimisticPump2Until = null;
          _pendingPump2 = false;
        } else {
          effectiveSnapshot =
              effectiveSnapshot.copyWith(pump2On: _optimisticPump2!);
        }
      }

      _previousTelemetry = _latestTelemetry;
      _latestTelemetry = effectiveSnapshot;
      _lastUpdatedAt = now;
      _isTelemetryStale = false;
      if (effectiveSnapshot.hasSoil1) {
        _pushHistory(_soilHistory, effectiveSnapshot.soilPct);
      }
      if (effectiveSnapshot.hasTank) {
        _pushHistory(_tankHistory, effectiveSnapshot.tankRaw);
      }
      if (effectiveSnapshot.hasSoil1 || effectiveSnapshot.hasTank) {
        unawaited(
          _historyRepository.recordSnapshot(
            effectiveSnapshot,
            previous: _previousTelemetry,
          ),
        );
      }
      _recordStateTransitionEvents(_previousTelemetry, effectiveSnapshot);
      notifyListeners();
      return;
    }

    if (cleaned.startsWith('ACK:')) {
      _consecutiveMalformedLines = 0;
      _isSelfHealing = false;
      final ackBody = cleaned.substring(4).trim();
      if (ackBody.startsWith('MODE=')) {
        _pendingMode = false;
        final ackMode = ControlMode.fromWire(ackBody.substring('MODE='.length));
        if (ackMode != null && _latestTelemetry != null && ackMode != _latestTelemetry!.mode) {
          final updated = _latestTelemetry!.copyWith(
            mode: ackMode,
            receivedAt: now,
          );
          _previousTelemetry = _latestTelemetry;
          _latestTelemetry = updated;
          _recordStateTransitionEvents(_previousTelemetry, updated);
        }
      } else if (ackBody.startsWith('PUMP1=')) {
        _pendingPump1 = false;
        final on = ackBody.endsWith('1');
        _optimisticPump1 = on;
        _optimisticPump1Until = now.add(const Duration(milliseconds: 1600));
        if (_latestTelemetry != null &&
            !(_latestTelemetry!.isDryRunLocked && on) &&
            _latestTelemetry!.pump1On != on) {
          final updated =
              _latestTelemetry!.copyWith(pump1On: on, receivedAt: now);
          _previousTelemetry = _latestTelemetry;
          _latestTelemetry = updated;
          _recordStateTransitionEvents(_previousTelemetry, updated);
        }
      } else if (ackBody.startsWith('PUMP2=')) {
        _pendingPump2 = false;
        final on = ackBody.endsWith('1');
        _optimisticPump2 = on;
        _optimisticPump2Until = now.add(const Duration(milliseconds: 1600));
        if (_latestTelemetry != null && _latestTelemetry!.pump2On != on) {
          final updated =
              _latestTelemetry!.copyWith(pump2On: on, receivedAt: now);
          _previousTelemetry = _latestTelemetry;
          _latestTelemetry = updated;
          _recordStateTransitionEvents(_previousTelemetry, updated);
        }
      }
      _recordAckActivity(ackBody);
      notifyListeners();
      return;
    }

    if (cleaned.startsWith('ERR:')) {
      _consecutiveMalformedLines = 0;
      final errCode = cleaned.substring(4).trim();
      if (errCode == 'DRY_RUN_LOCKOUT') {
        _pendingPump1 = false;
        _optimisticPump1 = null;
        _optimisticPump1Until = null;
        _activeErrorCategory = AgroErrorCategory.dryRunLockout;
        if (_latestTelemetry != null) {
          _latestTelemetry = _latestTelemetry!.copyWith(
            pump1On: false,
            tankStatus: TankLevelStatus.empty,
            receivedAt: now,
          );
        }
        _addActivity(
          'SAFETY LOCKOUT (Controller): Tank EMPTY — Pump 1 (D7) shut off.',
          ActivityCategory.safety,
          code: ActivityEventCode.dryRunLocked,
          params: {'tankRaw': _latestTelemetry?.tankRaw ?? 0},
        );
      } else {
        _addActivity(
          'Device warning: $errCode',
          ActivityCategory.safety,
          code: ActivityEventCode.controllerErr,
          params: {'code': errCode},
        );
      }
      notifyListeners();
      return;
    }

    if (TelemetryParser.isStatusJson(cleaned) ||
        !TelemetryParser.looksLikeTelemetryAttempt(cleaned)) {
      notifyListeners();
      return;
    }

    _consecutiveMalformedLines++;
    if (_consecutiveMalformedLines >= 3) {
      _consecutiveMalformedLines = 0;
      _triggerSelfHeal(AgroErrorCategory.malformedFrame);
    }
    notifyListeners();
  }

  void _recordAckActivity(String ackBody) {
    switch (ackBody) {
      case 'CFG_UPDATED':
        _addActivity(
          'Device confirmed: Watering thresholds saved to memory.',
          ActivityCategory.config,
          code: ActivityEventCode.ackCfg,
        );
      case 'CAL_UPDATED':
        _addActivity(
          'Device confirmed: Sensor calibration saved to memory.',
          ActivityCategory.config,
          code: ActivityEventCode.ackCal,
        );
      case 'MODE=AUTO':
      case 'MODE=MANUAL':
        final mode = ackBody.substring(5);
        _addActivity(
          'Device confirmed: Switched to $mode mode.',
          ActivityCategory.mode,
          code: ActivityEventCode.ackMode,
          params: {'mode': mode},
        );
      default:
        _addActivity(
          'Device confirmed: $ackBody',
          ActivityCategory.config,
          code: ActivityEventCode.ackPump,
          params: {'detail': ackBody},
        );
    }
  }

  void _recordStateTransitionEvents(
    TelemetrySnapshot? prev,
    TelemetrySnapshot next,
  ) {
    if (prev == null) {
      if (next.isDryRunLocked) {
        _addActivity(
          'SAFETY LOCK: Water tank EMPTY (Raw: ${next.tankRaw}) — Irrigation pump stopped.',
          ActivityCategory.safety,
          code: ActivityEventCode.dryRunLocked,
          params: {'tankRaw': next.tankRaw},
        );
      }
      return;
    }

    if (prev.pump1On != next.pump1On) {
      _addActivity(
        next.pump1On
            ? 'Field Irrigation Pump turned ON (Soil: ${next.soilPct}%)'
            : 'Field Irrigation Pump turned OFF (Soil: ${next.soilPct}%)',
        ActivityCategory.irrigation,
        code: next.pump1On
            ? ActivityEventCode.pump1On
            : ActivityEventCode.pump1Off,
        params: {'soilPct': next.soilPct},
      );
    }

    if (prev.pump2On != next.pump2On) {
      _addActivity(
        next.pump2On
            ? 'Tank Refill Pump turned ON (Tank Raw: ${next.tankRaw})'
            : 'Tank Refill Pump turned OFF (Tank Raw: ${next.tankRaw})',
        ActivityCategory.refill,
        code: next.pump2On
            ? ActivityEventCode.pump2On
            : ActivityEventCode.pump2Off,
        params: {'tankRaw': next.tankRaw},
      );
    }

    if (prev.isDryRunLocked != next.isDryRunLocked) {
      _addActivity(
        next.isDryRunLocked
            ? 'SAFETY LOCK: Water tank EMPTY (Raw: ${next.tankRaw}) — Irrigation pump stopped.'
            : 'Water tank refilled (Raw: ${next.tankRaw}) — Dry-run lock cleared.',
        ActivityCategory.safety,
        code: next.isDryRunLocked
            ? ActivityEventCode.dryRunLocked
            : ActivityEventCode.dryRunCleared,
        params: {'tankRaw': next.tankRaw},
      );
    }

    if (prev.mode != next.mode) {
      _addActivity(
        'Control mode switched to ${next.mode.wireValue}.',
        ActivityCategory.mode,
        code: ActivityEventCode.modeChanged,
        params: {'mode': next.mode.wireValue},
      );
    }
  }

  Future<String?> setMode(
    ControlMode mode, {
    AppLocalizations? l10n,
  }) async {
    if (!_connectionStatus.isLinkReady || _activeTransport == null) {
      return l10n?.toastConnectFirst ??
          'Connect to the Arduino controller or enable Demo Mode first.';
    }
    final prevMode = _optimisticMode;
    final prevModeUntil = _optimisticModeUntil;

    _pendingMode = true;
    _optimisticMode = mode;
    _optimisticModeUntil = DateTime.now().add(const Duration(milliseconds: 2200));
    _safeNotify();

    try {
      final err = await _sendCommand(CommandEncoder.setMode(mode));
      if (err != null && !_disposed) {
        _optimisticMode = prevMode;
        _optimisticModeUntil = prevModeUntil;
      }
      return err;
    } finally {
      _pendingMode = false;
      _safeNotify();
    }
  }

  Future<String?> setPump1(
    bool turnOn, {
    AppLocalizations? l10n,
  }) async {
    if (!_connectionStatus.isLinkReady || _activeTransport == null) {
      return l10n?.toastConnectFirst ??
          'Connect to the Arduino controller or enable Demo Mode first.';
    }
    final telemetry = _latestTelemetry;
    if (telemetry == null) {
      return l10n?.waitingTelemetryBeforePump ??
          'Waiting for live sensor reading before manual pump control.';
    }
    if (effectiveMode != ControlMode.manual) {
      return l10n?.toastSwitchToManual ??
          'Switch to MANUAL mode to override Pump 1.';
    }
    if (turnOn && telemetry.isDryRunLocked) {
      _activeErrorCategory = AgroErrorCategory.dryRunLockout;
      _addActivity(
        'Blocked irrigation start: Water tank is EMPTY (<= 100).',
        ActivityCategory.safety,
        code: ActivityEventCode.blockedPump1,
      );
      _safeNotify();
      return l10n?.toastDryRunLocked ??
          'Dry-run protection active: tank is EMPTY! Refill tank before enabling irrigation.';
    }

    final prevPump1 = _optimisticPump1;
    final prevPump1Until = _optimisticPump1Until;

    _pendingPump1 = true;
    _optimisticPump1 = turnOn;
    _optimisticPump1Until = DateTime.now().add(const Duration(milliseconds: 1800));
    _safeNotify();

    try {
      final err = await _sendCommand(CommandEncoder.setPump1(turnOn));
      if (err != null && !_disposed) {
        _optimisticPump1 = prevPump1;
        _optimisticPump1Until = prevPump1Until;
      }
      return err;
    } finally {
      _pendingPump1 = false;
      _safeNotify();
    }
  }

  Future<String?> setPump2(
    bool turnOn, {
    AppLocalizations? l10n,
  }) async {
    if (!_connectionStatus.isLinkReady || _activeTransport == null) {
      return l10n?.toastConnectFirst ??
          'Connect to the Arduino controller or enable Demo Mode first.';
    }
    final telemetry = _latestTelemetry;
    if (telemetry == null) {
      return l10n?.waitingTelemetryBeforePump ??
          'Waiting for live sensor reading before manual pump control.';
    }
    if (effectiveMode != ControlMode.manual) {
      return l10n?.toastSwitchToManual ??
          'Switch to MANUAL mode to override Pump 2.';
    }

    final prevPump2 = _optimisticPump2;
    final prevPump2Until = _optimisticPump2Until;

    _pendingPump2 = true;
    _optimisticPump2 = turnOn;
    _optimisticPump2Until = DateTime.now().add(const Duration(milliseconds: 1800));
    _safeNotify();

    try {
      final err = await _sendCommand(CommandEncoder.setPump2(turnOn));
      if (err != null && !_disposed) {
        _optimisticPump2 = prevPump2;
        _optimisticPump2Until = prevPump2Until;
      }
      return err;
    } finally {
      _pendingPump2 = false;
      _safeNotify();
    }
  }

  Future<String?> syncThresholds(
    ThresholdConfig updated, {
    AppLocalizations? l10n,
  }) async {
    final validationError = l10n != null
        ? updated.validateLocalized(l10n)
        : updated.validate();
    if (validationError != null) {
      return validationError;
    }

    _config = updated;
    await _settingsRepository.saveThresholds(updated);
    if (_disposed) return null;
    _safeNotify();

    if (!_connectionStatus.isLinkReady || _activeTransport == null) {
      _addActivity(
        'Saved watering limits on phone (connect device to sync).',
        ActivityCategory.config,
        code: ActivityEventCode.thresholdsSavedLocal,
      );
      _safeNotify();
      return l10n?.savedLocallyNote ??
          'Saved locally. Connect to the controller to transmit over serial.';
    }

    final cfgErr = await _sendCommand(CommandEncoder.encodeConfig(updated));
    if (cfgErr != null) return cfgErr;
    if (_disposed) return null;

    if (_connectedDevice?.kind != TransportKind.simulator) {
      await Future<void>.delayed(const Duration(milliseconds: 90));
      if (_disposed ||
          !_connectionStatus.isLinkReady ||
          _activeTransport == null) {
        return l10n?.actDisconnected ?? 'Disconnected from controller.';
      }
    }

    final calErr = await _sendCommand(CommandEncoder.encodeCalibration(updated));
    if (calErr != null) return calErr;
    if (_disposed) return null;

    _addActivity(
      'Synced watering limits (Soil ${updated.soilStartPct}%–${updated.soilStopPct}%, Tank ${updated.tankLowRaw}–${updated.tankFullRaw}).',
      ActivityCategory.config,
      code: ActivityEventCode.thresholdsSynced,
      params: {
        'start': updated.soilStartPct,
        'stop': updated.soilStopPct,
        'low': updated.tankLowRaw,
        'full': updated.tankFullRaw,
      },
    );
    _safeNotify();
    return null;
  }

  /// Applies a crop preset's Start/Stop moisture thresholds and syncs if connected.
  Future<String?> applyCropMoistureRange({
    required int startPct,
    required int stopPct,
    AppLocalizations? l10n,
  }) {
    final updated = _config.copyWith(
      soilStartPct: startPct,
      soilStopPct: stopPct,
    );
    return syncThresholds(updated, l10n: l10n);
  }

  Future<String?> sendRawSerialCommand(String rawCommand) async {
    final cleaned = rawCommand.trim();
    if (cleaned.isEmpty) return 'Enter a serial command first.';
    if (!_connectionStatus.isLinkReady || _activeTransport == null) {
      return 'Not connected to any serial stream.';
    }
    return _sendCommand('$cleaned\n');
  }

  Future<String?> _sendCommand(
    String command, {
    bool logErrorToActivity = true,
    bool triggerRecoveryOnError = true,
  }) async {
    final transport = _activeTransport;
    if (transport == null) return 'No active transport.';
    final trimmed = command.trimRight();
    _appendSerialEntry(SerialDirection.tx, trimmed);
    notifyListeners();

    try {
      await transport.sendLine(command).timeout(commandTimeout);
      return null;
    } on TimeoutException {
      const msg = 'Controller command timed out (no response).';
      _lastError = msg;
      _appendSerialEntry(SerialDirection.sys, 'TX timeout: $trimmed');
      if (logErrorToActivity) {
        _addActivity('Command failed ($trimmed): $msg', ActivityCategory.safety);
      }
      if (triggerRecoveryOnError) {
        _triggerSelfHeal(AgroErrorCategory.commandTimeout);
      }
      _safeNotify();
      return msg;
    } catch (e) {
      final msg = e.toString().replaceFirst('Bad state: ', '');
      _lastError = msg;
      _appendSerialEntry(SerialDirection.sys, 'TX error: $msg');
      if (logErrorToActivity) {
        _addActivity('Command failed ($trimmed): $msg', ActivityCategory.safety);
      }
      if (triggerRecoveryOnError) {
        _triggerSelfHeal(
          _connectedDevice?.kind == TransportKind.wifiTcp ||
                  _connectedDevice?.kind == TransportKind.mqttCloud
              ? AgroErrorCategory.wifiUnreachable
              : AgroErrorCategory.commandTimeout,
        );
      }
      _safeNotify();
      return msg;
    }
  }

  void _addActivity(
    String message,
    ActivityCategory category, {
    ActivityEventCode code = ActivityEventCode.custom,
    Map<String, Object?> params = const {},
  }) {
    _activityLog.addFirst(
      ActivityEvent(
        timestamp: DateTime.now(),
        message: message,
        category: category,
        code: code,
        params: params,
      ),
    );
    while (_activityLog.length > _maxActivityEntries) {
      _activityLog.removeLast();
    }
  }

  void _appendSerialEntry(SerialDirection direction, String payload) {
    _serialLog.addLast(
      SerialFrameEntry(
        timestamp: DateTime.now(),
        direction: direction,
        payload: payload,
      ),
    );
    while (_serialLog.length > _maxSerialEntries) {
      _serialLog.removeFirst();
    }
  }

  void _pushHistory(ListQueue<int> queue, int value) {
    queue.addLast(value);
    while (queue.length > _maxTrendSamples) {
      queue.removeFirst();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _connectionOpId++;
    _cancelAutoReconnect();
    _stopStaleWatchdog();
    unawaited(_lineSub?.cancel());
    unawaited(_statusSub?.cancel());
    unawaited(_rssiSub?.cancel());
    unawaited(_errorSub?.cancel());
    unawaited(_cloudDeviceOnlineSub?.cancel());
    unawaited(_connectivitySub?.cancel());
    unawaited(_discoveryDeviceSub?.cancel());
    unawaited(_discoveryStateSub?.cancel());
    unawaited(_bluetoothTransport.dispose());
    unawaited(_wifiTransport.dispose());
    unawaited(_mqttTransport.dispose());
    unawaited(_simulatorTransport.dispose());
    unawaited(_connectivityService.dispose());
    _openMeteoService.dispose();
    _advisoryService.dispose();
    super.dispose();
  }
}
