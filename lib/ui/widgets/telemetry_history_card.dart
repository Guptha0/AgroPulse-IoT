import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../app/theme.dart';
import '../../core/models/weather_models.dart';
import '../../l10n/app_localizations.dart';
import '../../state/greenhouse_controller.dart';

/// Interactive 24-hour / 7-day telemetry sparkline card showing persisted
/// soil moisture % and tank level % trends offline or over Cloud MQTT.
class TelemetryHistoryCard extends StatefulWidget {
  const TelemetryHistoryCard({
    super.key,
    required this.controller,
  });

  final GreenhouseController controller;

  @override
  State<TelemetryHistoryCard> createState() => _TelemetryHistoryCardState();
}

class _TelemetryHistoryCardState extends State<TelemetryHistoryCard> {
  bool _showSevenDays = false;
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = AgroThemeTokens.of(context);
    final window = _showSevenDays
        ? const Duration(days: 7)
        : const Duration(hours: 24);
    var points = widget.controller.historyWithin(window);

    // Fallback to active session in-memory sparkline if disk history is empty yet
    if (points.isEmpty && widget.controller.soilHistory.isNotEmpty) {
      final soils = widget.controller.soilHistory;
      final tanks = widget.controller.tankHistory;
      final now = DateTime.now();
      points = [
        for (var i = 0; i < soils.length; i++)
          TelemetryHistoryPoint(
            timestamp: now.subtract(Duration(seconds: soils.length - i)),
            soilPct: soils[i],
            soilRaw: 500,
            tankRaw: i < tanks.length ? tanks[i] : 600,
            pump1On: false,
            pump2On: false,
          ),
      ];
    }

