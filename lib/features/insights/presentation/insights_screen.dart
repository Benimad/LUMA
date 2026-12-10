// Insights v3 (DESIGN.md 45): your typical cycle with a phase ribbon, cycle
// trends and history, how you feel in each phase, period length, body
// patterns, most logged, weekly report, then the doctor report and Ask
// Petaly as compact rows. Plain-word explanations (ⓘ) everywhere.

import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:intl/intl.dart' show DateFormat;

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:cycle_app/domain/entities/day_log.dart' hide moodLabel;
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/insights_stats.dart';
import 'package:cycle_app/domain/services/phase_feelings.dart';
import 'package:cycle_app/features/insights/presentation/report_screen.dart';
import 'package:cycle_app/features/insights/presentation/weekly_report_card.dart';
import 'package:cycle_app/features/insights/presentation/widgets/insight_charts.dart';
import 'package:cycle_app/features/insights/presentation/widgets/range_mark.dart';
import 'package:cycle_app/features/premium/presentation/premium_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/features/today/presentation/widgets/ask_bubble.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// Logged period length (consecutive flow days from the start) for every
/// start that has flow logged on its first day, oldest first.
List<({DateTime start, int days})> measuredPeriods(AppState state) {
  final out = <({DateTime start, int days})>[];
  for (final s in state.periodStarts) {
    var n = 0;
    while (n < 15 && (state.logFor(addDays(s, n))?.flow ?? 0) > 0) {
      n++;
    }
    if (n > 0) out.add((start: s, days: n));
  }
  return out;
}

/// Average logged period length, or null when no flow has been logged on any
/// start day.
int? measuredPeriodLength(AppState state) {
  final lengths = measuredPeriods(state).map((p) => p.days).toList();
  if (lengths.isEmpty) return null;
  return (lengths.reduce((a, b) => a + b) / lengths.length).round();
}

List<MapEntry<String, int>> _ranked(Iterable<String> items) {
  final counts = <String, int>{};
  for (final i in items) {
    counts[i] = (counts[i] ?? 0) + 1;
  }
  return counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
}

