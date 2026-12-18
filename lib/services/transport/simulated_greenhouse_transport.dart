import 'dart:async';
import 'dart:math' as math;

import '../../core/models/device_endpoint.dart';
import '../../core/models/telemetry_snapshot.dart';
import '../../core/models/threshold_config.dart';
import 'greenhouse_transport.dart';

/// Quick test scenarios selectable in Demo/Simulation Mode.
enum DemoScenario {
  normal('Balanced'),
  drySoil('Dry Soil (<40%)'),
  emptyTankDryRun('Empty Tank (Dry-Run Lockout)'),
  wetSoil('Saturated Soil');

  const DemoScenario(this.label);

  final String label;
}

/// Software-emulated Arduino Uno + HC-05 controller speaking the exact 1 Hz serial protocol.
class SimulatedGreenhouseTransport implements GreenhouseTransport {
  SimulatedGreenhouseTransport({
    this.tickInterval = const Duration(seconds: 1),
  });

  final Duration tickInterval;

  final StreamController<String> _incomingLinesController =
      StreamController<String>.broadcast();
  final StreamController<ConnectionStatus> _statusController =
      StreamController<ConnectionStatus>.broadcast();
  final StreamController<int?> _rssiController =
      StreamController<int?>.broadcast();
  final StreamController<String> _errorController =
      StreamController<String>.broadcast();

  Timer? _tickTimer;
  final math.Random _random = math.Random(42);
  ConnectionStatus _currentStatus = ConnectionStatus.disconnected;
  DeviceEndpoint? _activeEndpoint;

  // Simulated hardware state (mirrors Arduino Uno sketch state variables).
  ThresholdConfig _config = const ThresholdConfig();
  double _soilPct = 52.0;
  double _tankRaw = 460.0;
  bool _pump1On = false;
  bool _pump2On = false;
  ControlMode _mode = ControlMode.auto;
  int _tickCount = 0;
  bool _disposed = false;

  @override
  Stream<String> get incomingLines => _incomingLinesController.stream;

  @override
  Stream<ConnectionStatus> get statusStream => _statusController.stream;

  @override
  Stream<int?> get rssiStream => _rssiController.stream;

  @override
  Stream<String> get errorMessages => _errorController.stream;

  @override
  ConnectionStatus get currentStatus => _currentStatus;

  @override
  DeviceEndpoint? get activeEndpoint => _activeEndpoint;

  void _setStatus(ConnectionStatus status) {
    if (_currentStatus == status) return;
    _currentStatus = status;
    if (!_statusController.isClosed) {
      _statusController.add(status);
    }
  }

  /// Applies an instant test scenario while running in Demo Mode.
  void applyScenario(DemoScenario scenario) {
    switch (scenario) {
      case DemoScenario.normal:
        _soilPct = 54;
        _tankRaw = 470;
        _pump1On = false;
        _pump2On = false;
      case DemoScenario.drySoil:
        _soilPct = 34;
        _tankRaw = 520;
        if (_mode == ControlMode.auto) {
          _pump1On = true;
        }
      case DemoScenario.emptyTankDryRun:
        _tankRaw = 78;
        _soilPct = 32;
        _pump1On = false;
        if (_mode == ControlMode.auto) {
          _pump2On = true;
        }
      case DemoScenario.wetSoil:
        _soilPct = 86;
        _tankRaw = 640;
        _pump1On = false;
        _pump2On = false;
    }
    if (_currentStatus == ConnectionStatus.demo) {
      _emitTelemetryFrame();
    }
  }

  @override
  Future<void> connect(DeviceEndpoint endpoint) async {
    if (_disposed) return;
    await disconnect();
    if (_disposed) return;
    _activeEndpoint = endpoint;
    _setStatus(ConnectionStatus.demo);
    if (!_rssiController.isClosed) {
      _rssiController.add(-52);
    }

    // Emit an initial telemetry frame immediately so the dashboard populates without delay.
    _emitTelemetryFrame();

    _tickTimer = Timer.periodic(tickInterval, (_) {
      if (_disposed) return;
      _stepPhysicsAndControl();
      _emitTelemetryFrame();
    });
  }

