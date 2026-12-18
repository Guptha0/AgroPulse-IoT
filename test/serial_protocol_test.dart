import 'package:flutter_test/flutter_test.dart';
import 'package:greenhouse_iot/core/models/telemetry_snapshot.dart';
import 'package:greenhouse_iot/core/models/threshold_config.dart';
import 'package:greenhouse_iot/core/protocol/serial_protocol.dart';

void main() {
  group('LineFramingDecoder', () {
    test('reassembles fragmented UART chunks and normalizes CRLF', () {
      final decoder = LineFramingDecoder();

      expect(decoder.addChunk('DATA,soilPct:42,'), isEmpty);
      expect(
        decoder.addChunk('soilRaw:540\r\nMODE:AUTO\nPUMP1:'),
        equals(['DATA,soilPct:42,soilRaw:540', 'MODE:AUTO']),
      );
      expect(decoder.addChunk('1\r\n'), equals(['PUMP1:1']));
    });

    test('drops oversized corrupt line without newline cleanly', () {
      final decoder = LineFramingDecoder(maxLineLength: 16);
      expect(decoder.addChunk('${'A' * 30}\nOK\n'), equals(['OK']));
    });
  });

  group('TelemetryParser', () {
    test('parses valid 1Hz Arduino telemetry frame', () {
      const frame =
          'DATA,soilPct:36,soilRaw:690,soilStat:DRY,tankRaw:450,tankStat:MEDIUM,pump1:1,pump2:0,mode:AUTO';

      final snap = TelemetryParser.parse(frame);
      expect(snap, isNotNull);
      expect(snap!.soilPct, 36);
      expect(snap.soilRaw, 690);
      expect(snap.soilStatus, SoilStatus.dry);
      expect(snap.tankRaw, 450);
      expect(snap.tankStatus, TankLevelStatus.medium);
      expect(snap.pump1On, isTrue);
      expect(snap.pump2On, isFalse);
      expect(snap.mode, ControlMode.auto);
      expect(snap.isDryRunLocked, isFalse);
    });

    test('detects dry-run lock when tank is EMPTY or <= 100', () {
      const emptyStatusFrame =
          'DATA,soilPct:28,soilRaw:740,soilStat:DRY,tankRaw:95,tankStat:EMPTY,pump1:0,pump2:1,mode:MANUAL';
      final snap = TelemetryParser.parse(emptyStatusFrame)!;
      expect(snap.tankStatus, TankLevelStatus.empty);
      expect(snap.isDryRunLocked, isTrue);
    });

    test('ignores non-telemetry ACK lines and malformed frames', () {
      expect(TelemetryParser.parse('ACK:MODE=MANUAL'), isNull);
      expect(TelemetryParser.parse('DATA,soilPct:45'), isNull);
      expect(
        TelemetryParser.parse(
          'DATA,soilPct:abc,soilRaw:500,soilStat:OPTIMAL,tankRaw:500,tankStat:FULL,pump1:0,pump2:0,mode:AUTO',
        ),
        isNull,
      );
    });
  });

  group('CommandEncoder & ThresholdConfig', () {
    test('encodes exact protocol commands with newline terminator', () {
      expect(CommandEncoder.setMode(ControlMode.auto), 'MODE:AUTO\n');
      expect(CommandEncoder.setMode(ControlMode.manual), 'MODE:MANUAL\n');
      expect(CommandEncoder.setPump1(true), 'PUMP1:1\n');
      expect(CommandEncoder.setPump1(false), 'PUMP1:0\n');
      expect(CommandEncoder.setPump2(true), 'PUMP2:1\n');
      expect(CommandEncoder.setPump2(false), 'PUMP2:0\n');

      const cfg = ThresholdConfig(
        soilStartPct: 40,
        soilStopPct: 75,
        soilDryRaw: 1023,
        soilWetRaw: 300,
        tankLowRaw: 300,
        tankFullRaw: 600,
      );
      expect(
        CommandEncoder.encodeConfig(cfg),
        'CFG:SOIL_START=40,SOIL_STOP=75,TANK_LOW=300,TANK_FULL=600\n',
      );
      expect(
        CommandEncoder.encodeCalibration(cfg),
        'CAL:DRY_RAW=1023,WET_RAW=300\n',
      );
    });

    test('validates hysteresis and safety bounds', () {
      expect(const ThresholdConfig().validate(), isNull);
      expect(
        const ThresholdConfig(soilStartPct: 75, soilStopPct: 76).validate(),
        isNotNull,
      );
      expect(
        const ThresholdConfig(tankLowRaw: 90).validate(),
        isNotNull,
      );
      expect(
        const ThresholdConfig(tankLowRaw: 400, tankFullRaw: 420).validate(),
        isNotNull,
      );
    });
  });
}