Color dayTypeColor(DayType t) => switch (t) {
  DayType.period => AppColors.phaseMenstruation,
  DayType.predictedPeriod => AppColors.blush,
  DayType.fertile => AppColors.phaseFertile,
  DayType.ovulation => AppColors.phaseOvulation,
  DayType.none => const Color(0xFFEDE4E8),
};

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({
    super.key,
    required this.state,
    required this.onOpenCalendar,
  });

  final AppState state;

  /// Switches the Shell to the Calendar tab (empty-state button).
  final VoidCallback onOpenCalendar;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final today = dateOnly(DateTime.now());
    final e = state.engine;
    final lengths = e.cycleLengths;
    final periods = measuredPeriods(state);
    final measuredPeriod = measuredPeriodLength(state);
    final history = cycleHistory(e, today);
    final topSymptoms = _ranked(
      state.logs.values.expand((l) => l.symptoms).where((s) => s != noSymptoms),
    );
    final topMoods = _ranked(state.logs.values.expand((l) => l.moods));

    final cycleMode = !state.energyMode && state.goal != 'Follow my pregnancy';
    final ribbon = cycleMode && e.estimatesEnabled;
    final feelings = phaseFeelings(state.logs, e);

    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screen,
        AppSpacing.lg,
        AppSpacing.screen,
        AppDims.bottomReserve(context),
      ),
      children: [
        // Editorial header, like Calendar v3.
        Text(
          l.ins2Based(e.starts.length).toUpperCase(),
          style: AppText.overline,
        ),
        const SizedBox(height: 2),
        Text(l.shellInsights, style: AppText.editorial),
        const SizedBox(height: AppSpacing.lg),
        _TypicalCycleCard(
          avgCycle: lengths.isEmpty ? null : e.avgCycle,
          cycleSetting: e.avgCycle,
          avgPeriod: measuredPeriod,
          periodSetting: e.periodLength,
          variation: cycleVariation(e),
          ribbon: ribbon,
          cycleDay: ribbon ? e.cycleDay(today) : null,
        ),
        const SizedBox(height: AppSpacing.lg),
        if (lengths.isEmpty)
          LumaCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: LumaScene('insights', height: 150)),
                const SizedBox(height: AppSpacing.sm),
                Text(l.insLog2, style: AppText.body),
                const SizedBox(height: AppSpacing.xs),
                Text(l.insUntilThen, style: AppText.bodySmall),
                const SizedBox(height: AppSpacing.md),
                LumaButton(
                  label: l.todayOpenCalendar,
                  icon: Ix.calendar,
                  onPressed: onOpenCalendar,
                ),
              ],
            ),
          )
        else ...[
          _TrendCard(cycles: completedCycles(e)),
          const SizedBox(height: AppSpacing.lg),
          _HistoryCard(
            cycles: history,
            premium: state.isPremium,
            onLocked: () => openPremium(context, state),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        MoodCurveCard(state: state, today: today),
        if (cycleMode) ...[
          const SizedBox(height: AppSpacing.lg),
          _ByPhaseCard(
            feelings: feelings,
            onAsk: () => openAsk(context, state, l.iv3AskPatternQ),
          ),
          const SizedBox(height: AppSpacing.lg),
          FeelingStripsCard(
            state: state,
            length: e.avgCycle,
            period: measuredPeriod ?? e.periodLength,
          ),
          const SizedBox(height: AppSpacing.lg),
          SymptomTimelineCard(state: state, history: history),
        ],
        if (periods.length >= 2 && measuredPeriod != null) ...[
          const SizedBox(height: AppSpacing.lg),
          _PeriodLengthCard(average: measuredPeriod, periods: periods),
        ],
        const SizedBox(height: AppSpacing.lg),
        _MostLoggedCard(symptoms: topSymptoms, moods: topMoods),
        const SizedBox(height: AppSpacing.lg),
        WeeklyReportCard(state: state),
        const SizedBox(height: AppSpacing.lg),
        LumaCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.iv3More, style: AppText.titleSmall),
              const SizedBox(height: AppSpacing.xs),
              _MoreRow(
                icon: Ix.documentPlain,
                tint: AppColors.peach,
                title: l.ins2Report,
                body: l.ins2ReportBody,
                premium: !state.isPremium,
                onTap: state.isPremium
                    ? () => Navigator.of(context).push(
                        CupertinoPageRoute<void>(
                          builder: (_) => ReportScreen(state: state),
                        ),
                      )
                    : () => openPremium(context, state),
              ),
              const Divider(height: 1),
              _MoreRow(
                icon: Ix.sparkle,
                tint: AppColors.phaseFertile,
                title: l.ins2AskTitle,
                body: l.ins2AskBody,
                onTap: () => openAsk(context, state, l.askSuggestNormal),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        const FlowerDivider(),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// My cycles: averages + variation, each with an ⓘ explanation
// ---------------------------------------------------------------------------

Future<void> showInsightInfo(BuildContext context, String title, String body) =>
    g.showGlassSheet<void>(
      context: context,
      builder: (c) => Material(
        type: MaterialType.transparency,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 6, 22, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const LumaEmoji('book', size: 48),
                const SizedBox(height: 10),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppText.hero.copyWith(fontSize: 22),
                ),
                const SizedBox(height: 8),
                Text(
                  body,
                  textAlign: TextAlign.center,
                  style: AppText.body.copyWith(color: settingsBodyColor),
                ),
                const SizedBox(height: 18),
                LumaButton(
                  label: c.l10n.ins2GotIt,
                  onPressed: () => Navigator.of(c).pop(),
                ),
              ],
            ),
          ),
        ),
      ),
    );

