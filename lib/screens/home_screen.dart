import 'dart:math' as math;
import 'dart:ui' show PathMetric;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../app_state.dart';
import '../cycle_engine.dart';
import '../theme/app_theme.dart';
import '../theme/phase_copy.dart';
import '../widgets/luma_widgets.dart';
import '../widgets/daily_plan.dart';
import '../widgets/pregnancy_overview.dart';
import 'day_sheet.dart';
import 'settings_screen.dart';

/// Today tab. Layout and copy: design/DESIGN.md section 8.2.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.state,
    required this.onOpenInsights,
    required this.onOpenCalendar,
    required this.onOpenAdvice,
  });

  final AppState state;

  /// Switches the Shell to the Insights tab ("Cycle history" row).
  final VoidCallback onOpenInsights;
  final VoidCallback onOpenCalendar;
  final VoidCallback onOpenAdvice;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = dateOnly(now);
    final e = state.engine;
    final cd = e.cycleDay(today);
    final until = e.daysUntilNext(today);
    final phase = state.energyMode ? null : e.phase(today);
    final onPeriod = phase == Phase.menstruation;
    final next = e.nextPeriod;
    final ovulation = state.energyMode ? null : e.nextOvulation;

    final String status;
    String? sub;
    var showEstimate = false;
    if (state.energyMode) {
      status = 'Plan around your energy';
    } else if (until == null || next == null) {
      status = 'Add your last period to see your cycle';
    } else if (onPeriod) {
      status = 'Period day $cd';
    } else if (until > 1) {
      status = 'Period may start in $until days';
      sub = 'Estimated for ${DateFormat('EEE d MMM').format(next)}';
      showEstimate = true;
    } else if (until == 1) {
      status = 'Period may start tomorrow';
      sub = 'Estimated for ${DateFormat('EEE d MMM').format(next)}';
      showEstimate = true;
    } else if (until == 0) {
      status = 'Period expected today';
      sub = 'This is an estimate. Log it when it starts.';
    } else {
      final late = -until;
      status =
          'Period is $late ${late == 1 ? 'day' : 'days'} later than estimated';
      sub = 'Cycles vary by a few days. Log it when it starts.';
    }

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xffffe5ed), Color(0xfffff5f8), Colors.white],
          stops: [0, .48, .8],
        ),
      ),
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screen,
          AppSpacing.lg,
          AppSpacing.screen,
          24,
        ),
        children: [
          _Header(
            name: state.displayName,
            onCalendar: onOpenCalendar,
            date: DateFormat('EEEE, d MMMM').format(today),
            onSettings: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => SettingsScreen(state: state)),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _WeekStrip(state: state, today: today),
          const SizedBox(height: AppSpacing.xl),
          if (state.goal == 'Follow my pregnancy')
            PregnancyOverview(state: state)
          else ...[
            Center(
              child: _RingDisc(
                cycleDay: state.energyMode ? state.energyFor(today) : cd,
                energyMode: state.energyMode,
                phase: phase,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text(status, style: AppText.title, textAlign: TextAlign.center),
            if (sub != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [
                  Text(sub, style: AppText.onGlass(AppText.bodySmall)),
                  if (showEstimate) const EstimateBadge(),
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (state.goal != 'Follow my pregnancy')
                _Shortcut(
                  icon: Icons.water_drop_outlined,
                  label: onPeriod ? 'Edit period' : 'Log period start',
                  action: () => onPeriod
                      ? showDaySheet(context, state, e.lastStart ?? today)
                      : pickPeriodStart(context, state),
                ),
              _Shortcut(
                icon: Icons.favorite_border_rounded,
                label: 'Log how today feels',
                action: () =>
                    showDaySheet(context, state, today, moodFirst: true),
              ),
              _Shortcut(
                icon: Icons.add_rounded,
                label: 'Symptoms',
                action: () => showDaySheet(context, state, today),
              ),
              if (state.goal == 'Trying to conceive')
                _Shortcut(
                  icon: Icons.science_outlined,
                  label: 'Log test',
                  action: () =>
                      showDaySheet(context, state, today, testFirst: true),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Text('My daily insights', style: AppText.titleSmall),
          const SizedBox(height: 10),
          SizedBox(
            height: 124,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final card in [
                  (
                    'Daily guides',
                    'onboarding_ready',
                    const Color(0xffffe8ea),
                    onOpenAdvice,
                  ),
                  (
                    'My journal',
                    'empty_calendar',
                    const Color(0xffece8fc),
                    onOpenCalendar,
                  ),
                  (
                    'My patterns',
                    'empty_insights',
                    const Color(0xffffebdc),
                    onOpenInsights,
                  ),
                ])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Material(
                      color: card.$3,
                      borderRadius: BorderRadius.circular(16),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: card.$4,
                        child: SizedBox(
                          width: 128,
                          child: Column(
                            children: [
                              Expanded(
                                child: Image.asset(
                                  'assets/images/${card.$2}.png',
                                  fit: BoxFit.contain,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Text(card.$1, style: AppText.label),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          if (state.goal.isNotEmpty && state.goal != 'Follow my pregnancy')
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(state.goal, style: AppText.label),
            ),
          if (state.goal != 'Follow my pregnancy')
            DailyPlan(state: state, date: today),
          if (state.goal != 'Follow my pregnancy' && phase != null) ...[
            const SizedBox(height: AppSpacing.xl),
            LumaCard(
              highlighted: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PhaseBadge(phase: phase),
                  const SizedBox(height: AppSpacing.md),
                  Text(phaseHint(phase), style: AppText.body),
                ],
              ),
            ),
          ],
          if (state.goal != 'Follow my pregnancy' && ovulation != null) ...[
            const SizedBox(height: AppSpacing.lg),
            _EstimateCard(ovulation: ovulation),
          ],
          const SizedBox(height: AppSpacing.lg),
          _LinkRow(label: 'Cycle history', onTap: onOpenInsights),
        ],
      ),
    );
  }
}

class _Shortcut extends StatelessWidget {
  const _Shortcut({
    required this.icon,
    required this.label,
    required this.action,
  });
  final IconData icon;
  final String label;
  final VoidCallback action;
  @override
  Widget build(BuildContext context) => Expanded(
    child: TextButton(
      onPressed: action,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 23,
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xffaa2358),
            child: Icon(icon),
          ),
          const SizedBox(height: 4),
          Text(label, textAlign: TextAlign.center, style: AppText.caption),
        ],
      ),
    ),
  );
}

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------

class _Header extends StatelessWidget {
  const _Header({
    required this.name,
    required this.date,
    required this.onSettings,
    required this.onCalendar,
  });
  final String name;
  final String date;
  final VoidCallback onSettings;
  final VoidCallback onCalendar;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      IconButton(
        tooltip: 'Settings',
        onPressed: onSettings,
        icon: CircleAvatar(
          backgroundColor: const Color(0xfffff6f9),
          foregroundColor: const Color(0xffa42958),
          child: name.trim().isEmpty
              ? const Icon(Icons.person_outline_rounded)
              : Text(name.trim().characters.first.toUpperCase()),
        ),
      ),
      Expanded(
        child: Text(
          date,
          textAlign: TextAlign.center,
          style: AppText.titleSmall,
        ),
      ),
      IconButton(
        tooltip: 'Open calendar',
        onPressed: onCalendar,
        icon: const Icon(Icons.calendar_month_outlined),
      ),
    ],
  );
}

