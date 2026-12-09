// Insights charts (DESIGN.md 46): cycle length bars, mood over time,
// when your feelings show up (Premium) and your symptoms cycle by cycle
// (Premium). Locked charts show the user's own chart blurred under a lock.

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:cycle_app/domain/services/chart_data.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/insights_stats.dart';
import 'package:cycle_app/domain/services/phase_feelings.dart';
import 'package:cycle_app/features/premium/presentation/premium_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

const _empty = Color(0xFFF3E9EE);

Color _typeColor(DayType t) => switch (t) {
  DayType.period => AppColors.phaseMenstruation,
  DayType.predictedPeriod => AppColors.phasePredicted,
  DayType.fertile => AppColors.phaseFertile,
  DayType.ovulation => AppColors.phaseOvulation,
  DayType.none => _empty,
};

Color _groupColor(PhaseGroup? g) => switch (g) {
  PhaseGroup.period => AppColors.phaseMenstruation,
  PhaseGroup.follicular => AppColors.phaseFollicular,
  PhaseGroup.ovulation => AppColors.phaseFertile,
  PhaseGroup.luteal => AppColors.phaseLuteal,
  null => _empty,
};

// ---------------------------------------------------------------------------
// Shared pieces
// ---------------------------------------------------------------------------

/// A chart card: title (+ Premium pill), one line under it, the chart.
class ChartCard extends StatelessWidget {
  const ChartCard({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.premium = false,
  });

  final String title;
  final String? subtitle;
  final bool premium;
  final Widget child;

  @override
  Widget build(BuildContext context) => LumaCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(title, style: AppText.titleSmall)),
            if (premium) const PremiumPill(),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            subtitle!,
            style: AppText.bodySmall.copyWith(color: settingsBodyColor),
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        child,
      ],
    ),
  );
}

class PremiumPill extends StatelessWidget {
  const PremiumPill({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [AppColors.primary, settingsRose]),
      borderRadius: AppRadii.pillBorder,
    ),
    child: Text(
      'Premium',
      style: AppText.labelSmall.copyWith(color: Colors.white),
    ),
  );
}

/// The user's own chart, blurred, under a lock and "See with Premium".
class PremiumLock extends StatelessWidget {
  const PremiumLock({
    super.key,
    required this.locked,
    required this.onUnlock,
    required this.child,
  });

  final bool locked;
  final VoidCallback onUnlock;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!locked) return child;
    return Stack(
      alignment: Alignment.center,
      children: [
        ExcludeSemantics(
          child: IgnorePointer(
            child: ImageFiltered(
              imageFilter: ui.ImageFilter.blur(
                sigmaX: 6,
                sigmaY: 6,
                tileMode: TileMode.decal,
              ),
              child: child,
            ),
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LumaButton(
              label: context.l10n.iv4Unlock,
              icon: Ix.unlock,
              arrow: false,
              expand: false,
              onPressed: onUnlock,
            ),
          ],
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot(this.color, this.label);

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      ),
      const SizedBox(width: 5),
      Text(label, style: AppText.caption.copyWith(color: settingsBodyColor)),
    ],
  );
}

TextPainter _text(String s, TextStyle style) => TextPainter(
  text: TextSpan(text: s, style: style),
  textDirection: TextDirection.ltr,
)..layout();

// ---------------------------------------------------------------------------
// Cycle length bars (free)
// ---------------------------------------------------------------------------

/// One bar per complete cycle (oldest first), the usual range as a band,
/// the length on top and the start date under each bar.
class CycleBarsPainter extends CustomPainter {
  CycleBarsPainter({required this.cycles, required this.dateFormat});

  final List<({DateTime start, int days})> cycles;
  final DateFormat dateFormat;