class _TypicalCycleCard extends StatelessWidget {
  const _TypicalCycleCard({
    required this.avgCycle,
    required this.cycleSetting,
    required this.avgPeriod,
    required this.periodSetting,
    required this.variation,
    required this.ribbon,
    this.cycleDay,
  });

  /// null until 2 periods: the setting is shown instead.
  final int? avgCycle;
  final int cycleSetting;
  final int? avgPeriod;
  final int periodSetting;
  final int? variation;

  /// Shows "Your cycle at a glance" (off in energy mode and pregnancy).
  final bool ribbon;
  final int? cycleDay;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cycle = avgCycle ?? cycleSetting;
    final period = avgPeriod ?? periodSetting;
    final periodOk = period >= usualPeriod.min && period <= usualPeriod.max;
    final v = variation;
    return LumaCard(
      sprig: 'card_sprig',
      sprigWidth: 130,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.iv3Typical, style: AppText.titleSmall),
          const SizedBox(height: AppSpacing.md),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _StatTile(
                    label: l.iv3Cycle,
                    number: '$cycle',
                    unit: l.iv3DaysUnit(cycle),
                    infoTitle: avgCycle == null
                        ? l.insCycleSetting
                        : l.ins2AvgCycle,
                    info: l.ins2InfoCycle,
                    mark: avgCycle == null
                        ? null
                        : RangeMark(
                            compact: true,
                            label: inUsualCycle(cycle)
                                ? l.tdNormal
                                : l.tdOutside,
                            ok: inUsualCycle(cycle),
                          ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _StatTile(
                    label: l.iv3Period,
                    number: '$period',
                    unit: l.iv3DaysUnit(period),
                    infoTitle: avgPeriod == null
                        ? l.insPeriodSetting
                        : l.ins2AvgPeriod,
                    info: l.ins2InfoPeriod,
                    mark: avgPeriod == null
                        ? null
                        : RangeMark(
                            compact: true,
                            label: periodOk ? l.tdNormal : l.tdOutside,
                            ok: periodOk,
                          ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _StatTile(
                    label: l.iv3Variation,
                    number: v == null ? '–' : (v == 0 ? '0' : '±$v'),
                    unit: v == null ? l.ins2NeedMore : l.iv3DaysUnit(v),
                    infoTitle: l.ins2Variation,
                    info: l.ins2InfoVariation,
                    mark: v == null
                        ? null
                        : RangeMark(
                            compact: true,
                            label: v <= regularVariation
                                ? l.ins2Regular
                                : l.ins2Irregular,
                            ok: v <= regularVariation,
                          ),
                  ),
                ),
              ],
            ),
          ),
          if (ribbon) ...[
            const SizedBox(height: AppSpacing.lg),
            Text(
              l.iv3Glance,
              style: AppText.labelSmall.copyWith(color: settingsTitleColor),
            ),
            const SizedBox(height: AppSpacing.xs),
            _PhaseRibbon(cycle: cycle, period: period, today: cycleDay),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: 12,
              runSpacing: 4,
              children: [
                _Legend(AppColors.phaseMenstruation, l.tdPhPeriod),
                _Legend(AppColors.phaseFollicular, l.tdPhFollicular),
                _Legend(AppColors.phaseFertile, l.cvFertile),
                _Legend(AppColors.phaseOvulation, l.tdPhOvulation),
                _Legend(AppColors.phaseLuteal, l.tdPhLuteal),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(l.iv3GlanceNote, style: AppText.caption),
          ],
          const SizedBox(height: AppSpacing.sm),
          Text(l.tdRangesNote, style: AppText.caption),
        ],
      ),
    );
  }
}