  @override
  Future<void> disconnect() async {
    _tickTimer?.cancel();
    _tickTimer = null;
    _activeEndpoint = null;
    _setStatus(ConnectionStatus.disconnected);
    if (!_rssiController.isClosed) {
      _rssiController.add(null);
    }
  }

  @override
  Future<void> sendLine(String line) async {
    if (_currentStatus != ConnectionStatus.demo) {
      throw StateError('Demo simulator is not active.');
    }
    final cmd = line.trim();
    if (cmd.isEmpty) return;

    if (cmd == 'MODE:AUTO') {
      _mode = ControlMode.auto;
      if (!_incomingLinesController.isClosed) {
        _incomingLinesController.add('ACK:MODE=AUTO');
      }
      _stepPhysicsAndControl(applyDrift: false);
    } else if (cmd == 'MODE:MANUAL') {
      _mode = ControlMode.manual;
      if (!_incomingLinesController.isClosed) {
        _incomingLinesController.add('ACK:MODE=MANUAL');
      }
    } else if (cmd.startsWith('PUMP1:')) {
      final requested = cmd.endsWith(':1');
      if (_mode == ControlMode.manual) {
        if (requested && _tankRaw.round() <= TelemetrySnapshot.dryRunRawCutoff) {
          _pump1On = false;
          if (!_incomingLinesController.isClosed) {
            _incomingLinesController.add('ERR:DRY_RUN_LOCKOUT');
          }
        } else {
          _pump1On = requested;
          if (!_incomingLinesController.isClosed) {
            _incomingLinesController.add('ACK:PUMP1=${_pump1On ? 1 : 0}');
          }
        }
      } else {
        if (!_incomingLinesController.isClosed) {
          _incomingLinesController.add('ERR:IGNORED_IN_AUTO');
        }
      }
    } else if (cmd.startsWith('PUMP2:')) {
      final requested = cmd.endsWith(':1');
      if (_mode == ControlMode.manual) {
        _pump2On = requested;
        if (!_incomingLinesController.isClosed) {
          _incomingLinesController.add('ACK:PUMP2=${_pump2On ? 1 : 0}');
        }
      } else {
        if (!_incomingLinesController.isClosed) {
          _incomingLinesController.add('ERR:IGNORED_IN_AUTO');
        }
      }
    } else if (cmd.startsWith('CFG:')) {
      _parseConfigCommand(cmd.substring(4));
      if (!_incomingLinesController.isClosed) {
        _incomingLinesController.add('ACK:CFG_UPDATED');
      }
    } else if (cmd.startsWith('CAL:')) {
      _parseCalibrationCommand(cmd.substring(4));
      if (!_incomingLinesController.isClosed) {
        _incomingLinesController.add('ACK:CAL_UPDATED');
      }
    } else if (cmd == 'REFRESH' || cmd == 'PING') {
      if (!_incomingLinesController.isClosed) {
        _incomingLinesController.add(
          cmd == 'PING' ? 'ACK:PONG' : 'ACK:REFRESH',
        );
      }
    } else {
      if (!_incomingLinesController.isClosed) {
        _incomingLinesController.add('ERR:UNKNOWN_CMD');
      }
    }

    _emitTelemetryFrame();
  }

  void _parseConfigCommand(String body) {
    var start = _config.soilStartPct;
    var stop = _config.soilStopPct;
    var tankLow = _config.tankLowRaw;
    var tankFull = _config.tankFullRaw;

    for (final part in body.split(',')) {
      final kv = part.split('=');
      if (kv.length != 2) continue;
      final value = int.tryParse(kv[1].trim());
      if (value == null) continue;
      switch (kv[0].trim()) {
        case 'SOIL_START':
          start = value.clamp(5, 90);
        case 'SOIL_STOP':
          stop = value.clamp(10, 98);
        case 'TANK_LOW':
          tankLow = value.clamp(101, 850);
        case 'TANK_FULL':
          tankFull = value.clamp(150, 1023);
      }
    }
    _config = _config.copyWith(
      soilStartPct: start,
      soilStopPct: stop,
      tankLowRaw: tankLow,
      tankFullRaw: tankFull,
    );
  }

