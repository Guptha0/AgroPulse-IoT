import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/models/telemetry_snapshot.dart';
import '../../core/models/threshold_config.dart';
import '../../l10n/app_localizations.dart';

/// Animated vertical water-tank fill card with localized level state.
class WaterTankLevelCard extends StatefulWidget {
  const WaterTankLevelCard({
    super.key,
    required this.telemetry,
    required this.config,
  });

  final TelemetrySnapshot? telemetry;
  final ThresholdConfig config;

  @override
  State<WaterTankLevelCard> createState() => _WaterTankLevelCardState();
}

class _WaterTankLevelCardState extends State<WaterTankLevelCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );
    if (widget.telemetry != null) {
      _waveController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant WaterTankLevelCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    final hasData = widget.telemetry != null;
    if (hasData && !_waveController.isAnimating) {
      _waveController.repeat();
    } else if (!hasData && _waveController.isAnimating) {
      _waveController.stop();
    }
  }

  @override
  void dispose() {
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final snapshot = widget.telemetry;
    final tankStatus = snapshot?.tankStatusOrNull;
    final targetRatio = snapshot?.tankFillRatio ?? 0.0;
    final isRefilling = snapshot?.pump2On ?? false;

    final statusColor = switch (tankStatus) {
      TankLevelStatus.empty => tokens.danger,
      TankLevelStatus.low => tokens.amber,
      TankLevelStatus.medium => tokens.waterBlue,
      TankLevelStatus.full => tokens.emerald,
      null => tokens.textMuted,
    };

    final badgeLabel = switch (tankStatus) {
      TankLevelStatus.empty => l10n.tankBadgeEmpty,
      TankLevelStatus.low => l10n.tankBadgeLow,
      TankLevelStatus.medium => l10n.tankBadgeMedium,
      TankLevelStatus.full => l10n.tankBadgeFull,
      null => snapshot == null ? l10n.badgeOffline : '--',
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
                  Icons.water_drop_rounded,
                  size: 20,
                  color: tokens.waterBlue,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.tankLevelTitle,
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
                tween: Tween<double>(begin: 0, end: targetRatio),
                duration: const Duration(milliseconds: 580),
                curve: Curves.easeOutCubic,
                builder: (context, animatedFill, _) {
                  return AnimatedBuilder(
                    animation: _waveController,
                    builder: (context, _) {
                      return SizedBox(
                        width: 132,
                        height: 158,
                        child: CustomPaint(
                          painter: _WaterTankPainter(
                            fillRatio: animatedFill,
                            wavePhase: _waveController.value * 2 * math.pi,
                            waterColor: statusColor,
                            tankBgColor: tokens.terminalBg,
                            borderColor: tokens.border,
                            dangerColor: tokens.danger,
                            amberColor: tokens.amber,
                            emeraldColor: tokens.emerald,
                            isRefilling: isRefilling,
                            hasData: snapshot?.hasTank ?? false,
                            lowLimitRatio:
                                (widget.config.tankLowRaw / 750.0).clamp(0.05, 0.9),
                            fullLimitRatio: (widget.config.tankFullRaw / 750.0)
                                .clamp(0.2, 0.95),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: tokens.surface.withValues(alpha: 0.72),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    snapshot == null
                                        ? '--%'
                                        : (snapshot.tankPct == null
                                            ? '--'
                                            : '${(animatedFill * 100).round()}%'),
                                    style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.w800,
                                      color: snapshot?.tankPct == null
                                          ? tokens.textMuted
                                          : tokens.textPrimary,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                                  ),
                                ),
                                if (isRefilling)
                                  Container(
                                    margin: const EdgeInsets.only(top: 4),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: tokens.surface.withValues(alpha: 0.85),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      l10n.refillingBadge,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                        color: tokens.waterBlue,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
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
                    Icons.waves_rounded,
                    size: 15,
                    color: tokens.waterBlue,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      l10n.refillTriggerLabel(widget.config.tankLowRaw),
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

class _WaterTankPainter extends CustomPainter {
  _WaterTankPainter({
    required this.fillRatio,
    required this.wavePhase,
    required this.waterColor,
    required this.tankBgColor,
    required this.borderColor,
    required this.dangerColor,
    required this.amberColor,
    required this.emeraldColor,
    required this.isRefilling,
    required this.hasData,
    required this.lowLimitRatio,
    required this.fullLimitRatio,
  });

  final double fillRatio;
  final double wavePhase;
  final Color waterColor;
  final Color tankBgColor;
  final Color borderColor;
  final Color dangerColor;
  final Color amberColor;
  final Color emeraldColor;
  final bool isRefilling;
  final bool hasData;
  final double lowLimitRatio;
  final double fullLimitRatio;

  @override
  void paint(Canvas canvas, Size size) {
    final tankRect = Rect.fromLTWH(8, 6, size.width - 16, size.height - 12);
    final tankRRect =
        RRect.fromRectAndRadius(tankRect, const Radius.circular(18));

    canvas.drawRRect(
      tankRRect,
      Paint()..color = tankBgColor,
    );

    canvas.save();
    canvas.clipRRect(tankRRect);

    if (hasData && fillRatio > 0.01) {
      final waterTop =
          tankRect.bottom - (tankRect.height * fillRatio.clamp(0.0, 1.0));
      final amplitude = fillRatio > 0.96 ? 1.5 : 4.2;

      final backPath = Path()..moveTo(tankRect.left, tankRect.bottom);
      for (double x = tankRect.left; x <= tankRect.right; x += 2) {
        final norm = (x - tankRect.left) / tankRect.width;
        final y = waterTop +
            math.sin((norm * 2 * math.pi) + wavePhase + 1.2) * amplitude;
        backPath.lineTo(x, y);
      }
      backPath
        ..lineTo(tankRect.right, tankRect.bottom)
        ..close();

      canvas.drawPath(
        backPath,
        Paint()..color = waterColor.withValues(alpha: 0.35),
      );

      final frontPath = Path()..moveTo(tankRect.left, tankRect.bottom);
      for (double x = tankRect.left; x <= tankRect.right; x += 2) {
        final norm = (x - tankRect.left) / tankRect.width;
        final y =
            waterTop + math.sin((norm * 2 * math.pi) - wavePhase) * amplitude;
        frontPath.lineTo(x, y);
      }
      frontPath
        ..lineTo(tankRect.right, tankRect.bottom)
        ..close();

      final liquidPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            waterColor.withValues(alpha: 0.78),
            waterColor.withValues(alpha: 0.32),
          ],
        ).createShader(tankRect);

      canvas.drawPath(frontPath, liquidPaint);

      if (isRefilling) {
        final bubblePaint = Paint()..color = Colors.white.withValues(alpha: 0.55);
        for (var i = 0; i < 5; i++) {
          final cycle = ((wavePhase / (2 * math.pi)) + (i * 0.21)) % 1.0;
          final bx = tankRect.left + 16 + (i * 21.0);
          final by =
              tankRect.bottom - (cycle * (tankRect.bottom - waterTop - 6));
          if (by > waterTop + 4) {
            canvas.drawCircle(Offset(bx, by), 2.3 + (i % 2), bubblePaint);
          }
        }
      }
    }

    _drawLevelMarker(
      canvas,
      tankRect,
      100 / 750.0,
      dangerColor.withValues(alpha: 0.7),
    );
    _drawLevelMarker(
      canvas,
      tankRect,
      lowLimitRatio,
      amberColor.withValues(alpha: 0.6),
    );
    _drawLevelMarker(
      canvas,
      tankRect,
      fullLimitRatio,
      emeraldColor.withValues(alpha: 0.55),
    );

    canvas.restore();

    canvas.drawRRect(
      tankRRect,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );
  }

  void _drawLevelMarker(
    Canvas canvas,
    Rect tankRect,
    double ratio,
    Color color,
  ) {
    final y = tankRect.bottom - (tankRect.height * ratio.clamp(0.03, 0.97));
    canvas.drawLine(
      Offset(tankRect.left + 4, y),
      Offset(tankRect.left + 18, y),
      Paint()
        ..color = color
        ..strokeWidth = 1.6,
    );
  }

  @override
  bool shouldRepaint(covariant _WaterTankPainter oldDelegate) {
    return oldDelegate.fillRatio != fillRatio ||
        oldDelegate.wavePhase != wavePhase ||
        oldDelegate.waterColor != waterColor ||
        oldDelegate.tankBgColor != tankBgColor ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.isRefilling != isRefilling ||
        oldDelegate.hasData != hasData;
  }
}
