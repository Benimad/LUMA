import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';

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

/// One row of the "Your cycles" card.
typedef _CycleRow = ({
  String title,
  String range,
  int days,
  int periodDays,
  bool current,
});

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({
    super.key,
    required this.state,
    required this.onOpenCalendar,
  });

  final AppState state;

  /// Switches the Shell to the Calendar tab (empty-state button).
  final VoidCallback onOpenCalendar;

  List<_CycleRow> _cycleRows(DateTime today, int fallbackPeriod) {
    final starts = state.engine.starts;
    final measured = {
      for (final p in measuredPeriods(state)) dateKey(p.start): p.days,
    };
    final f = DateFormat('d MMM');
    final rows = <_CycleRow>[];
    for (var i = 0; i < starts.length; i++) {
      final isLast = i == starts.length - 1;
      final int days;
      if (isLast) {
        final cd = diffDays(today, starts[i]) + 1;
        if (cd < 1) continue;
        days = cd;
      } else {
        days = diffDays(starts[i + 1], starts[i]);
        if (days < 15 || days > 60) continue; // same rule as the engine
      }
      final period = math.min(
        measured[dateKey(starts[i])] ?? fallbackPeriod,
        days,
      );
      rows.add((
        title: isLast ? 'Day $days so far' : '$days days',
        range:
            '${f.format(starts[i])} – ${f.format(addDays(starts[i], days - 1))}',
        days: days,
        periodDays: period,
        current: isLast,
      ));
    }
    return rows.reversed.toList(); // newest first
  }

  @override
  Widget build(BuildContext context) {
    final today = dateOnly(DateTime.now());
    final e = state.engine;
    final lengths = e.cycleLengths;
    final v = e.variability;
    final regularity = v == null
        ? 'Needs 3 cycles'
        : v <= 2
        ? 'Very regular'
        : v <= 4
        ? 'Fairly regular'
        : 'Irregular';

    final topSymptoms = _ranked(
      state.logs.values.expand((l) => l.symptoms).where((s) => s != noSymptoms),
    );
    final topMoods = _ranked(state.logs.values.expand((l) => l.moods));
    final periods = measuredPeriods(state);
    final measuredPeriod = measuredPeriodLength(state);
    final rows = _cycleRows(today, e.periodLength);

    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screen,
        AppSpacing.lg,
        AppSpacing.screen,
        AppDims.bottomReserve(context),
      ),
      children: [
        const Text('Insights', style: AppText.headline),
        const SizedBox(height: AppSpacing.lg),
        _StatGrid(
          tiles: [
            _StatTileData('Average cycle', '${e.avgCycle}', unit: 'days'),
            _StatTileData(
              measuredPeriod == null
                  ? 'Period length (setting)'
                  : 'Average period',
              '${measuredPeriod ?? e.periodLength}',
              unit: 'days',
            ),
            _StatTileData('Cycles logged', '${e.starts.length}'),
            _StatTileData('Regularity', regularity, sentence: true),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        if (lengths.isEmpty)
          LumaCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Log 2 periods to see your cycle length.',
                  style: AppText.body,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Until then, the numbers above come from your settings.',
                  style: AppText.bodySmall,
                ),
                const SizedBox(height: AppSpacing.md),
                OutlinedButton(
                  onPressed: onOpenCalendar,
                  child: const Text('Open calendar'),
                ),
              ],
            ),
          )
        else
          _CyclesCard(rows: rows),
        if (periods.length >= 2 && measuredPeriod != null) ...[
          const SizedBox(height: AppSpacing.lg),
          _PeriodLengthCard(average: measuredPeriod, periods: periods),
        ],
        const SizedBox(height: AppSpacing.lg),
        _RankedCard(
          title: 'Most logged symptoms',
          items: topSymptoms,
          empty: 'Log your symptoms for a few days to see patterns.',
        ),
        const SizedBox(height: AppSpacing.lg),
        _RankedCard(
          title: 'Most logged moods',
          items: topMoods,
          label: moodLabel,
          empty: 'Log your mood for a few days to see patterns.',
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Stat card: one card, 2x2 tiles, hairlines between them
// ---------------------------------------------------------------------------

class _StatTileData {
  const _StatTileData(
    this.label,
    this.value, {
    this.unit = '',
    this.sentence = false,
  });

  final String label;
  final String value;
  final String unit;

  /// Sentence-length value: shown in `title` instead of `stat`.
  final bool sentence;
}

class _StatGrid extends StatelessWidget {
  const _StatGrid({required this.tiles});

  final List<_StatTileData> tiles;

  Widget _row(_StatTileData a, _StatTileData b) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(child: _StatTile(data: a)),
        Container(
          width: 1,
          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          color: AppColors.hairline,
        ),
        Expanded(child: _StatTile(data: b)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return LumaCard(
      child: Column(
        children: [
          _row(tiles[0], tiles[1]),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
            child: Divider(),
          ),
          _row(tiles[2], tiles[3]),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.data});

  final _StatTileData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(data.label, style: AppText.bodySmall),
        const SizedBox(height: AppSpacing.xs),
        if (data.sentence)
          Text(data.value, style: AppText.title)
        else
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: data.value, style: AppText.stat),
                if (data.unit.isNotEmpty)
                  TextSpan(text: ' ${data.unit}', style: AppText.body),
              ],
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Day dashes
// ---------------------------------------------------------------------------

const _dashHeight = 6.0;
const _dashGap = 2.0;

/// One 6px rounded dash per day. Period days Rosehip, other days hairline.
/// [todayDash] draws the last dash as a Blush outline (the current day).
class _DashPainter extends CustomPainter {
  const _DashPainter({
    required this.days,
    required this.periodDays,
    required this.dashWidth,
    this.todayDash = false,
  });

  final int days;
  final int periodDays;
  final double dashWidth;
  final bool todayDash;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < days; i++) {
      final rect = RRect.fromLTRBR(
        i * (dashWidth + _dashGap),
        0,
        i * (dashWidth + _dashGap) + dashWidth,
        _dashHeight,
        const Radius.circular(_dashHeight / 2),
      );
      if (todayDash && i == days - 1) {
        canvas.drawRRect(
          rect.deflate(0.75),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5
            ..color = AppColors.phasePredicted,
        );
      } else {
        canvas.drawRRect(
          rect,
          Paint()
            ..color = i < periodDays
                ? AppColors.phaseMenstruation
                : AppColors.hairline,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) =>
      old.days != days ||
      old.periodDays != periodDays ||
      old.dashWidth != dashWidth ||
      old.todayDash != todayDash;
}

class _DashStrip extends StatelessWidget {
  const _DashStrip({
    required this.days,
    required this.periodDays,
    required this.dashWidth,
    this.todayDash = false,
  });

  final int days;
  final int periodDays;
  final double dashWidth;
  final bool todayDash;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$days days, $periodDays period days',
      excludeSemantics: true,
      child: CustomPaint(
        size: Size(days * (dashWidth + _dashGap) - _dashGap, _dashHeight),
        painter: _DashPainter(
          days: days,
          periodDays: periodDays,
          dashWidth: dashWidth,
          todayDash: todayDash,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Your cycles
// ---------------------------------------------------------------------------

class _CyclesCard extends StatefulWidget {
  const _CyclesCard({required this.rows});

  final List<_CycleRow> rows;

  @override
  State<_CyclesCard> createState() => _CyclesCardState();
}

class _CyclesCardState extends State<_CyclesCard> {
  static const _preview = 6;
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final rows = widget.rows;
    final shown = _all ? rows : rows.take(_preview).toList();
    final longest = rows.map((r) => r.days).fold(1, math.max);
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Your cycles', style: AppText.titleSmall),
          const SizedBox(height: AppSpacing.md),
          LayoutBuilder(
            builder: (context, box) {
              // Same dash width in every row, so a longer cycle is a longer
              // strip. The longest cycle fills the card.
              final dash = math.max(
                1.0,
                (box.maxWidth - _dashGap * (longest - 1)) / longest,
              );
              return Column(
                children: [
                  for (var i = 0; i < shown.length; i++) ...[
                    if (i > 0)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                        child: Divider(),
                      ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: AppSpacing.sm,
                            crossAxisAlignment: WrapCrossAlignment.end,
                            children: [
                              Text(
                                shown[i].title,
                                style: AppText.titleSmall.copyWith(
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                              Text(shown[i].range, style: AppText.bodySmall),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          _DashStrip(
                            days: shown[i].days,
                            periodDays: shown[i].periodDays,
                            dashWidth: dash,
                            todayDash: shown[i].current,
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
          if (rows.length > _preview)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => setState(() => _all = !_all),
                child: Text(_all ? 'Show fewer' : 'See all'),
              ),
            ),
          const SizedBox(height: AppSpacing.sm),
          const Text(
            'Each dash is one day. Dark pink dashes are period days.',
            style: AppText.caption,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Period length (only with 2+ periods that have logged flow)
// ---------------------------------------------------------------------------

class _PeriodLengthCard extends StatelessWidget {
  const _PeriodLengthCard({required this.average, required this.periods});

  final int average;
  final List<({DateTime start, int days})> periods;

  @override
  Widget build(BuildContext context) {
    final last = periods.reversed.take(3).toList(); // newest first
    final f = DateFormat('d MMM');
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Period length', style: AppText.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Your periods last $average days on average',
            style: AppText.body,
          ),
          const SizedBox(height: AppSpacing.md),
          for (final p in last)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                children: [
                  SizedBox(
                    width: 64,
                    child: Text(f.format(p.start), style: AppText.bodySmall),
                  ),
                  _DashStrip(days: p.days, periodDays: p.days, dashWidth: 14),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Ranked lists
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
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        label?.call(s.key) ?? s.key,
                        style: AppText.body,
                      ),
                    ),
                    Text(
                      s.value == 1 ? '1 day' : '${s.value} days',
                      style: AppText.labelSmall,
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }
}
