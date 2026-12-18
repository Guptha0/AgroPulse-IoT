import 'package:flutter/foundation.dart';

import '../../l10n/app_localizations.dart';

/// Semantic severity/category for human-readable greenhouse activity logs.
enum ActivityCategory {
  irrigation,
  refill,
  safety,
  mode,
  config,
  connection,
}

/// Structured event code so historical activity logs translate cleanly when locale changes.
enum ActivityEventCode {
  initialized,
  demoStarted,
  demoStopped,
  connected,
  connecting,
  disconnected,
  pump1On,
  pump1Off,
  pump2On,
  pump2Off,
  dryRunLocked,
  dryRunCleared,
  modeChanged,
  thresholdsSynced,
  thresholdsSavedLocal,
  blockedPump1,
  ackCfg,
  ackCal,
  ackMode,
  ackPump,
  controllerErr,
  staleCleared,
  scenarioApplied,
  custom,
}

/// Human-readable event entry displayed in the Activity Log.
@immutable
class ActivityEvent {
  const ActivityEvent({
    required this.timestamp,
    required this.message,
    required this.category,
    this.code = ActivityEventCode.custom,
    this.params = const {},
  });

  final DateTime timestamp;
  final String message;
  final ActivityCategory category;
  final ActivityEventCode code;
  final Map<String, Object?> params;

  /// Returns a localized message using the active [AppLocalizations].
  String localizedMessage(AppLocalizations l10n) {
    return switch (code) {
      ActivityEventCode.initialized => l10n.actInitialized,
      ActivityEventCode.demoStarted => l10n.actDemoStarted,
      ActivityEventCode.demoStopped => l10n.actDemoStopped,
      ActivityEventCode.connected => l10n.actConnected(
          (params['name'] as String?) ?? 'Controller',
          (params['baud'] as int?) ?? 9600,
        ),
      ActivityEventCode.connecting => l10n.actConnecting(
          (params['name'] as String?) ?? 'Controller',
        ),
      ActivityEventCode.disconnected => l10n.actDisconnected,
      ActivityEventCode.pump1On => l10n.actPump1On(
          (params['soilPct'] as int?) ?? 0,
        ),
      ActivityEventCode.pump1Off => l10n.actPump1Off(
          (params['soilPct'] as int?) ?? 0,
        ),
      ActivityEventCode.pump2On => l10n.actPump2On(
          (params['tankRaw'] as int?) ?? 0,
        ),
      ActivityEventCode.pump2Off => l10n.actPump2Off(
          (params['tankRaw'] as int?) ?? 0,
        ),
      ActivityEventCode.dryRunLocked => l10n.actDryRunLocked(
          (params['tankRaw'] as int?) ?? 0,
        ),
      ActivityEventCode.dryRunCleared => l10n.actDryRunCleared(
          (params['tankRaw'] as int?) ?? 0,
        ),
      ActivityEventCode.modeChanged => l10n.actModeChanged(
          (params['mode'] as String?) ?? 'AUTO',
        ),
      ActivityEventCode.thresholdsSynced => l10n.actThresholdsSynced(
          (params['start'] as int?) ?? 40,
          (params['stop'] as int?) ?? 75,
          (params['low'] as int?) ?? 300,
          (params['full'] as int?) ?? 600,
        ),
      ActivityEventCode.thresholdsSavedLocal => l10n.actThresholdsSavedLocal,
      ActivityEventCode.blockedPump1 => l10n.actBlockedPump1,
      ActivityEventCode.ackCfg => l10n.actAckCfg,
      ActivityEventCode.ackCal => l10n.actAckCal,
      ActivityEventCode.ackMode => l10n.actAckMode(
          (params['mode'] as String?) ?? 'AUTO',
        ),
      ActivityEventCode.ackPump => l10n.actAckPump(
          (params['detail'] as String?) ?? '',
        ),
      ActivityEventCode.controllerErr => l10n.actControllerErr(
          (params['code'] as String?) ?? '',
        ),
      ActivityEventCode.staleCleared => l10n.actStaleCleared,
      ActivityEventCode.scenarioApplied => l10n.actScenarioApplied(
          (params['label'] as String?) ?? '',
        ),
      ActivityEventCode.custom => message,
    };
  }
}

/// Direction of raw UART serial traffic.
enum SerialDirection {
  rx('RX'),
  tx('TX'),
  sys('SYS');

  const SerialDirection(this.label);

  final String label;
}

/// Raw frame entry displayed in the Serial Console view.
@immutable
class SerialFrameEntry {
  const SerialFrameEntry({
    required this.timestamp,
    required this.direction,
    required this.payload,
  });

  final DateTime timestamp;
  final SerialDirection direction;
  final String payload;
}