  @override
  void paint(Canvas canvas, Size size) {
    if (cycles.isEmpty) return;
    const gutter = 24.0;
    const top = 18.0;
    final bottom = size.height - 20;
    final maxDays = cycles.map((c) => c.days).reduce(math.max);
    final minDays = cycles.map((c) => c.days).reduce(math.min);
    final yMin = math.min(15, minDays - 3).toDouble();
    final yMax = math.max(40, maxDays + 3).toDouble();
    double y(num v) => bottom - (v - yMin) / (yMax - yMin) * (bottom - top);
    final axis = AppText.caption.copyWith(
      fontSize: 10,
      color: AppColors.plumSoft,
    );

    // Usual range band, with its two limits on the start side.
    final band = Rect.fromLTRB(
      gutter,
      y(usualCycle.max),
      size.width,
      y(usualCycle.min),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(band, const Radius.circular(10)),
      Paint()..color = settingsRoseSoft.withValues(alpha: 0.6),
    );
    for (final v in [usualCycle.min, usualCycle.max]) {
      final t = _text('$v', axis);
      t.paint(canvas, Offset(0, y(v) - t.height / 2));
    }

    final n = cycles.length;
    final slot = (size.width - gutter) / n;
    final barW = math.min(26.0, slot * 0.5);
    for (var i = 0; i < n; i++) {
      final c = cycles[i];
      final cx = gutter + slot * (i + 0.5);
      final inRange = inUsualCycle(c.days);
      final latest = i == n - 1;
      final rect = Rect.fromLTRB(
        cx - barW / 2,
        y(c.days),
        cx + barW / 2,
        bottom,
      );
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          rect,
          topLeft: Radius.circular(barW / 2),
          topRight: Radius.circular(barW / 2),
          bottomLeft: const Radius.circular(4),
          bottomRight: const Radius.circular(4),
        ),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: inRange
                ? (latest
                      ? [AppColors.primary, settingsRose]
                      : [settingsRose, settingsRose.withValues(alpha: 0.55)])
                : [AppColors.phaseOvulation, AppColors.phaseFertile],
          ).createShader(rect),
      );
      final value = _text(
        '${c.days}',
        AppText.labelSmall.copyWith(
          color: latest ? AppColors.primary : settingsTitleColor,
        ),
      );
      value.paint(
        canvas,
        Offset(cx - value.width / 2, rect.top - value.height - 2),
      );
      final date = _text(dateFormat.format(c.start), axis);
      date.paint(canvas, Offset(cx - date.width / 2, bottom + 5));
    }
  }

  @override
  bool shouldRepaint(CycleBarsPainter old) => old.cycles != cycles;
}

// ---------------------------------------------------------------------------
// Mood over time (free)
// ---------------------------------------------------------------------------

class MoodCurveCard extends StatelessWidget {
  const MoodCurveCard({super.key, required this.state, required this.today});

  final AppState state;
  final DateTime today;