// ---------------------------------------------------------------------------
// Week strip
// ---------------------------------------------------------------------------

String _dayTypeWords(DayType t) => switch (t) {
  DayType.period => ', logged period',
  DayType.predictedPeriod => ', estimated period',
  DayType.fertile => ', estimated fertile window',
  DayType.ovulation => ', estimated ovulation',
  DayType.none => '',
};

class _WeekStrip extends StatelessWidget {
  const _WeekStrip({required this.state, required this.today});

  final AppState state;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final monday = addDays(today, -(today.weekday - 1));
    final engine = state.engine;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var i = 0; i < 7; i++)
          Builder(
            builder: (context) {
              final day = addDays(monday, i);
              final type = state.energyMode
                  ? (state.isPeriodStart(day) ||
                            (state.logFor(day)?.flow ?? 0) > 0
                        ? DayType.period
                        : DayType.none)
                  : engine.typeOf(day);
              final isFuture = day.isAfter(today);
              return _WeekCell(
                day: day,
                type: type,
                isToday: diffDays(day, today) == 0,
                hasLog: state.logFor(day) != null,
                onTap: () {
                  if (isFuture) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text('You can log today or earlier days.'),
                        ),
                      );
                    return;
                  }
                  showDaySheet(context, state, day);
                },
              );
            },
          ),
      ],
    );
  }
}

