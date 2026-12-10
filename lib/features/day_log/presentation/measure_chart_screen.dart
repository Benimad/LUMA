// Weight / basal temperature chart (DESIGN.md 25): the common "View chart" from
// the daily log, in Petaly's look. Last 90 days, period days as rose bands,
// a wine line with rose dots, and a short education note.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

enum Measure { weight, temperature }

typedef ChartPoint = ({DateTime day, double value});

/// Logged values of the last [days] days, oldest first, in the unit shown.
List<ChartPoint> measurePoints(
  AppState s,
  Measure m, {
  required DateTime today,
  int days = 90,
}) {
  final from = addDays(today, -(days - 1));
  final out = <ChartPoint>[];
  for (var i = 0; i < days; i++) {
    final d = addDays(from, i);
    final log = s.logFor(d);
    final metric = m == Measure.weight ? log?.weightKg : log?.temperatureC;
    if (metric == null) continue;
    final v = !s.imperialUnits
        ? metric
        : m == Measure.weight
        ? kgToLb(metric)
        : cToF(metric);
    out.add((day: d, value: v));
  }
  return out;
}

class MeasureChartScreen extends StatelessWidget {
  const MeasureChartScreen({
    super.key,
    required this.state,
    required this.measure,
  });

  final AppState state;
  final Measure measure;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final today = dateOnly(DateTime.now());
    final points = measurePoints(state, measure, today: today);
    final unit = measure == Measure.weight
        ? (state.imperialUnits ? l.logUnitLb : l.logUnitKg)
        : (state.imperialUnits ? '°F' : '°C');
    final fmt = NumberFormat(measure == Measure.weight ? '0.0' : '0.00');
    final from = addDays(today, -89);
    final engine = state.engine;
    final periodDays = [
      for (var i = 0; i < 90; i++)
        if (engine.typeOf(addDays(from, i)) == DayType.period) i,
    ];
    final title = measure == Measure.weight
        ? l.logCatWeight
        : l.logCatTemperature;
    return SettingsPage(
      title: title,
      subtitle: l.chartLast90,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
          decoration: lumaFrost(radius: 22),
          child: points.length < 2
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 36),
                  child: Text(
                    l.chartEmpty,
                    textAlign: TextAlign.center,
                    style: AppText.body.copyWith(color: settingsBodyColor),
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          fmt.format(points.last.value),
                          style: AppText.display.copyWith(
                            color: settingsTitleColor,
                            fontSize: 34,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          unit,
                          style: AppText.label.copyWith(
                            color: settingsBodyColor,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          DateFormat.MMMd().format(points.last.day),
                          style: AppText.caption.copyWith(
                            color: settingsBodyColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Semantics(
                      label:
                          '$title: ${fmt.format(points.map((p) => p.value).reduce(math.min))}'
                          ' – ${fmt.format(points.map((p) => p.value).reduce(math.max))} $unit',
                      child: ExcludeSemantics(
                        // Time runs left to right in every language.
                        child: Directionality(
                          textDirection: TextDirection.ltr,
                          child: SizedBox(
                            height: 200,
                            width: double.infinity,
                            child: CustomPaint(
                              painter: _ChartPainter(
                                points: points,
                                from: from,
                                days: 90,
                                periodOffsets: periodDays,
                                format: fmt,
                                dateFormat: DateFormat.MMMd(),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          width: 14,
                          height: 10,
                          decoration: BoxDecoration(
                            color: AppColors.blush.withValues(alpha: 0.55),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          l.chartPeriodBand,
                          style: AppText.caption.copyWith(
                            color: settingsBodyColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: lumaFrost(radius: 22),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const LumaEmoji('sparkles', size: 26),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  measure == Measure.weight
                      ? l.chartWeightNote
                      : l.chartTempNote,
                  style: AppText.body.copyWith(color: settingsTitleColor),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ChartPainter extends CustomPainter {
  _ChartPainter({
    required this.points,
    required this.from,
    required this.days,
    required this.periodOffsets,
    required this.format,
    required this.dateFormat,
  });

  final List<ChartPoint> points;
  final DateTime from;
  final int days;
  final List<int> periodOffsets;
  final NumberFormat format;
  final DateFormat dateFormat;

  static const _left = 44.0;
  static const _bottom = 22.0;

  TextPainter _text(String s) => TextPainter(
    text: TextSpan(
      text: s,
      style: AppText.caption.copyWith(color: settingsBodyColor, fontSize: 11),
    ),
    textDirection: TextDirection.ltr,
  )..layout();

  @override
  void paint(Canvas canvas, Size size) {
    final plot = Rect.fromLTRB(_left, 6, size.width, size.height - _bottom);
    final values = points.map((p) => p.value);
    var lo = values.reduce(math.min);
    var hi = values.reduce(math.max);
    final pad = math.max((hi - lo) * 0.2, 0.2);
    lo -= pad;
    hi += pad;
    double x(int offset) => plot.left + plot.width * offset / (days - 1);
    double y(double v) => plot.bottom - plot.height * (v - lo) / (hi - lo);

    // Period bands.
    final band = Paint()..color = AppColors.blush.withValues(alpha: 0.35);
    final w = plot.width / (days - 1);
    for (final o in periodOffsets) {
      canvas.drawRect(
        Rect.fromLTRB(x(o) - w / 2, plot.top, x(o) + w / 2, plot.bottom),
        band,
      );
    }

    // Grid: 3 lines with values.
    final grid = Paint()
      ..color = const Color(0x14000000)
      ..strokeWidth = 1;
    for (var k = 0; k < 3; k++) {
      final v = lo + (hi - lo) * (k + 0.5) / 3;
      final gy = y(v);
      canvas.drawLine(Offset(plot.left, gy), Offset(plot.right, gy), grid);
      final t = _text(format.format(v));
      t.paint(canvas, Offset(0, gy - t.height / 2));
    }

    // Dates: start, middle, today.
    for (final o in [0, days ~/ 2, days - 1]) {
      final t = _text(dateFormat.format(addDays(from, o)));
      final dx = (x(o) - t.width / 2).clamp(plot.left, size.width - t.width);
      t.paint(canvas, Offset(dx, plot.bottom + 6));
    }

    // Line and dots.
    final path = Path();
    for (var i = 0; i < points.length; i++) {
      final p = Offset(x(diffDays(points[i].day, from)), y(points[i].value));
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round,
    );
    final dot = Paint()..color = settingsRose;
    final ring = Paint()..color = Colors.white;
    for (final pt in points) {
      final c = Offset(x(diffDays(pt.day, from)), y(pt.value));
      canvas.drawCircle(c, 4.5, ring);
      canvas.drawCircle(c, 3, dot);
    }
  }

  @override
  bool shouldRepaint(_ChartPainter old) =>
      old.points != points || old.periodOffsets != periodOffsets;
}