  static const days = 30;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final values = moodSeries(state.logs, today, days: days);
    final logged = values.whereType<double>().length;
    final first = addDays(today, -(days - 1));
    final f = DateFormat.MMMd(Localizations.localeOf(context).toString());
    return ChartCard(
      title: l.iv4MoodTitle,
      subtitle: logged < 3 ? l.iv4MoodEmpty : l.iv4Last30,
      child: logged < 3
          ? const SizedBox.shrink()
          : Semantics(
              label: '${l.iv4MoodTitle}, ${l.iv4Last30}',
              child: ExcludeSemantics(
                child: Directionality(
                  // Time runs left to right in every language.
                  textDirection: TextDirection.ltr,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 130,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(
                              width: 24,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  LumaIcon(
                                    Ix.emojiHappy,
                                    size: 16,
                                    color: AppColors.plumSoft,
                                  ),
                                  LumaIcon(
                                    Ix.emojiCalm,
                                    size: 16,
                                    color: AppColors.plumSoft,
                                  ),
                                  LumaIcon(
                                    Ix.emojiSad,
                                    size: 16,
                                    color: AppColors.plumSoft,
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: CustomPaint(
                                painter: MoodCurvePainter(values: values),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      // The phase of each day under the curve.
                      Padding(
                        padding: const EdgeInsets.only(left: 24),
                        child: Row(
                          children: [
                            for (var i = 0; i < days; i++)
                              Expanded(
                                child: Container(
                                  height: 6,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 0.5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _typeColor(
                                      state.engine.typeOf(addDays(first, i)),
                                    ),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Padding(
                        padding: const EdgeInsets.only(left: 24),
                        child: Row(
                          children: [
                            Text(
                              f.format(first),
                              style: AppText.caption.copyWith(fontSize: 11),
                            ),
                            const Spacer(),
                            Text(
                              l.commonToday,
                              style: AppText.caption.copyWith(fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}

/// A smooth wine line through the logged days, soft fill under it, faint
/// guide lines at bright / calm / low.
class MoodCurvePainter extends CustomPainter {
  MoodCurvePainter({required this.values});

  final List<double?> values;

  @override
  void paint(Canvas canvas, Size size) {
    const pad = 8.0;
    double y(double v) => pad + (5 - v) / 4 * (size.height - 2 * pad);
    final n = values.length;
    double x(int i) =>
        n == 1 ? size.width / 2 : 6 + i / (n - 1) * (size.width - 12);

    final guide = Paint()
      ..color = const Color(0x1F7A2E52)
      ..strokeWidth = 1;
    for (final v in [5.0, 3.0, 1.0]) {
      for (var dx = 0.0; dx < size.width; dx += 6) {
        canvas.drawLine(Offset(dx, y(v)), Offset(dx + 3, y(v)), guide);
      }
    }

    // Each logged day sits at the average of the days around it (±2), so
    // the line shows the trend instead of jumping day to day.
    final pts = <Offset>[];
    for (var i = 0; i < n; i++) {
      if (values[i] == null) continue;
      final near = [
        for (var j = math.max(0, i - 2); j <= math.min(n - 1, i + 2); j++)
          ?values[j],
      ];
      pts.add(Offset(x(i), y(near.reduce((a, b) => a + b) / near.length)));
    }
    if (pts.isEmpty) return;
    final line = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i < pts.length; i++) {
      final a = pts[i - 1];
      final b = pts[i];
      final mx = (a.dx + b.dx) / 2;
      line.cubicTo(mx, a.dy, mx, b.dy, b.dx, b.dy);
    }
    final fill = Path.from(line)
      ..lineTo(pts.last.dx, size.height)
      ..lineTo(pts.first.dx, size.height)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            settingsRose.withValues(alpha: 0.35),
            settingsRose.withValues(alpha: 0),
          ],
        ).createShader(Offset.zero & size),
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );
    final last = pts.last;
    canvas.drawCircle(last, 6, Paint()..color = Colors.white);
    canvas.drawCircle(last, 4, Paint()..color = AppColors.primary);
  }

  @override
  bool shouldRepaint(MoodCurvePainter old) => old.values != values;
}

// ---------------------------------------------------------------------------
// When your feelings show up (Premium)
// ---------------------------------------------------------------------------

class FeelingStripsCard extends StatelessWidget {
  const FeelingStripsCard({
    super.key,
    required this.state,
    required this.length,
    required this.period,
  });

  final AppState state;

  /// Average cycle length and period length: the shared day axis.
  final int length;
  final int period;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final strips = feelingStrips(
      state.logs,
      state.periodStarts,
      length: length,
    );
    final peak = strips.isEmpty
        ? 1
        : strips.expand((s) => s.counts).reduce(math.max).clamp(1, 1 << 20);
    final base = DateTime(2000);
    final small = AppText.caption.copyWith(fontSize: 11);
    final chart = Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The average cycle by phase, as the axis.
          Row(
            children: [
              for (var d = 0; d < length; d++)
                Expanded(
                  child: Container(
                    height: 6,
                    margin: const EdgeInsets.symmetric(horizontal: 0.5),
                    decoration: BoxDecoration(
                      color: _groupColor(
                        phaseGroupOn(
                          addDays(base, d),
                          [base],
                          avgCycle: length,
                          periodLength: period,
                        ),
                      ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 3),
          Row(
            children: [
              Text('1', style: small),
              const Spacer(),
              Text(l.iv4CycleDay, style: small),
              const Spacer(),
              Text('$length', style: small),
            ],
          ),
          for (final s in strips) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                LumaIcon(
                  s.mood
                      ? (moodIcons[s.value] ?? Ix.emojiHappy)
                      : Ix.bulk('pulse'),
                  size: 16,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    s.mood ? moodLabel(l, s.value) : symptomLabel(l, s.value),
                    style: AppText.labelSmall.copyWith(
                      color: settingsTitleColor,
                    ),
                  ),
                ),
                Text(l.iv4Logs(s.total), style: small),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                for (final c in s.counts)
                  Expanded(
                    child: Container(
                      height: 12,
                      margin: const EdgeInsets.symmetric(horizontal: 0.5),
                      decoration: BoxDecoration(
                        color: c == 0
                            ? _empty
                            : Color.lerp(
                                const Color(0xFFF3C6D4),
                                AppColors.primary,
                                c / peak,
                              ),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Text(l.iv4Rarely, style: small),
              const SizedBox(width: 6),
              Container(
                width: 60,
                height: 8,
                decoration: BoxDecoration(
                  borderRadius: AppRadii.pillBorder,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF3C6D4), AppColors.primary],
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(l.iv4Often, style: small),
            ],
          ),
        ],
      ),
    );
    return ChartCard(
      title: l.iv4FeelTitle,
      subtitle: strips.isEmpty ? l.iv4FeelEmpty : l.iv4FeelSub,
      premium: true,
      child: strips.isEmpty
          ? const SizedBox.shrink()
          : PremiumLock(
              locked: !state.isPremium,
              onUnlock: () => openPremium(context, state),
              child: Semantics(
                label: [
                  for (final s in strips)
                    '${s.mood ? moodLabel(l, s.value) : symptomLabel(l, s.value)}: ${l.iv4Logs(s.total)}',
                ].join(', '),
                child: ExcludeSemantics(child: chart),
              ),
            ),
    );
  }
}

// ---------------------------------------------------------------------------
// Your symptoms, cycle by cycle (Premium)
// ---------------------------------------------------------------------------

class SymptomTimelineCard extends StatelessWidget {
  const SymptomTimelineCard({
    super.key,
    required this.state,
    required this.history,
  });

  final AppState state;

  /// Newest first, as [cycleHistory] gives it.
  final List<CycleSpan> history;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = symptomTimeline(state.logs, history);
    final f = DateFormat.MMMd(Localizations.localeOf(context).toString());
    final small = AppText.caption.copyWith(fontSize: 11);
    final bounds = <int>[];
    var acc = 0;
    for (final c in t.cycles) {
      bounds.add(acc);
      acc += c.length;
    }
    final chart = Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              for (final c in t.cycles)
                Expanded(
                  flex: c.length,
                  child: Text(
                    c.current ? l.iv4Now : f.format(c.start),
                    maxLines: 1,
                    overflow: TextOverflow.clip,
                    style: small,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 3),
          Row(
            children: [
              for (final c in t.cycles)
                for (final type in c.types)
                  Expanded(
                    child: Container(
                      height: 6,
                      margin: const EdgeInsets.symmetric(horizontal: 0.4),
                      decoration: BoxDecoration(
                        color: _typeColor(type),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
            ],
          ),
          for (final r in t.rows) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    symptomLabel(l, r.value),
                    style: AppText.labelSmall.copyWith(
                      color: settingsTitleColor,
                    ),
                  ),
                ),
                Text(l.iv4Logs(r.days.length), style: small),
              ],
            ),
            const SizedBox(height: 4),
            SizedBox(
              height: 18,
              child: CustomPaint(
                painter: _TicksPainter(
                  length: t.length,
                  days: r.days,
                  bounds: bounds,
                ),
              ),
            ),
          ],
          const SizedBox(height: 10),
          Wrap(
            spacing: 12,
            runSpacing: 4,
            children: [
              _Dot(AppColors.phaseMenstruation, l.tdPhPeriod),
              _Dot(AppColors.phaseFertile, l.cvFertile),
              _Dot(AppColors.phaseOvulation, l.tdPhOvulation),
            ],
          ),
        ],
      ),
    );
    return ChartCard(
      title: l.iv4TimeTitle,
      subtitle: t.rows.isEmpty ? l.iv4TimeEmpty : l.iv4TimeSub,
      premium: true,
      child: t.rows.isEmpty
          ? const SizedBox.shrink()
          : PremiumLock(
              locked: !state.isPremium,
              onUnlock: () => openPremium(context, state),
              child: Semantics(
                label: [
                  for (final r in t.rows)
                    '${symptomLabel(l, r.value)}: ${l.iv4Logs(r.days.length)}',
                ].join(', '),
                child: ExcludeSemantics(child: chart),
              ),
            ),
    );
  }
}

/// A faint dotted baseline, a line at each cycle start and a wine tick on
/// each logged day.
class _TicksPainter extends CustomPainter {
  _TicksPainter({
    required this.length,
    required this.days,
    required this.bounds,
  });

  final int length;
  final List<int> days;
  final List<int> bounds;

  @override
  void paint(Canvas canvas, Size size) {
    if (length == 0) return;
    final step = size.width / length;
    final mid = size.height / 2;
    final faint = Paint()..color = const Color(0x267A2E52);
    for (var i = 0; i < length; i++) {
      canvas.drawCircle(Offset(step * (i + 0.5), mid), 1, faint);
    }
    final sep = Paint()
      ..color = const Color(0x337A2E52)
      ..strokeWidth = 1;
    for (final b in bounds.skip(1)) {
      canvas.drawLine(Offset(step * b, 0), Offset(step * b, size.height), sep);
    }
    final tick = Paint()
      ..color = AppColors.primary
      ..strokeWidth = math.max(2, math.min(3, step * 0.6))
      ..strokeCap = StrokeCap.round;
    for (final d in days) {
      final x = step * (d + 0.5);
      canvas.drawLine(Offset(x, 2), Offset(x, size.height - 2), tick);
    }
  }

  @override
  bool shouldRepaint(_TicksPainter old) =>
      old.days != days || old.length != length;
}
