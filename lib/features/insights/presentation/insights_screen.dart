// Insights v2 (DESIGN.md 26): Flo's "My cycles", "Cycle trends", "Cycle
// history", period length, body patterns and "Report for a doctor", in
// Petaly's look, with plain-word explanations (ⓘ) and Ask Petaly.

import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:cycle_app/domain/entities/day_log.dart' hide moodLabel;
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/insights_stats.dart';
import 'package:cycle_app/features/insights/presentation/report_screen.dart';
import 'package:cycle_app/features/insights/presentation/weekly_report_card.dart';
import 'package:cycle_app/features/insights/presentation/widgets/range_mark.dart';
import 'package:cycle_app/features/premium/presentation/premium_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/features/today/presentation/widgets/ask_bubble.dart';
import 'package:cycle_app/features/today/presentation/widgets/symptom_patterns_card.dart';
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

    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screen,
        AppSpacing.lg,
        AppSpacing.screen,
        AppDims.bottomReserve(context),
      ),
      children: [
        Text(l.shellInsights, style: AppText.headline),
        const SizedBox(height: 2),
        Text(
          l.ins2Based(e.starts.length),
          style: AppText.bodySmall.copyWith(color: settingsBodyColor),
        ),
        const SizedBox(height: AppSpacing.lg),
        _SummaryCard(
          avgCycle: lengths.isEmpty ? null : e.avgCycle,
          cycleSetting: e.avgCycle,
          avgPeriod: measuredPeriod,
          periodSetting: e.periodLength,
          variation: cycleVariation(e),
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
                OutlinedButton(
                  onPressed: onOpenCalendar,
                  child: Text(l.todayOpenCalendar),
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
        if (periods.length >= 2 && measuredPeriod != null) ...[
          const SizedBox(height: AppSpacing.lg),
          _PeriodLengthCard(average: measuredPeriod, periods: periods),
        ],
        if (!state.energyMode && state.goal != 'Follow my pregnancy') ...[
          const SizedBox(height: AppSpacing.lg),
          SymptomPatternsCard(state: state, today: today),
        ],
        const SizedBox(height: AppSpacing.lg),
        _RankedCard(
          title: l.insTopSymptoms,
          items: topSymptoms,
          label: (s) => symptomLabel(l, s),
          empty: l.insSymptomsEmpty,
        ),
        const SizedBox(height: AppSpacing.lg),
        _RankedCard(
          title: l.insTopMoods,
          items: topMoods,
          label: (m) => moodLabel(l, m),
          empty: l.insMoodsEmpty,
        ),
        const SizedBox(height: AppSpacing.lg),
        WeeklyReportCard(state: state),
        const SizedBox(height: AppSpacing.lg),
        _ActionCard(
          art: 'book',
          title: l.ins2Report,
          body: l.ins2ReportBody,
          cta: l.ins2ReportCta,
          icon: state.isPremium
              ? PhosphorIconsRegular.filePdf
              : PhosphorIconsRegular.lockSimpleOpen,
          premium: true,
          onTap: state.isPremium
              ? () => Navigator.of(context).push(
                  CupertinoPageRoute<void>(
                    builder: (_) => ReportScreen(state: state),
                  ),
                )
              : () => openPremium(context, state),
        ),
        const SizedBox(height: AppSpacing.lg),
        _ActionCard(
          art: 'sparkles',
          title: l.ins2AskTitle,
          body: l.ins2AskBody,
          cta: l.askTitle,
          icon: PhosphorIconsRegular.sparkle,
          onTap: () => openAsk(context, state, l.askSuggestNormal),
        ),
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
                  arrow: false,
                  onPressed: () => Navigator.of(c).pop(),
                ),
              ],
            ),
          ),
        ),
      ),
    );

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.avgCycle,
    required this.cycleSetting,
    required this.avgPeriod,
    required this.periodSetting,
    required this.variation,
  });

  /// null until 2 periods: the setting is shown instead.
  final int? avgCycle;
  final int cycleSetting;
  final int? avgPeriod;
  final int periodSetting;
  final int? variation;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cycle = avgCycle ?? cycleSetting;
    final period = avgPeriod ?? periodSetting;
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.tdMyCycles, style: AppText.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          _SummaryRow(
            label: avgCycle == null ? l.insCycleSetting : l.ins2AvgCycle,
            value: l.todayDayCount(cycle),
            mark: avgCycle == null
                ? null
                : RangeMark(
                    label: inUsualCycle(cycle) ? l.tdNormal : l.tdOutside,
                    ok: inUsualCycle(cycle),
                  ),
            info: l.ins2InfoCycle,
          ),
          const Divider(height: AppSpacing.xl),
          _SummaryRow(
            label: avgPeriod == null ? l.insPeriodSetting : l.ins2AvgPeriod,
            value: l.todayDayCount(period),
            mark: avgPeriod == null
                ? null
                : RangeMark(
                    label:
                        period >= usualPeriod.min && period <= usualPeriod.max
                        ? l.tdNormal
                        : l.tdOutside,
                    ok: period >= usualPeriod.min && period <= usualPeriod.max,
                  ),
            info: l.ins2InfoPeriod,
          ),
          const Divider(height: AppSpacing.xl),
          _SummaryRow(
            label: l.ins2Variation,
            value: variation == null
                ? l.ins2NeedMore
                : l.ins2VarDays(variation!),
            mark: variation == null
                ? null
                : RangeMark(
                    label: variation! <= regularVariation
                        ? l.ins2Regular
                        : l.ins2Irregular,
                    ok: variation! <= regularVariation,
                  ),
            info: l.ins2InfoVariation,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(l.tdRangesNote, style: AppText.caption),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    required this.info,
    this.mark,
  });

  final String label;
  final String value;
  final String info;
  final Widget? mark;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: MergeSemantics(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppText.bodySmall.copyWith(color: settingsBodyColor),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: AppText.title.copyWith(color: settingsTitleColor),
                ),
                if (mark != null) ...[const SizedBox(height: 4), mark!],
              ],
            ),
          ),
        ),
        IconButton(
          tooltip: label,
          onPressed: () => showInsightInfo(context, label, info),
          icon: const Icon(
            PhosphorIconsRegular.info,
            size: 20,
            color: settingsBodyColor,
          ),
        ),
      ],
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
                    painter: CycleTrendPainter(cycles: cycles, dateFormat: f),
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
      color: settingsRoseSoft,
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
                            gradient: const LinearGradient(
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

class _RankedCard extends StatelessWidget {
  const _RankedCard({
    required this.title,
    required this.items,
    required this.empty,
    this.label,
  });

  final String title;
  final List<MapEntry<String, int>> items;
  final String empty;
  final String Function(String)? label;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final top = items.isEmpty ? 1 : items.first.value;
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: AppText.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          if (items.isEmpty)
            Text(empty, style: AppText.bodySmall)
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
                          Expanded(
                            child: Text(
                              label?.call(s.key) ?? s.key,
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
// Report for a doctor / Ask Petaly
// ---------------------------------------------------------------------------

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.art,
    required this.title,
    required this.body,
    required this.cta,
    required this.icon,
    required this.onTap,
    this.premium = false,
  });

  /// Shows a "Premium" pill next to the title.
  final bool premium;
  final String art;
  final String title;
  final String body;
  final String cta;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white, settingsRoseSoft],
        ),
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A7A2E52),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LumaEmoji(art, size: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppText.title.copyWith(color: settingsTitleColor),
                    ),
                    if (premium) ...[
                      const SizedBox(height: 4),
                      const _PremiumPill(),
                    ],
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
            ],
          ),
          const SizedBox(height: 14),
          LumaButton(label: cta, icon: icon, arrow: false, onPressed: onTap),
        ],
      ),
    );
  }
}

class _PremiumPill extends StatelessWidget {
  const _PremiumPill();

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