  void _parseCalibrationCommand(String body) {
    var dry = _config.soilDryRaw;
    var wet = _config.soilWetRaw;

    for (final part in body.split(',')) {
      final kv = part.split('=');
      if (kv.length != 2) continue;
      final value = int.tryParse(kv[1].trim());
      if (value == null) continue;
      switch (kv[0].trim()) {
        case 'DRY_RAW':
          dry = value.clamp(100, 1023);
        case 'WET_RAW':
          wet = value.clamp(0, 900);
      }
    }
    _config = _config.copyWith(soilDryRaw: dry, soilWetRaw: wet);
  }

  void _stepPhysicsAndControl({bool applyDrift = true}) {
    _tickCount++;

    if (applyDrift) {
      // Natural greenhouse soil drying vs active irrigation.
      if (_pump1On && _tankRaw > TelemetrySnapshot.dryRunRawCutoff) {
        _soilPct = (_soilPct + 3.4).clamp(0.0, 100.0);
        _tankRaw = (_tankRaw - 14.0).clamp(0.0, 1023.0);
      } else {
        _soilPct = (_soilPct - 0.55).clamp(0.0, 100.0);
      }

      // Tank refill pump replenishes tank ADC smoothly.
      if (_pump2On) {
        _tankRaw = (_tankRaw + 28.0).clamp(0.0, 1023.0);
      } else if (!_pump1On && _tankRaw > 120) {
        _tankRaw = (_tankRaw - 0.4).clamp(0.0, 1023.0);
      }

      // Subtle RSSI jitter for realistic live signal indicator.
      if (_tickCount % 3 == 0 && !_rssiController.isClosed) {
        _rssiController.add(-50 - _random.nextInt(9));
      }
    }

    final int tankInt = _tankRaw.round();
    final int soilInt = _soilPct.round();

    // Hardware dry-run safety interlock always protects Pump 1 regardless of mode.
    if (tankInt <= TelemetrySnapshot.dryRunRawCutoff) {
      _pump1On = false;
    }

    if (_mode == ControlMode.auto) {
      if (tankInt <= TelemetrySnapshot.dryRunRawCutoff) {
        _pump1On = false;
      } else if (!_pump1On && soilInt < _config.soilStartPct) {
        _pump1On = true;
      } else if (_pump1On && soilInt >= _config.soilStopPct) {
        _pump1On = false;
      }

      if (!_pump2On && tankInt < _config.tankLowRaw) {
        _pump2On = true;
      } else if (_pump2On && tankInt >= _config.tankFullRaw) {
        _pump2On = false;
      }
    }
  }

  void _emitTelemetryFrame() {
    if (_incomingLinesController.isClosed) return;

    final int soilPct = _soilPct.round().clamp(0, 100);
    final int soilRaw = (_config.soilDryRaw -
            ((soilPct / 100.0) * (_config.soilDryRaw - _config.soilWetRaw)))
        .round()
        .clamp(0, 1023);
    final int tankRaw = _tankRaw.round().clamp(0, 1023);

    final soilStat = soilPct < _config.soilStartPct
        ? SoilStatus.dry
        : (soilPct > 80 ? SoilStatus.wet : SoilStatus.optimal);

    final TankLevelStatus tankStat;
    if (tankRaw <= TelemetrySnapshot.dryRunRawCutoff) {
      tankStat = TankLevelStatus.empty;
    } else if (tankRaw < _config.tankLowRaw) {
      tankStat = TankLevelStatus.low;
    } else if (tankRaw < _config.tankFullRaw) {
      tankStat = TankLevelStatus.medium;
    } else {
      tankStat = TankLevelStatus.full;
    }

    final frame = 'DATA,'
        'soilPct:$soilPct,'
        'soilRaw:$soilRaw,'
        'soilStat:${soilStat.wireValue},'
        'tankRaw:$tankRaw,'
        'tankStat:${tankStat.wireValue},'
        'pump1:${_pump1On ? 1 : 0},'
        'pump2:${_pump2On ? 1 : 0},'
        'mode:${_mode.wireValue}';

    _incomingLinesController.add(frame);
  }

  @override
  Future<void> dispose() async {
    _disposed = true;
    _tickTimer?.cancel();
    await _incomingLinesController.close();
    await _statusController.close();
    await _rssiController.close();
    await _errorController.close();
  }
}
