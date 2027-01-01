import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/models/telemetry_snapshot.dart';
import '../../core/models/threshold_config.dart';
import '../../l10n/app_localizations.dart';

/// Farmer-friendly soil moisture gauge card with plain-language status badge
/// and active watering target range.
class SoilMoistureGaugeCard extends StatelessWidget {
  const SoilMoistureGaugeCard({
    super.key,
    required this.telemetry,
    required this.config,
  });

  final TelemetrySnapshot? telemetry;
  final ThresholdConfig config;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final soil1Pct = telemetry?.soil1Pct;
    final soil2Pct = telemetry?.soil2Pct;
    final pct = soil1Pct ?? 0;
    final status = telemetry?.soilStatusOrNull;

    final statusColor = switch (status) {
      SoilStatus.dry => tokens.amber,
      SoilStatus.optimal => tokens.emerald,
      SoilStatus.wet => tokens.waterBlue,
      null => tokens.textMuted,
    };

    final badgeLabel = switch (status) {
      SoilStatus.dry => l10n.soilBadgeDry,
      SoilStatus.optimal => l10n.soilBadgeOptimal,
      SoilStatus.wet => l10n.soilBadgeWet,
      null => telemetry == null ? l10n.badgeOffline : '--',
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.grass_rounded,
                  size: 20,
                  color: tokens.emerald,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.soilMoistureTitle,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: tokens.textPrimary,
                    ),
                  ),
                ),
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: statusColor.withValues(alpha: 0.55),
                      ),
                    ),
                    child: Text(
                      badgeLabel,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: statusColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Center(
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: pct.toDouble()),
                duration: const Duration(milliseconds: 520),
                curve: Curves.easeOutCubic,
                builder: (context, animatedPct, _) {
                  return SizedBox(
                    width: 158,
                    height: 158,
                    child: CustomPaint(
                      painter: _RadialMoisturePainter(
                        percentage: animatedPct,
                        accentColor: statusColor,
                        trackColor: tokens.surfaceRaised,
                        bandColor: tokens.emerald,
                        amberColor: tokens.amber,
                        tipDotColor: tokens.textPrimary,
                        startThresholdPct: config.soilStartPct,
                        stopThresholdPct: config.soilStopPct,
                        hasData: soil1Pct != null,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              soil1Pct == null
                                  ? '--'
                                  : '${animatedPct.round()}%',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w800,
                                color: soil1Pct == null
                                    ? tokens.textMuted
                                    : tokens.textPrimary,
                                fontFeatures: const [FontFeature.tabularFigures()],
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.calibratedSoilLabel,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: tokens.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Row(
              key: const Key('soil_dual_readings_row'),
              children: [
                Expanded(
                  child: _SoilSensorChip(
                    key: const Key('soil1_reading_tile'),
                    label: l10n.soil1Label,
                    pct: soil1Pct,
                    config: config,
                    tokens: tokens,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SoilSensorChip(
                    key: const Key('soil2_reading_tile'),
                    label: l10n.soil2Label,
                    pct: soil2Pct,
                    config: config,
                    tokens: tokens,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: tokens.surfaceRaised,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: tokens.border),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.track_changes_rounded,
                    size: 15,
                    color: tokens.emerald,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      l10n.idealRangeLabel(
                        config.soilStartPct,
                        config.soilStopPct,
                      ),
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: tokens.textPrimary,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SoilSensorChip extends StatelessWidget {
  const _SoilSensorChip({
    super.key,
    required this.label,
    required this.pct,
    required this.config,
    required this.tokens,
  });

  final String label;
  final int? pct;
  final ThresholdConfig config;
  final AgroThemeTokens tokens;

  @override
  Widget build(BuildContext context) {
    final Color accent;
    if (pct == null) {
      accent = tokens.textMuted;
    } else if (pct! < config.soilStartPct) {
      accent = tokens.amber;
    } else if (pct! > config.soilStopPct) {
      accent = tokens.waterBlue;
    } else {
      accent = tokens.emerald;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: tokens.surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: pct != null ? accent.withValues(alpha: 0.45) : tokens.border,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: tokens.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            pct == null ? '--' : '$pct%',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: pct == null ? tokens.textMuted : accent,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _RadialMoisturePainter extends CustomPainter {
  _RadialMoisturePainter({
    required this.percentage,
    required this.accentColor,
    required this.trackColor,
    required this.bandColor,
    required this.amberColor,
    required this.tipDotColor,
    required this.startThresholdPct,
    required this.stopThresholdPct,
    required this.hasData,
  });

  final double percentage;
  final Color accentColor;
  final Color trackColor;
  final Color bandColor;
  final Color amberColor;
  final Color tipDotColor;
  final int startThresholdPct;
  final int stopThresholdPct;
  final bool hasData;

  static const double _startAngle = 150 * math.pi / 180;
  static const double _sweepTotal = 240 * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) / 2) - 12;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 13
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, _startAngle, _sweepTotal, false, trackPaint);

    final innerRect = Rect.fromCircle(center: center, radius: radius - 11);
    final startFrac = (startThresholdPct / 100.0).clamp(0.0, 1.0);
    final stopFrac = (stopThresholdPct / 100.0).clamp(0.0, 1.0);
    final bandPaint = Paint()
      ..color = bandColor.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      innerRect,
      _startAngle + (_sweepTotal * startFrac),
      _sweepTotal * (stopFrac - startFrac).clamp(0.02, 1.0),
      false,
      bandPaint,
    );

    if (!hasData) return;

    final progressFrac = (percentage / 100.0).clamp(0.0, 1.0);
    final progressSweep = _sweepTotal * progressFrac;

    if (progressSweep > 0.01) {
      final glowPaint = Paint()
        ..color = accentColor.withValues(alpha: 0.26)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 18
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
      canvas.drawArc(rect, _startAngle, progressSweep, false, glowPaint);

      final arcPaint = Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 13
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(rect, _startAngle, progressSweep, false, arcPaint);

      final tipAngle = _startAngle + progressSweep;
      final tipOffset = Offset(
        center.dx + radius * math.cos(tipAngle),
        center.dy + radius * math.sin(tipAngle),
      );
      canvas.drawCircle(tipOffset, 4.5, Paint()..color = tipDotColor);
    }

    _drawTick(canvas, center, radius, startFrac, amberColor);
    _drawTick(canvas, center, radius, stopFrac, bandColor);
  }

  void _drawTick(
    Canvas canvas,
    Offset center,
    double radius,
    double fraction,
    Color color,
  ) {
    final angle = _startAngle + (_sweepTotal * fraction);
    final p1 = Offset(
      center.dx + (radius - 9) * math.cos(angle),
      center.dy + (radius - 9) * math.sin(angle),
    );
    final p2 = Offset(
      center.dx + (radius + 8) * math.cos(angle),
      center.dy + (radius + 8) * math.sin(angle),
    );
    canvas.drawLine(
      p1,
      p2,
      Paint()
        ..color = color.withValues(alpha: 0.85)
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _RadialMoisturePainter oldDelegate) {
    return oldDelegate.percentage != percentage ||
        oldDelegate.accentColor != accentColor ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.bandColor != bandColor ||
        oldDelegate.tipDotColor != tipDotColor ||
        oldDelegate.startThresholdPct != startThresholdPct ||
        oldDelegate.stopThresholdPct != stopThresholdPct ||
        oldDelegate.hasData != hasData;
  }
}
