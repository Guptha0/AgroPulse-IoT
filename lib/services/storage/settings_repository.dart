import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/models/crop_guide.dart';
import '../../core/models/device_endpoint.dart';
import '../../core/models/mqtt_config.dart';
import '../../core/models/threshold_config.dart';
import '../../core/models/weather_models.dart';

/// Persists sensor calibration, thresholds, language choice, hardware checklist,
/// and last bridge endpoints.
class SettingsRepository {
  SettingsRepository({Future<SharedPreferences>? prefsFuture})
      : _prefsFuture = prefsFuture ?? SharedPreferences.getInstance();

  final Future<SharedPreferences> _prefsFuture;

  static const _kSoilStart = 'cfg_soil_start_pct';
  static const _kSoilStop = 'cfg_soil_stop_pct';
  static const _kSoilDryRaw = 'cfg_soil_dry_raw';
  static const _kSoilWetRaw = 'cfg_soil_wet_raw';
  static const _kTankLowRaw = 'cfg_tank_low_raw';
  static const _kTankFullRaw = 'cfg_tank_full_raw';
  static const _kTcpHost = 'last_tcp_host';
  static const _kTcpPort = 'last_tcp_port';
  static const _kRecentWifi = 'recent_wifi_endpoints';
  static const _kLastDeviceId = 'last_bt_id';
  static const _kLastDeviceName = 'last_bt_name';
  static const _kLastDeviceAddress = 'last_bt_address';
  static const _kLastDeviceKind = 'last_bt_kind';
  static const _kLocaleCode = 'app_locale_code';
  static const _kThemeMode = 'app_theme_mode';
  static const _kAutoReconnect = 'app_auto_reconnect';
  static const _kChecklistPrefix = 'hw_chk_';
  static const _kMqttBroker = 'mqtt_broker_host';
  static const _kMqttPort = 'mqtt_broker_port';
  static const _kMqttTls = 'mqtt_use_tls';
  static const _kMqttDeviceId = 'mqtt_device_id';
  static const _kMqttUser = 'mqtt_username';
  static const _kMqttPass = 'mqtt_password';
  static const _kFarmLocation = 'farm_location_json';
  static const _kCachedWeather = 'cached_weather_json';
  static const _kAdvisoryPrefix = 'cached_advisory_';
  static const _kCustomCrops = 'custom_crops_v1';

  Future<String> loadLocaleCode() async {
    final prefs = await _prefsFuture;
    return prefs.getString(_kLocaleCode) ?? 'en';
  }

  Future<void> saveLocaleCode(String localeCode) async {
    final prefs = await _prefsFuture;
    await prefs.setString(_kLocaleCode, localeCode);
  }

  Future<ThemeMode> loadThemeMode() async {
    final prefs = await _prefsFuture;
    switch (prefs.getString(_kThemeMode)) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await _prefsFuture;
    final wire = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await prefs.setString(_kThemeMode, wire);
  }

  Future<bool> loadAutoReconnect() async {
    final prefs = await _prefsFuture;
    return prefs.getBool(_kAutoReconnect) ?? true;
  }

  Future<void> saveAutoReconnect(bool enabled) async {
    final prefs = await _prefsFuture;
    await prefs.setBool(_kAutoReconnect, enabled);
  }

  Future<Map<String, bool>> loadChecklistState(List<String> keys) async {
    final prefs = await _prefsFuture;
    return {
      for (final key in keys) key: prefs.getBool('$_kChecklistPrefix$key') ?? false,
    };
  }

  Future<void> saveChecklistItem(String key, bool checked) async {
    final prefs = await _prefsFuture;
    await prefs.setBool('$_kChecklistPrefix$key', checked);
  }

  Future<ThresholdConfig> loadThresholds() async {
    final prefs = await _prefsFuture;
    return ThresholdConfig(
      soilStartPct:
          prefs.getInt(_kSoilStart) ?? ThresholdConfig.defaultSoilStartPct,
      soilStopPct:
          prefs.getInt(_kSoilStop) ?? ThresholdConfig.defaultSoilStopPct,
      soilDryRaw: prefs.getInt(_kSoilDryRaw) ?? ThresholdConfig.defaultSoilDryRaw,
      soilWetRaw: prefs.getInt(_kSoilWetRaw) ?? ThresholdConfig.defaultSoilWetRaw,
      tankLowRaw: prefs.getInt(_kTankLowRaw) ?? ThresholdConfig.defaultTankLowRaw,
      tankFullRaw:
          prefs.getInt(_kTankFullRaw) ?? ThresholdConfig.defaultTankFullRaw,
    );
  }

  Future<void> saveThresholds(ThresholdConfig config) async {
    final prefs = await _prefsFuture;
    await Future.wait([
      prefs.setInt(_kSoilStart, config.soilStartPct),
      prefs.setInt(_kSoilStop, config.soilStopPct),
      prefs.setInt(_kSoilDryRaw, config.soilDryRaw),
      prefs.setInt(_kSoilWetRaw, config.soilWetRaw),
      prefs.setInt(_kTankLowRaw, config.tankLowRaw),
      prefs.setInt(_kTankFullRaw, config.tankFullRaw),
    ]);
  }

  Future<(String host, int port)> loadTcpEndpoint() async {
    final prefs = await _prefsFuture;
    return (
      prefs.getString(_kTcpHost) ?? '192.168.4.1',
      prefs.getInt(_kTcpPort) ?? 8888,
    );
  }