/// One number of "Your typical cycle": label, big number, unit, status.
/// Tapping it explains the number in plain words.
class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.number,
    required this.unit,
    required this.infoTitle,
    required this.info,
    this.mark,
  });

  final String label;
  final String number;
  final String unit;
  final String infoTitle;
  final String info;
  final Widget? mark;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$infoTitle: $number $unit',
      excludeSemantics: true,
      child: LumaPressable(
        onPressed: () => showInsightInfo(context, infoTitle, info),
        pressedScale: 0.97,
        child: Container(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 8, 12),
          decoration: BoxDecoration(
            color: settingsRoseSoft.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.caption.copyWith(
                        color: AppColors.plumSoft,
                      ),
                    ),
                  ),
                  const LumaIcon(Ix.info, size: 14, color: settingsBodyColor),
                ],
              ),
              const SizedBox(height: 6),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(number, style: AppText.editorial),
              ),
              Text(unit, style: AppText.caption),
              if (mark != null) ...[
                const Spacer(),
                const SizedBox(height: 8),
                mark!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// "Your cycle at a glance": the average cycle as one bar split by phase,
/// with the start day of each part and a pin on today.
class _PhaseRibbon extends StatelessWidget {
  const _PhaseRibbon({required this.cycle, required this.period, this.today});

  final int cycle;
  final int period;

  /// 1-based cycle day; no pin when null or past the average cycle.
  final int? today;

  /// (first day 0-based, length, colour), in cycle order. Same split as
  /// [phaseGroupOn]: fertile window 5 days before ovulation and 1 after.
  List<(int, int, Color)> get _parts {
    final ov = cycle - CycleEngine.lutealLength;
    final p = period.clamp(1, cycle);
    final fertileStart = (ov - 5).clamp(p, cycle);
    final out = <(int, int, Color)>[];
    void add(int start, int end, Color c) {
      if (end > start) out.add((start, end - start, c));
    }

    add(0, p, AppColors.phaseMenstruation);
    add(p, fertileStart, AppColors.phaseFollicular);
    add(fertileStart, ov.clamp(fertileStart, cycle), AppColors.phaseFertile);
    if (ov >= p && ov < cycle) add(ov, ov + 1, AppColors.phaseOvulation);
    add(math.max(ov + 1, p), math.min(ov + 2, cycle), AppColors.phaseFertile);
    add(math.max(ov + 2, p), cycle, AppColors.phaseLuteal);
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final parts = _parts;
    final day = today;
    final pin = day != null && day >= 1 && day <= cycle;
    final small = AppText.caption.copyWith(fontSize: 11);
    return Semantics(
      label: pin ? '${l.iv3Glance}. ${l.calCycleDay(day)}' : l.iv3Glance,
      child: ExcludeSemantics(
        child: Directionality(
          // Time runs left to right in every language.
          textDirection: TextDirection.ltr,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 30,
                child: pin
                    ? Align(
                        alignment: Alignment(-1 + 2 * ((day - 0.5) / cycle), 1),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: AppRadii.pillBorder,
                              ),
                              child: Text(
                                l.iv3TodayPin,
                                style: small.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Container(
                              width: 2,
                              height: 6,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      )
                    : null,
              ),
              Row(
                children: [
                  for (final (_, days, color) in parts)
                    Expanded(
                      flex: days,
                      child: Container(
                        height: 14,
                        margin: const EdgeInsets.symmetric(horizontal: 1),
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  for (var i = 0; i < parts.length; i++)
                    Expanded(
                      flex: parts[i].$2,
                      child: Row(
                        children: [
                          // Day numbers only where there is room for them.
                          if (i == 0 || parts[i].$2 >= 3)
                            Text(
                              '${parts[i].$1 + 1}',
                              softWrap: false,
                              overflow: TextOverflow.visible,
                              style: small,
                            ),
                          if (i == parts.length - 1) ...[
                            const Spacer(),
                            Text('$cycle', style: small),
                          ],
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Cycle trends
// ---------------------------------------------------------------------------

class _TrendCard extends StatelessWidget {
  const _TrendCard({required this.cycles});

  final List<({DateTime start, int days})> cycles;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final out = cycles.where((c) => !inUsualCycle(c.days)).length;
    final sentence = out == 0
        ? l.ins2TrendAllIn(cycles.length)
        : l.ins2TrendSomeOut(out, cycles.length);
    final f = DateFormat.MMMd();
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.ins2Trends, style: AppText.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          Text(sentence, style: AppText.body),
          const SizedBox(height: AppSpacing.md),
          Semantics(
            label: cycles
                .map((c) => '${f.format(c.start)}: ${l.todayDayCount(c.days)}')
                .join(', '),
            child: ExcludeSemantics(
              child: Directionality(
                // Time runs left to right in every language.
                textDirection: TextDirection.ltr,
                child: SizedBox(
                  height: 170,
                  width: double.infinity,
                  child: CustomPaint(
                    painter: CycleBarsPainter(cycles: cycles, dateFormat: f),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Container(
                width: 14,
                height: 10,
                decoration: BoxDecoration(
                  color: settingsRoseSoft,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(child: Text(l.ins2Band, style: AppText.caption)),
            ],
          ),
        ],
      ),
    );
  }
}

class CycleTrendPainter extends CustomPainter {
  CycleTrendPainter({required this.cycles, required this.dateFormat});

  final List<({DateTime start, int days})> cycles;
  final DateFormat dateFormat;

  static const _left = 26.0;
  static const _bottom = 22.0;

  TextPainter _text(String s, {Color? color, bool bold = false}) => TextPainter(
    text: TextSpan(
      text: s,
      style: AppText.caption.copyWith(
        color: color ?? settingsBodyColor,
        fontSize: 11,
        fontWeight: bold ? FontWeight.w800 : null,
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();

  @override
  void paint(Canvas canvas, Size size) {
    final plot = Rect.fromLTRB(
      _left,
      16,
      size.width - 12,
      size.height - _bottom,
    );
    final values = cycles.map((c) => c.days);
    final lo = math.min(15, values.reduce(math.min) - 3).toDouble();
    final hi = math.max(45, values.reduce(math.max) + 3).toDouble();
    double y(num v) => plot.bottom - plot.height * (v - lo) / (hi - lo);
    final n = cycles.length;
    double x(int i) =>
        n == 1 ? plot.center.dx : plot.left + plot.width * i / (n - 1);

    // Usual band.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(
          plot.left,
          y(usualCycle.max),
          plot.right,
          y(usualCycle.min),
        ),
        const Radius.circular(8),
      ),
      Paint()..color = settingsRoseSoft.withValues(alpha: 0.8),
    );
    for (final v in [usualCycle.min, usualCycle.max]) {
      final t = _text('$v');
      t.paint(canvas, Offset(0, y(v) - t.height / 2));
    }

    // Line.
    final path = Path();
    for (var i = 0; i < n; i++) {
      final p = Offset(x(i), y(cycles[i].days));
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.primary.withValues(alpha: 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Dots, values and start dates (first, last, and every one when few).
    for (var i = 0; i < n; i++) {
      final c = cycles[i];
      final ok = inUsualCycle(c.days);
      final p = Offset(x(i), y(c.days));
      canvas.drawCircle(p, 6, Paint()..color = Colors.white);
      canvas.drawCircle(
        p,
        4.5,
        Paint()..color = ok ? settingsRose : AppColors.primary,
      );
      final v = _text('${c.days}', color: settingsTitleColor, bold: true);
      v.paint(canvas, Offset(p.dx - v.width / 2, p.dy - 9 - v.height));
      if (n <= 5 || i == 0 || i == n - 1) {
        final d = _text(dateFormat.format(c.start));
        final dx = (p.dx - d.width / 2).clamp(0.0, size.width - d.width);
        d.paint(canvas, Offset(dx, plot.bottom + 6));
      }
    }
  }

  @override
  bool shouldRepaint(CycleTrendPainter old) => old.cycles != cycles;
}

// ---------------------------------------------------------------------------
// Cycle history: one dash per day, tinted by type, Last 3 / All
// ---------------------------------------------------------------------------

const _dashHeight = 8.0;
const _dashGap = 2.0;

class _HistoryCard extends StatefulWidget {
  const _HistoryCard({
    required this.cycles,
    required this.premium,
    required this.onLocked,
  });

  final List<CycleSpan> cycles;

  /// Free users see the last 3 cycles; "All" opens Premium.
  final bool premium;
  final VoidCallback onLocked;

  @override
  State<_HistoryCard> createState() => _HistoryCardState();
}

class _HistoryCardState extends State<_HistoryCard> {
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final rows = widget.cycles;
    final shown = _all ? rows : rows.take(3).toList();
    final longest = rows.map((r) => r.length).fold(1, math.max);
    final f = DateFormat.MMMd();
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.insYourCycles, style: AppText.titleSmall)),
              if (rows.length > 3)
                _Segmented(
                  options: [l.ins2Last3, l.ins2All],
                  index: _all ? 1 : 0,
                  onChanged: (i) {
                    if (i == 1 && !widget.premium) return widget.onLocked();
                    setState(() => _all = i == 1);
                  },
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: 14,
            runSpacing: 4,
            children: [
              _Legend(AppColors.phaseMenstruation, l.patLegPeriod),
              _Legend(AppColors.phaseFertile, l.patLegFertile),
              _Legend(AppColors.phaseOvulation, l.ins2LegOvulation),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          LayoutBuilder(
            builder: (context, box) {
              // Same dash width in every row: a longer cycle is a longer
              // strip, and the longest one fills the card.
              final dash = math.max(
                1.5,
                (box.maxWidth - _dashGap * (longest - 1)) / longest,
              );
              return Column(
                children: [
                  for (var i = 0; i < shown.length; i++) ...[
                    if (i > 0)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                        child: Divider(height: 1),
                      ),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            shown[i].current
                                ? l.insDaySoFar(shown[i].length)
                                : l.todayDayCount(shown[i].length),
                            style: AppText.titleSmall.copyWith(
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                          Text(
                            '${f.format(shown[i].start)} – '
                            '${f.format(addDays(shown[i].start, shown[i].length - 1))}',
                            style: AppText.bodySmall,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Semantics(
                            label:
                                '${l.todayDayCount(shown[i].length)}'
                                '${l.calSemSeparator}'
                                '${l.insSemPeriodDays(shown[i].periodDays)}',
                            excludeSemantics: true,
                            child: CustomPaint(
                              size: Size(
                                shown[i].length * (dash + _dashGap) - _dashGap,
                                _dashHeight,
                              ),
                              painter: _DashPainter(
                                types: shown[i].types,
                                dashWidth: dash,
                                todayDash: shown[i].current,
                                rtl:
                                    Directionality.of(context) ==
                                    TextDirection.rtl,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DashPainter extends CustomPainter {
  const _DashPainter({
    required this.types,
    required this.dashWidth,
    required this.rtl,
    this.todayDash = false,
  });

  final List<DayType> types;
  final double dashWidth;
  final bool todayDash;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < types.length; i++) {
      final start = i * (dashWidth + _dashGap);
      final left = rtl ? size.width - start - dashWidth : start;
      final rect = RRect.fromLTRBR(
        left,
        0,
        left + dashWidth,
        _dashHeight,
        const Radius.circular(_dashHeight / 2),
      );
      if (todayDash && i == types.length - 1) {
        canvas.drawRRect(
          rect.deflate(0.75),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5
            ..color = AppColors.primary,
        );
      } else {
        canvas.drawRRect(rect, Paint()..color = dayTypeColor(types[i]));
      }
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) =>
      old.types != types ||
      old.dashWidth != dashWidth ||
      old.todayDash != todayDash ||
      old.rtl != rtl;
}

class _Legend extends StatelessWidget {
  const _Legend(this.color, this.label);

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

class _Segmented extends StatelessWidget {
  const _Segmented({
    required this.options,
    required this.index,
    required this.onChanged,
  });

  final List<String> options;
  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      color: AppColors.tile,
      borderRadius: AppRadii.pillBorder,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < options.length; i++)
          Semantics(
            button: true,
            selected: i == index,
            child: LumaPressable(
              onPressed: () => onChanged(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: i == index ? Colors.white : Colors.transparent,
                  borderRadius: AppRadii.pillBorder,
                  boxShadow: i == index
                      ? const [
                          BoxShadow(
                            color: Color(0x1F6A2045),
                            blurRadius: 10,
                            offset: Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  options[i],
                  style: AppText.labelSmall.copyWith(
                    color: i == index ? settingsTitleColor : settingsBodyColor,
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

// ---------------------------------------------------------------------------
// Period length: one bar per period, average, usual range
// ---------------------------------------------------------------------------

class _PeriodLengthCard extends StatelessWidget {
  const _PeriodLengthCard({required this.average, required this.periods});

  final int average;
  final List<({DateTime start, int days})> periods;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final last = periods.reversed.take(4).toList(); // newest first
    final f = DateFormat.MMMd();
    final ok = average >= usualPeriod.min && average <= usualPeriod.max;
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.insPeriodLength, style: AppText.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          Text(l.insPeriodsLast(average), style: AppText.body),
          const SizedBox(height: 4),
          RangeMark(label: ok ? l.tdNormal : l.tdOutside, ok: ok),
          const SizedBox(height: AppSpacing.md),
          for (final p in last)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  SizedBox(
                    width: 64,
                    child: Text(f.format(p.start), style: AppText.bodySmall),
                  ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, box) => Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Container(
                          height: 14,
                          width: box.maxWidth * math.min(p.days, 10) / 10,
                          decoration: BoxDecoration(
                            borderRadius: AppRadii.pillBorder,
                            gradient: LinearGradient(
                              colors: [
                                AppColors.phaseMenstruation,
                                settingsRose,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 56,
                    child: Text(
                      l.todayDayCount(p.days),
                      textAlign: TextAlign.end,
                      style: AppText.labelSmall.copyWith(
                        color: AppColors.phaseMenstruation,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Ranked lists with proportional bars
// ---------------------------------------------------------------------------

class _MostLoggedCard extends StatefulWidget {
  const _MostLoggedCard({required this.symptoms, required this.moods});

  final List<MapEntry<String, int>> symptoms;
  final List<MapEntry<String, int>> moods;

  @override
  State<_MostLoggedCard> createState() => _MostLoggedCardState();
}

class _MostLoggedCardState extends State<_MostLoggedCard> {
  int _tab = 0; // 0 symptoms, 1 moods

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final moods = _tab == 1;
    final items = moods ? widget.moods : widget.symptoms;
    final top = items.isEmpty ? 1 : items.first.value;
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.iv3MostLogged, style: AppText.titleSmall)),
              _Segmented(
                options: [l.iv3Symptoms, l.iv3Moods],
                index: _tab,
                onChanged: (i) => setState(() => _tab = i),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (items.isEmpty)
            Text(
              moods ? l.insMoodsEmpty : l.insSymptomsEmpty,
              style: AppText.bodySmall,
            )
          else
            for (final s in items.take(5))
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: MergeSemantics(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          if (moods) ...[
                            LumaIcon(
                              moodIcons[s.key] ?? Ix.emojiHappy,
                              size: 18,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: 8),
                          ],
                          Expanded(
                            child: Text(
                              moods
                                  ? moodLabel(l, s.key)
                                  : symptomLabel(l, s.key),
                              style: AppText.body,
                            ),
                          ),
                          Text(
                            l.todayDayCount(s.value),
                            style: AppText.labelSmall,
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      ClipRRect(
                        borderRadius: AppRadii.pillBorder,
                        child: LinearProgressIndicator(
                          value: s.value / top,
                          minHeight: 6,
                          backgroundColor: settingsRoseSoft,
                          color: settingsRose,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// How you feel across your cycle
// ---------------------------------------------------------------------------

class _ByPhaseCard extends StatelessWidget {
  const _ByPhaseCard({required this.feelings, required this.onAsk});

  final List<PhaseFeeling> feelings;
  final VoidCallback onAsk;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final total = feelings.fold(0, (a, f) => a + f.days);
    final ready = total >= 3;
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.iv3ByPhase, style: AppText.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          Text(
            ready ? l.iv3ByPhaseSub : l.iv3ByPhaseEmpty,
            style: AppText.bodySmall.copyWith(color: settingsBodyColor),
          ),
          if (ready) ...[
            const SizedBox(height: AppSpacing.sm),
            for (var i = 0; i < feelings.length; i++) ...[
              if (i > 0) const Divider(height: 1),
              _PhaseFeelingRow(feeling: feelings[i]),
            ],
            const SizedBox(height: AppSpacing.xs),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: LumaButton.text(
                icon: Ix.sparkle,
                label: l.iv3AskPattern,
                onPressed: onAsk,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PhaseFeelingRow extends StatelessWidget {
  const _PhaseFeelingRow({required this.feeling});

  final PhaseFeeling feeling;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final f = feeling;
    final (name, color) = switch (f.group) {
      PhaseGroup.period => (l.tdPhPeriod, AppColors.phaseMenstruation),
      PhaseGroup.follicular => (l.tdPhFollicular, AppColors.phaseFollicular),
      PhaseGroup.ovulation => (l.tdPhOvulation, AppColors.phaseOvulation),
      PhaseGroup.luteal => (l.tdPhLuteal, AppColors.phaseLuteal),
    };
    final mood = f.mood;
    final symptom = f.symptom;
    final main = mood != null
        ? moodLabel(l, mood)
        : symptom != null
        ? symptomLabel(l, symptom)
        : null;
    final sub = mood != null && symptom != null
        ? symptomLabel(l, symptom)
        : null;
    final icon = mood != null
        ? (moodIcons[mood] ?? Ix.emojiHappy)
        : Ix.bulk('pulse');
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Expanded(
              flex: 4,
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      name,
                      style: AppText.labelSmall.copyWith(
                        color: settingsTitleColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: main == null
                    ? AppColors.hairline
                    : Color.lerp(Colors.white, color, 0.35),
                shape: BoxShape.circle,
              ),
              child: main == null
                  ? null
                  : LumaIcon(icon, size: 20, color: AppColors.primary),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    main ?? l.iv3NothingYet,
                    style: main == null
                        ? AppText.bodySmall.copyWith(color: settingsBodyColor)
                        : AppText.body,
                  ),
                  if (sub != null)
                    Text(
                      sub,
                      style: AppText.caption.copyWith(
                        color: AppColors.plumSoft,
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

// ---------------------------------------------------------------------------
// Go further: report for a doctor, Ask Petaly
// ---------------------------------------------------------------------------

class _MoreRow extends StatelessWidget {
  const _MoreRow({
    required this.icon,
    required this.tint,
    required this.title,
    required this.body,
    required this.onTap,
    this.premium = false,
  });

  final Ix icon;
  final Color tint;
  final String title;
  final String body;
  final VoidCallback onTap;

  /// Shows a "Premium" pill next to the title.
  final bool premium;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: LumaPressable(
        onPressed: onTap,
        pressedScale: 0.98,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              LumaIconBadge(icon: icon, tint: tint, size: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          title,
                          style: AppText.titleSmall.copyWith(
                            color: settingsTitleColor,
                          ),
                        ),
                        if (premium) const PremiumPill(),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      body,
                      style: AppText.bodySmall.copyWith(
                        color: settingsBodyColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const LumaIcon(
                Ix.chevronRight,
                size: 18,
                color: settingsBodyColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
