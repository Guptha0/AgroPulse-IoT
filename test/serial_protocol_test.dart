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

    test('parses dual-soil ESP-32S JSON payloads cleanly', () {
      const json1 =
          '{"soil1":50,"soil2":52,"tank":67,"temp":29.2,"hum":62.0,"pump1":0,"pump2":0}';
      final snap1 = TelemetryParser.parse(json1);
      expect(snap1, isNotNull);
      expect(snap1!.soil1Pct, 50);
      expect(snap1.soilPct, 50);
      expect(snap1.soil2Pct, 52);
      expect(snap1.tankPct, 67);
      expect(snap1.tankFillRatio, closeTo(0.67, 0.001));
      expect(snap1.temperatureC, 29.2);
      expect(snap1.humidityPct, 62.0);
      expect(snap1.pump1On, isFalse);
      expect(snap1.pump2On, isFalse);
      expect(snap1.isDryRunLocked, isFalse);

      const json2 =
          '{"soil1":45,"soil2":41,"tank":70,"temp":28.4,"hum":61.5,"pump1":0,"pump2":0}';
      final snap2 = TelemetryParser.parse(json2)!;
      expect(snap2.soil1Pct, 45);
      expect(snap2.soil2Pct, 41);
      expect(snap2.tankPct, 70);
      expect(snap2.temperatureC, 28.4);
      expect(snap2.humidityPct, 61.5);
    });

    test('falls back from soil1 to soil and marks soil2 null when absent', () {
      const singleSoilA =
          '{"soil":48,"tank":70,"temp":28.5,"hum":61.0,"pump1":0,"pump2":0}';
      final snapA = TelemetryParser.parse(singleSoilA);
      expect(snapA, isNotNull);
      expect(snapA!.soil1Pct, 48);
      expect(snapA.soil2Pct, isNull);
      expect(snapA.tankPct, 70);
      expect(snapA.temperatureC, 28.5);
      expect(snapA.humidityPct, 61.0);
      expect(snapA.pump1On, isFalse);
      expect(snapA.pump2On, isFalse);

      const singleSoilB =
          '{"soil":48,"tank":65,"temp":29.0,"hum":60.0,"pump1":1,"pump2":0}';
      final snapB = TelemetryParser.parse(singleSoilB)!;
      expect(snapB.soil1Pct, 48);
      expect(snapB.soil2Pct, isNull);
      expect(snapB.tankPct, 65);
      expect(snapB.temperatureC, 29.0);
      expect(snapB.humidityPct, 60.0);
      expect(snapB.pump1On, isTrue);
      expect(snapB.pump2On, isFalse);
    });

    test('parses numeric strings, booleans, ON/OFF and ignores status/malformed JSON',
        () {
      const mixed =
          '  {"soil1":"42","soil2":"38.4","tank":"75","temp":"28.0","hum":"60.0","pump1":"ON","pump2":true} \r ';
      final snap = TelemetryParser.parse(mixed)!;
      expect(snap.soil1Pct, 42);
      expect(snap.soil2Pct, 38);
      expect(snap.tankPct, 75);
      expect(snap.temperatureC, 28.0);
      expect(snap.humidityPct, 60.0);
      expect(snap.pump1On, isTrue);
      expect(snap.pump2On, isTrue);

      expect(TelemetryParser.parse('{"status":"waiting_for_uno"}'), isNull);
      expect(TelemetryParser.isStatusJson('{"status":"waiting_for_uno"}'), isTrue);
      expect(TelemetryParser.parse('{"soil1":50, broken'), isNull);
      expect(TelemetryParser.parse('[Wi-Fi] connected'), isNull);
    });

    test('LineFramingDecoder.addBytes buffers split UTF-8 byte chunks until newline',
        () {
      final decoder = LineFramingDecoder();
      expect(decoder.addBytes('{"soil1":50,"soil2":52,'.codeUnits), isEmpty);
      expect(
        decoder.addBytes('"tank":67,"temp":29.2,"hum":62.0,"pump1":0,"pump2":0}\r\n   \r\n[DBG] ok\n'.codeUnits),
        equals([
          '{"soil1":50,"soil2":52,"tank":67,"temp":29.2,"hum":62.0,"pump1":0,"pump2":0}',
          '[DBG] ok',
        ]),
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