  Future<void> saveTcpEndpoint(String host, int port) async {
    final prefs = await _prefsFuture;
    final trimmed = host.trim();
    final current = prefs.getStringList(_kRecentWifi) ?? const [];
    final entry = '$trimmed:$port';
    final updated = <String>[
      entry,
      ...current.where((e) => e != entry),
    ].take(4).toList();
    await Future.wait([
      prefs.setString(_kTcpHost, trimmed),
      prefs.setInt(_kTcpPort, port),
      prefs.setStringList(_kRecentWifi, updated),
    ]);
  }

  Future<List<(String host, int port)>> loadRecentWifiEndpoints() async {
    final prefs = await _prefsFuture;
    final raw = prefs.getStringList(_kRecentWifi) ?? const [];
    final parsed = <(String, int)>[];
    for (final item in raw) {
      final idx = item.lastIndexOf(':');
      if (idx <= 0 || idx >= item.length - 1) continue;
      final host = item.substring(0, idx).trim();
      final port = int.tryParse(item.substring(idx + 1).trim());
      if (host.isNotEmpty && port != null && port >= 1 && port <= 65535) {
        parsed.add((host, port));
      }
    }
    if (!parsed.any((e) => e.$1 == '192.168.4.1' && e.$2 == 8888)) {
      parsed.add(('192.168.4.1', 8888));
    }
    return parsed;
  }

  Future<DeviceEndpoint?> loadLastDevice() async {
    final prefs = await _prefsFuture;
    final address = prefs.getString(_kLastDeviceAddress);
    if (address == null || address.isEmpty) return null;
    final kindIndex = prefs.getInt(_kLastDeviceKind) ?? 0;
    final kind = kindIndex >= 0 && kindIndex < TransportKind.values.length
        ? TransportKind.values[kindIndex]
        : TransportKind.bluetoothClassic;
    return DeviceEndpoint(
      id: prefs.getString(_kLastDeviceId) ?? address,
      name: prefs.getString(_kLastDeviceName) ?? 'Greenhouse Controller',
      address: address,
      kind: kind,
      bonded: true,
    );
  }

  Future<void> saveLastDevice(DeviceEndpoint endpoint) async {
    if (endpoint.kind == TransportKind.simulator ||
        endpoint.kind == TransportKind.mqttCloud) {
      return;
    }
    final prefs = await _prefsFuture;
    await Future.wait([
      prefs.setString(_kLastDeviceId, endpoint.id),
      prefs.setString(_kLastDeviceName, endpoint.name),
      prefs.setString(_kLastDeviceAddress, endpoint.address),
      prefs.setInt(_kLastDeviceKind, endpoint.kind.index),
    ]);
  }

  Future<MqttConfig> loadMqttConfig() async {
    final prefs = await _prefsFuture;
    return MqttConfig(
      brokerHost: prefs.getString(_kMqttBroker) ?? 'broker.hivemq.com',
      port: prefs.getInt(_kMqttPort) ?? 8883,
      useTls: prefs.getBool(_kMqttTls) ?? true,
      deviceId: prefs.getString(_kMqttDeviceId) ?? 'agropulse-01',
      username: prefs.getString(_kMqttUser) ?? '',
      password: prefs.getString(_kMqttPass) ?? '',
    );
  }

  Future<void> saveMqttConfig(MqttConfig config) async {
    final prefs = await _prefsFuture;
    await Future.wait([
      prefs.setString(_kMqttBroker, config.brokerHost.trim()),
      prefs.setInt(_kMqttPort, config.port),
      prefs.setBool(_kMqttTls, config.useTls),
      prefs.setString(_kMqttDeviceId, config.cleanDeviceId),
      prefs.setString(_kMqttUser, config.username.trim()),
      prefs.setString(_kMqttPass, config.password),
    ]);
  }

  Future<FarmLocation> loadFarmLocation() async {
    final prefs = await _prefsFuture;
    final raw = prefs.getString(_kFarmLocation);
    if (raw == null || raw.isEmpty) return FarmLocation.defaultLocation;
    try {
      return FarmLocation.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return FarmLocation.defaultLocation;
    }
  }

  Future<void> saveFarmLocation(FarmLocation location) async {
    final prefs = await _prefsFuture;
    await prefs.setString(_kFarmLocation, jsonEncode(location.toJson()));
  }

  Future<WeatherForecastSnapshot?> loadCachedWeather() async {
    final prefs = await _prefsFuture;
    final raw = prefs.getString(_kCachedWeather);
    if (raw == null || raw.isEmpty) return null;
    try {
      return WeatherForecastSnapshot.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> saveCachedWeather(WeatherForecastSnapshot snapshot) async {
    final prefs = await _prefsFuture;
    await prefs.setString(_kCachedWeather, jsonEncode(snapshot.toJson()));
  }

  Future<OnlineCropAdvisory?> loadCropAdvisory(String cropId) async {
    final prefs = await _prefsFuture;
    final raw = prefs.getString('$_kAdvisoryPrefix$cropId');
    if (raw == null || raw.isEmpty) return null;
    try {
      return OnlineCropAdvisory.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> saveCropAdvisory(OnlineCropAdvisory advisory) async {
    final prefs = await _prefsFuture;
    await prefs.setString(
      '$_kAdvisoryPrefix${advisory.cropId}',
      jsonEncode(advisory.toJson()),
    );
  }

  Future<List<CustomCropInput>> loadCustomCrops() async {
    final prefs = await _prefsFuture;
    final raw = prefs.getString(_kCustomCrops);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(CustomCropInput.fromJson)
          .where((c) => c.id.isNotEmpty && c.name.isNotEmpty)
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveCustomCrops(List<CustomCropInput> crops) async {
    final prefs = await _prefsFuture;
    await prefs.setString(
      _kCustomCrops,
      jsonEncode([for (final crop in crops) crop.toJson()]),
    );
  }
}