    final selectedPoint = (_selectedIndex != null &&
            _selectedIndex! >= 0 &&
            _selectedIndex! < points.length)
        ? points[_selectedIndex!]
        : (points.isNotEmpty ? points.last : null);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tokens.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tokens.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.show_chart_rounded,
                color: tokens.emerald,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.historyChartsTitle,
                  style: TextStyle(
                    color: tokens.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: tokens.surfaceRaised,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: tokens.border),
                ),
                child: Text(
                  l10n.historySamplesCount(points.length),
                  style: TextStyle(
                    color: tokens.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              ChoiceChip(
                key: const Key('history_24h_chip'),
                label: Text(l10n.historyWindow24h),
                selected: !_showSevenDays,
                onSelected: (_) => setState(() {
                  _showSevenDays = false;
                  _selectedIndex = null;
                }),
                showCheckmark: false,
                visualDensity: VisualDensity.compact,
                selectedColor: tokens.emerald.withValues(alpha: 0.2),
                backgroundColor: tokens.surfaceRaised,
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: !_showSevenDays
                      ? tokens.emerald
                      : tokens.textSecondary,
                ),
              ),
              ChoiceChip(
                key: const Key('history_7d_chip'),
                label: Text(l10n.historyWindow7d),
                selected: _showSevenDays,
                onSelected: (_) => setState(() {
                  _showSevenDays = true;
                  _selectedIndex = null;
                }),
                showCheckmark: false,
                visualDensity: VisualDensity.compact,
                selectedColor: tokens.emerald.withValues(alpha: 0.2),
                backgroundColor: tokens.surfaceRaised,
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: _showSevenDays
                      ? tokens.emerald
                      : tokens.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (points.isEmpty)
            Container(
              height: 110,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: tokens.surfaceRaised,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: tokens.border),
              ),
              child: Text(
                l10n.historyEmptyMsg,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: tokens.textSecondary,
                  fontSize: 13,
                  height: 1.35,
                ),
              ),
            )
          else ...[
            LayoutBuilder(
              builder: (context, constraints) {
                return GestureDetector(
                  onTapDown: (details) {
                    if (points.length <= 1) {
                      setState(() => _selectedIndex = 0);
                      return;
                    }
                    final frac =
                        (details.localPosition.dx / constraints.maxWidth)
                            .clamp(0.0, 1.0);
                    final idx = (frac * (points.length - 1)).round();
                    setState(() => _selectedIndex = idx);
                  },
                  child: Container(
                    height: 130,
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(8, 12, 8, 10),
                    decoration: BoxDecoration(
                      color: tokens.terminalBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: tokens.border),
                    ),
                    child: CustomPaint(
                      painter: _DualSparklinePainter(
                        points: points,
                        selectedIndex: _selectedIndex,
                        soilColor: tokens.emerald,
                        tankColor: tokens.waterBlue,
                        gridColor: tokens.border,
                        cursorColor: tokens.textMuted,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 14,
              runSpacing: 6,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _LegendDot(
                  color: tokens.emerald,
                  labelColor: tokens.textSecondary,
                  label:
                      '${l10n.historySoilSeries}: ${selectedPoint!.soilPct}%',
                ),
                _LegendDot(
                  color: tokens.waterBlue,
                  labelColor: tokens.textSecondary,
                  label:
                      '${l10n.historyTankSeries}: ${(selectedPoint.tankRaw * 100 / 1023).round()}%',
                ),
                Text(
                  DateFormat('MM/dd HH:mm').format(selectedPoint.timestamp),
                  style: TextStyle(
                    color: tokens.textMuted,
                    fontSize: 11,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({
    required this.color,
    required this.labelColor,
    required this.label,
  });

  final Color color;
  final Color labelColor;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: labelColor,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _DualSparklinePainter extends CustomPainter {
  const _DualSparklinePainter({
    required this.points,
    required this.selectedIndex,
    required this.soilColor,
    required this.tankColor,
    required this.gridColor,
    required this.cursorColor,
  });

  final List<TelemetryHistoryPoint> points;
  final int? selectedIndex;
  final Color soilColor;
  final Color tankColor;
  final Color gridColor;
  final Color cursorColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;

    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.45)
      ..strokeWidth = 1;
    for (final frac in [0.25, 0.5, 0.75]) {
      final y = size.height * frac;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final soilPath = Path();
    final tankPath = Path();
    final soilOffsets = <Offset>[];
    final tankOffsets = <Offset>[];

    final n = points.length;
    for (var i = 0; i < n; i++) {
      final x = n == 1 ? size.width / 2 : (i / (n - 1)) * size.width;
      final soilY = size.height - (points[i].soilPct.clamp(0, 100) / 100.0) * size.height;
      final tankPct = math.min(100.0, math.max(0.0, points[i].tankRaw * 100.0 / 1023.0));
      final tankY = size.height - (tankPct / 100.0) * size.height;

      soilOffsets.add(Offset(x, soilY));
      tankOffsets.add(Offset(x, tankY));

      if (i == 0) {
        soilPath.moveTo(x, soilY);
        tankPath.moveTo(x, tankY);
      } else {
        soilPath.lineTo(x, soilY);
        tankPath.lineTo(x, tankY);
      }
    }

    final tankPaint = Paint()
      ..color = tankColor.withValues(alpha: 0.85)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    final soilPaint = Paint()
      ..color = soilColor
      ..strokeWidth = 2.4
      ..style = PaintingStyle.stroke;

    canvas.drawPath(tankPath, tankPaint);
    canvas.drawPath(soilPath, soilPaint);

    if (n == 1) {
      canvas.drawCircle(
        soilOffsets.first,
        4.5,
        Paint()..color = soilColor,
      );
      canvas.drawCircle(
        tankOffsets.first,
        4.0,
        Paint()..color = tankColor,
      );
    }

    if (selectedIndex != null &&
        selectedIndex! >= 0 &&
        selectedIndex! < soilOffsets.length) {
      final sx = soilOffsets[selectedIndex!].dx;
      canvas.drawLine(
        Offset(sx, 0),
        Offset(sx, size.height),
        Paint()
          ..color = cursorColor.withValues(alpha: 0.6)
          ..strokeWidth = 1,
      );
      canvas.drawCircle(
        soilOffsets[selectedIndex!],
        4.5,
        Paint()..color = soilColor,
      );
      canvas.drawCircle(
        tankOffsets[selectedIndex!],
        4.0,
        Paint()..color = tankColor,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DualSparklinePainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.soilColor != soilColor ||
        oldDelegate.tankColor != tankColor ||
        oldDelegate.gridColor != gridColor;
  }
}