/// Tall pill, 44x64. Same fill rules as the Calendar (solid / dashed / tint).
/// Today = 2px plum ring outside the fill. Logged = 4px dot under the number.
class _WeekCell extends StatelessWidget {
  const _WeekCell({
    required this.day,
    required this.type,
    required this.isToday,
    required this.hasLog,
    required this.onTap,
  });

  final DateTime day;
  final DayType type;
  final bool isToday;
  final bool hasLog;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = AppPhase.forDay(type);
    final numberColor = style?.onFill ?? AppColors.plum;
    final letterColor = style?.onFill ?? AppColors.plumSoft;
    final label =
        '${DateFormat('EEEE d MMMM').format(day)}${_dayTypeWords(type)}';
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          width: AppDims.weekCellWidth,
          height: AppDims.weekCellHeight,
          padding: const EdgeInsets.all(3),
          decoration: isToday
              ? BoxDecoration(
                  borderRadius: AppRadii.pillAll,
                  border: Border.all(color: AppColors.plum, width: 2),
                )
              : null,
          child: CustomPaint(
            foregroundPainter: style?.dashedOutline == null
                ? null
                : _DashedPillPainter(style!.dashedOutline!),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: style?.fill,
                borderRadius: AppRadii.pillAll,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat.E().format(day).substring(0, 1),
                    style: AppText.caption.copyWith(color: letterColor),
                  ),
                  Text(
                    '${day.day}',
                    style: AppText.calendarDay.copyWith(color: numberColor),
                  ),
                  SizedBox(
                    height: 8,
                    child: hasLog
                        ? Align(
                            alignment: Alignment.topCenter,
                            child: Container(
                              width: 4,
                              height: 4,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: numberColor,
                              ),
                            ),
                          )
                        : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Dashed outline that follows a pill (fully rounded rectangle).
class _DashedPillPainter extends CustomPainter {
  const _DashedPillPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(0.75);
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(rect.shortestSide / 2)),
      );
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    const dash = 5.0;
    const gap = 3.5;
    for (final PathMetric m in path.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, math.min(d + dash, m.length)), paint);
        d += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedPillPainter old) => old.color != color;
}

// ---------------------------------------------------------------------------
// Ring on a white disc
// ---------------------------------------------------------------------------

class _RingDisc extends StatelessWidget {
  const _RingDisc({
    required this.cycleDay,
    required this.energyMode,
    required this.phase,
  });
  final int? cycleDay;
  final bool energyMode;
  final Phase? phase;

  @override
  Widget build(BuildContext context) => Container(
    width: 224,
    height: 224,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xffffc6da), Color(0xfff799bb), Color(0xfff188ad)],
      ),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(energyMode ? 'Energy today' : 'Day', style: AppText.bodySmall),
        Text(cycleDay == null ? '?' : '$cycleDay', style: AppText.display),
        if (phase != null) Text(phaseLabel(phase!), style: AppText.titleSmall),
      ],
    ),
  );
}

// ---------------------------------------------------------------------------
// Estimate card, link row, dock
// ---------------------------------------------------------------------------

/// One card, two tiles with a hairline between them, then the disclaimer.
class _EstimateCard extends StatelessWidget {
  const _EstimateCard({required this.ovulation});

  final DateTime ovulation;

  @override
  Widget build(BuildContext context) {
    final f = DateFormat('MMM d');
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _StatTile(
                    label: 'Fertile window (est.)',
                    value:
                        '${f.format(addDays(ovulation, -5))} – '
                        '${f.format(addDays(ovulation, 1))}',
                  ),
                ),
                Container(
                  width: 1,
                  margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  color: AppColors.hairline,
                ),
                Expanded(
                  child: _StatTile(
                    label: 'Ovulation (est.)',
                    value: f.format(ovulation),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Estimates only. Not a method of contraception.',
            style: AppText.caption,
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.bodySmall),
        const SizedBox(height: AppSpacing.xs),
        Text(value, style: AppText.titleSmall),
      ],
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return LumaCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: AppDims.listRowHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.card),
            child: Row(
              children: [
                Expanded(child: Text(label, style: AppText.label)),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.plumSoft,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
