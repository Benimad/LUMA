import 'dart:math' as math;
import 'dart:ui' show PathMetric;

import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/entities/day_log.dart' show DayLog;
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/today/presentation/widgets/next_period_card.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/theme/phase_copy.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:cycle_app/features/today/presentation/widgets/ask_bubble.dart';
import 'package:cycle_app/features/today/presentation/widgets/daily_insights.dart';
import 'package:cycle_app/features/today/presentation/widgets/daily_plan.dart';
import 'package:cycle_app/features/today/presentation/widgets/my_cycles_card.dart';
import 'package:cycle_app/features/today/presentation/widgets/symptom_patterns_card.dart';
import 'package:cycle_app/features/today/presentation/widgets/ttc_card.dart';
import 'package:cycle_app/application/health_controller.dart';
import 'package:cycle_app/features/health/presentation/health_screen.dart';
import 'package:cycle_app/features/notifications/presentation/notifications_screen.dart';
import 'package:cycle_app/features/pregnancy/presentation/pregnancy_screens.dart';
import 'package:cycle_app/features/programs/presentation/programs.dart';
import 'package:cycle_app/features/day_log/presentation/day_sheet.dart';
import 'package:cycle_app/features/settings/presentation/settings_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart'
    show profileAvatarAsset;
import 'package:cycle_app/l10n/l10n.dart'
    show AppLocalizations, goalLabel, moodLabel;
import 'package:flutter/services.dart' show HapticFeedback;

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
    final l = l10nOf(context);
    final now = DateTime.now();
    final today = dateOnly(now);
    final e = state.engine;
    final cd = e.cycleDay(today);
    final until = e.daysUntilNext(today);
    final phase = state.energyMode ? null : e.phase(today);
    final onPeriod = phase == Phase.menstruation;
    final next = e.nextPeriod;
    final ovulation = state.energyMode ? null : e.nextOvulation;
    final window = state.goal == 'Follow my pregnancy' ? null : e.nextWindow;

    final String status;
    String? sub;
    var showEstimate = false;
    if (state.energyMode) {
      status = l.todayStatusEnergy;
    } else if (until == null || next == null) {
      status = l.todayStatusNoData;
    } else if (onPeriod) {
      status = l.todayStatusPeriodDay(cd ?? 1);
    } else if (until > 1 &&
        window != null &&
        window.varies &&
        diffDays(window.earliest, today) > 0) {
      // Cycles vary a lot: one number would sound surer than it is.
      final from = diffDays(window.earliest, today);
      final to = diffDays(window.latest, today);
      status = l.todayStatusRange(from, to);
      sub = l.todaySubVaries;
      showEstimate = true;
    } else if (until > 1) {
      status = l.todayStatusInDays(until);
      sub = l.todaySubEstimatedFor(DateFormat.MMMEd().format(next));
      showEstimate = true;
    } else if (until == 1) {
      status = l.todayStatusTomorrow;
      sub = l.todaySubEstimatedFor(DateFormat.MMMEd().format(next));
      showEstimate = true;
    } else if (until == 0) {
      status = l.todayStatusToday;
      sub = l.todaySubExpectedToday;
    } else if (window != null && window.contains(today)) {
      // Past the most likely day but still inside the usual window.
      status = l.todayStatusAnyDay;
      sub = l.todaySubPastEstimate(-until);
    } else {
      status = l.todayStatusLate(-until);
      sub = l.todaySubLate;
    }

    final petals = state.energyMode
        ? const <RingPetal>[]
        : RingPetal.fromEngine(
            e,
            today,
            isLogged: (d) => state.logFor(d) != null,
          );
    final todayIndex = cd != null && cd <= petals.length ? cd - 1 : null;

    final shortcuts = [
      if (state.goal != 'Follow my pregnancy')
        _Shortcut(
          primary: true,
          icon: Ix.drop,
          label: onPeriod ? l.todayEditPeriod : l.todayLogPeriodStart,
          action: () => onPeriod
              ? showDaySheet(context, state, e.lastStart ?? today)
              : pickPeriodStart(context, state),
        ),
      _Shortcut(
        icon: Ix.heart,
        label: l.todayLogFeels,
        action: () => showDaySheet(context, state, today, moodFirst: true),
      ),
      _Shortcut(
        icon: Ix.plus,
        label: l.todaySymptoms,
        action: () => showDaySheet(context, state, today),
      ),
      if (state.goal == 'Trying to conceive')
        _Shortcut(
          icon: Ix.testTube,
          label: l.todayLogTest,
          action: () => showDaySheet(context, state, today, testFirst: true),
        ),
    ];

    return Stack(
      fit: StackFit.expand,
      children: [
        ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.screen,
            AppSpacing.lg,
            AppSpacing.screen,
            24 + AppDims.dockHeight + AppSpacing.lg,
          ),
          children: [
            _Header(
              name: state.displayName,
              avatar: state.avatar,
              onCalendar: onOpenCalendar,
              date: DateFormat.MMMMEEEEd().format(today),
              greeting: _greeting(l, now, state.displayName),
              onSettings: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => SettingsScreen(state: state)),
              ),
              unread: unreadNotifications(state, now),
              onBell: () => Navigator.of(context).push(
                CupertinoPageRoute<void>(
                  builder: (c) => NotificationsScreen(
                    state: state,
                    onOpenCalendar: () {
                      Navigator.of(c).pop();
                      onOpenCalendar();
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            _WeekStrip(state: state, today: today),
            const SizedBox(height: AppSpacing.xl),
            if (state.goal == 'Follow my pregnancy') ...[
              PregnancyToday(state: state),
              const SizedBox(height: AppSpacing.xl),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: shortcuts,
              ),
            ] else
              // Hero without a card (DESIGN.md 41): the ring sits on the
              // page, the countdown reads like a headline.
              StaggerIn(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    children: [
                      if (petals.isNotEmpty)
                        PetalRing(
                          petals: petals,
                          todayIndex: todayIndex,
                          size: 248,
                          center: _RingCenter(cycleDay: cd, phase: phase),
                        )
                      else
                        _RingDisc(
                          cycleDay: state.energyMode
                              ? state.energyFor(today)
                              : cd,
                          energyMode: state.energyMode,
                          phase: phase,
                        ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        status,
                        style: AppText.editorial.copyWith(fontSize: 25),
                        textAlign: TextAlign.center,
                      ),
                      if (sub != null) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.xs,
                          children: [
                            Text(
                              sub,
                              style: AppText.bodySmall.copyWith(
                                color: AppColors.plumSoft,
                              ),
                            ),
                            if (showEstimate) const EstimateBadge(),
                          ],
                        ),
                      ],
                      const SizedBox(height: AppSpacing.xl),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: shortcuts,
                      ),
                      if (phase != null) ...[
                        const SizedBox(height: AppSpacing.xl),
                        _PhaseTrack(phase: phase),
                      ],
                    ],
                  ),
                ),
              ),
            const SizedBox(height: AppSpacing.lg),
            StaggerIn(
              index: 1,
              child: _PetalyNote(
                state: state,
                today: today,
                phase: state.goal == 'Follow my pregnancy' ? null : phase,
                periodDay: onPeriod ? cd : null,
                cycleDay: state.goal == 'Follow my pregnancy' ? null : cd,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            StaggerIn(
              index: 2,
              child: _FeelCard(state: state, today: today),
            ),
            if (HealthController.instance case final h? when h.connected) ...[
              const SizedBox(height: AppSpacing.lg),
              HealthTodayCard(controller: h),
            ],
            if (state.goal == 'Trying to conceive' && !state.energyMode) ...[
              const SizedBox(height: AppSpacing.xl),
              TtcCard(state: state, today: today),
            ],
            if (state.programActive) ...[
              const SizedBox(height: AppSpacing.xl),
              ProgramTodayCard(state: state),
            ],
            const SizedBox(height: AppSpacing.xl),
            Text(l.todayDailyInsights, style: AppText.titleSmall),
            const SizedBox(height: 10),
            DailyInsights(
              state: state,
              today: today,
              phase: phase,
              onOpenAdvice: onOpenAdvice,
              onOpenInsights: onOpenInsights,
            ),
            const SizedBox(height: AppSpacing.xl),
            if (window != null) ...[
              StaggerIn(
                index: 2,
                child: NextPeriodCard(
                  window: window,
                  today: today,
                  cycleSetting: state.cycleLength,
                  energyMode: state.energyMode,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
            ],
            if (state.goal.isNotEmpty && state.goal != 'Follow my pregnancy')
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(goalLabel(l, state.goal), style: AppText.label),
              ),
            if (state.goal != 'Follow my pregnancy')
              DailyPlan(state: state, date: today),
            if (state.goal != 'Follow my pregnancy' && ovulation != null) ...[
              const SizedBox(height: AppSpacing.lg),
              _EstimateCard(ovulation: ovulation),
            ],
            if (state.goal != 'Follow my pregnancy') ...[
              const SizedBox(height: AppSpacing.lg),
              MyCyclesCard(
                state: state,
                onSeeAll: onOpenInsights,
                onLogPast: onOpenCalendar,
              ),
              if (!state.energyMode) ...[
                const SizedBox(height: AppSpacing.lg),
                SymptomPatternsCard(state: state, today: today),
              ],
            ],
            const SizedBox(height: AppSpacing.lg),
            _LinkRow(label: l.todayCycleHistory, onTap: onOpenInsights),
          ],
        ),
        // Always within reach, like the system search field: the one
        // feature of the app (DESIGN.md 41).
        // Content fades out under the pill instead of colliding with it.
        const Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: AppDims.dockHeight + 36,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00FBEFF3), Color(0xF2FBEFF3)],
                ),
              ),
            ),
          ),
        ),
        PositionedDirectional(
          start: AppSpacing.screen,
          end: AppSpacing.screen,
          bottom: AppDims.dockGap,
          child: _AskPill(onTap: () => openAsk(context, state)),
        ),
      ],
    );
  }
}

class _Shortcut extends StatelessWidget {
  const _Shortcut({
    required this.icon,
    required this.label,
    required this.action,
    this.primary = false,
  });
  final Ix icon;
  final String label;
  final VoidCallback action;

  /// The day's main action: berry gradient disc, white icon.
  final bool primary;

  @override
  Widget build(BuildContext context) => Expanded(
    child: LumaPressable(
      onPressed: action,
      pressedScale: 0.94,
      semanticLabel: label,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: primary
                  ? const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFF8B3A62), Color(0xFF6A2045)],
                    )
                  : null,
              color: primary ? null : AppColors.surface,
              border: primary ? null : Border.all(color: AppColors.hairline),
              boxShadow: [
                BoxShadow(
                  color: primary
                      ? const Color(0x407A2E52)
                      : const Color(0x0F2E2530),
                  blurRadius: 16,
                  spreadRadius: -4,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: LumaIcon(
              icon,
              size: 24,
              color: primary ? AppColors.onStrongFill : AppColors.plum,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          // A gap between neighbours so long labels (fr, de) never touch.
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppText.caption.copyWith(
                color: AppColors.plum,
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _RingCenter extends StatelessWidget {
  const _RingCenter({required this.cycleDay, required this.phase});

  final int? cycleDay;
  final Phase? phase;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(l10nOf(context).todayRingDay, style: AppText.bodySmall),
      Text(
        cycleDay == null ? '?' : '$cycleDay',
        style: AppText.bigNumber.copyWith(fontSize: 52),
      ),
      if (phase != null)
        Text(
          phaseShortLabelL10n(l10nOf(context), phase!),
          style: AppText.labelSmall,
          textAlign: TextAlign.center,
        ),
    ],
  );
}

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------

class _Header extends StatelessWidget {
  const _Header({
    required this.name,
    this.avatar,
    required this.date,
    required this.onSettings,
    required this.onCalendar,
    required this.onBell,
    required this.greeting,
    this.unread = 0,
  });
  final String name;

  /// "Good evening, Sara" (Fraunces), under the date.
  final String greeting;
  final VoidCallback onBell;

  /// New notifications: a rose dot on the bell.
  final int unread;

  /// Profile picture chosen in Settings → Profile: a portrait
  /// (`avatar_N`) or a botanical illustration key.
  final String? avatar;
  final String date;
  final VoidCallback onSettings;
  final VoidCallback onCalendar;
  @override
  Widget build(BuildContext context) {
    final icons = _icons(context);
    // v5 (DESIGN.md 47): the date overline and the round buttons share the
    // top row; the greeting gets the full width under them, so long names
    // and languages stay on one or two lines. The avatar comes last.
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 4),
                  child: Text(
                    date.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.overline,
                  ),
                ),
              ),
              ...icons.skip(1),
              icons.first,
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4),
            child: Semantics(
              header: true,
              child: Text(greeting, style: AppText.editorial),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _icons(BuildContext context) => [
    IconButton(
      tooltip: l10nOf(context).todaySettingsTooltip,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 46, height: 46),
      onPressed: onSettings,
      icon: SizedBox.square(
        dimension: 42,
        child: LumaGlass(
          tier: LumaGlassTier.clear,
          borderRadius: AppRadii.pillBorder,
          child: Center(
            child: avatar != null && avatar!.startsWith('avatar_')
                ? ClipOval(
                    child: Image.asset(
                      profileAvatarAsset(avatar!)!,
                      width: 38,
                      height: 38,
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.medium,
                      excludeFromSemantics: true,
                    ),
                  )
                : avatar != null
                ? Image.asset(
                    profileAvatarAsset(avatar!) ??
                        'assets/illustrations/avatars/flower_rose.webp',
                    width: 28,
                    height: 28,
                    fit: BoxFit.contain,
                    excludeFromSemantics: true,
                  )
                : name.trim().isEmpty
                ? const LumaIcon(Ix.user, size: 20, color: AppColors.plum)
                : Text(
                    name.trim().characters.first.toUpperCase(),
                    style: AppText.label.copyWith(color: AppColors.primary),
                  ),
          ),
        ),
      ),
    ),
    Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          tooltip: l10nOf(context).ncBellNew(unread),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints.tightFor(width: 46, height: 46),
          onPressed: onBell,
          icon: SizedBox.square(
            dimension: 42,
            child: LumaGlass(
              tier: LumaGlassTier.clear,
              borderRadius: AppRadii.pillBorder,
              child: const Center(
                child: LumaIcon(
                  Ix.notification,
                  size: 20,
                  color: AppColors.plum,
                ),
              ),
            ),
          ),
        ),
        if (unread > 0)
          PositionedDirectional(
            top: 8,
            end: 8,
            child: IgnorePointer(
              child: Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFE07A98),
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
          ),
      ],
    ),
    IconButton(
      tooltip: l10nOf(context).todayOpenCalendar,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 46, height: 46),
      onPressed: onCalendar,
      icon: SizedBox.square(
        dimension: 42,
        child: LumaGlass(
          tier: LumaGlassTier.clear,
          borderRadius: AppRadii.pillBorder,
          child: Center(
            child: const LumaIcon(Ix.calendar, size: 20, color: AppColors.plum),
          ),
        ),
      ),
    ),
  ];
}

// ---------------------------------------------------------------------------
// Week strip
// ---------------------------------------------------------------------------

String? _dayTypeWords(AppLocalizations l, DayType t) => switch (t) {
  DayType.period => l.calSemLogged,
  DayType.predictedPeriod => l.calSemPredicted,
  DayType.fertile => l.calSemFertile,
  DayType.ovulation => l.calSemOvulation,
  DayType.none => null,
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
          Expanded(
            child: Builder(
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
                      showLumaToast(
                        context,
                        l10nOf(context).todayFutureSnack,
                        kind: ToastKind.info,
                      );
                      return;
                    }
                    showDaySheet(context, state, day);
                  },
                );
              },
            ),
          ),
      ],
    );
  }
}

/// Weekday over a circular date marker, with a dot for logged days.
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
    // Today is a filled wine disc (design/mockups/today_home.png); the
    // phase of today stays in the semantics label and the cycle card.
    final numberColor = isToday
        ? Colors.white
        : style?.onFill ?? AppColors.plum;
    final l = l10nOf(context);
    final label = [
      DateFormat.MMMMEEEEd().format(day),
      ?_dayTypeWords(l, type),
    ].join(l.calSemSeparator);
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: AppDims.weekCellWidth,
          height: 72,
          child: Column(
            children: [
              Text(
                DateFormat('EEEEE').format(day),
                style: AppText.caption.copyWith(
                  color: isToday ? AppColors.primary : AppColors.plumSoft,
                  fontWeight: isToday ? FontWeight.w700 : null,
                ),
              ),
              const SizedBox(height: 2),
              SizedBox(
                width: 36,
                height: 36,
                child: CustomPaint(
                  foregroundPainter: isToday || style?.dashedOutline == null
                      ? null
                      : _DashedPillPainter(style!.dashedOutline!),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isToday ? AppColors.primary : style?.fill,
                      boxShadow: isToday
                          ? const [
                              BoxShadow(
                                color: Color(0x407A2E52),
                                blurRadius: 10,
                                offset: Offset(0, 4),
                              ),
                            ]
                          : null,
                    ),
                    child: Text(
                      '${day.day}',
                      style: AppText.calendarDay.copyWith(color: numberColor),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 3),
              if (hasLog)
                const CircleAvatar(
                  radius: 2,
                  backgroundColor: AppColors.plumSoft,
                ),
            ],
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
    width: AppDims.homeDayDisc,
    height: AppDims.homeDayDisc,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: AppColors.surface,
      border: Border.all(color: AppColors.hairline),
      boxShadow: const [
        BoxShadow(
          color: Color(0x142E2530),
          blurRadius: 24,
          offset: Offset(0, 10),
        ),
      ],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          energyMode
              ? l10nOf(context).todayEnergyToday
              : l10nOf(context).todayRingDay,
          style: AppText.bodySmall,
        ),
        Text(cycleDay == null ? '?' : '$cycleDay', style: AppText.bigNumber),
        if (phase != null)
          Text(
            phaseLabelL10n(l10nOf(context), phase!),
            style: AppText.titleSmall,
            textAlign: TextAlign.center,
          ),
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
    final l = l10nOf(context);
    final f = DateFormat.MMMd();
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
                    label: l.todayFertileEst,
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
                    label: l.todayOvulationEst,
                    value: f.format(ovulation),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(l.todayEstimatesOnly, style: AppText.caption),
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
                const LumaIcon(Ix.chevronRight, color: AppColors.plumSoft),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _greeting(AppLocalizations l, DateTime now, String name) {
  final g = now.hour < 12
      ? l.tdGreetMorning
      : now.hour < 18
      ? l.tdGreetAfternoon
      : l.tdGreetEvening;
  final n = name.trim();
  return n.isEmpty ? g : l.tdGreetName(g, n);
}

// ---------------------------------------------------------------------------
// Petaly's note (DESIGN.md 40.1): the phase hint in Petaly's voice and the
// day's question, which opens Ask.
// ---------------------------------------------------------------------------

class _PetalyNote extends StatelessWidget {
  const _PetalyNote({
    required this.state,
    required this.today,
    required this.phase,
    required this.periodDay,
    this.cycleDay,
  });

  final AppState state;
  final DateTime today;
  final Phase? phase;
  final int? periodDay;

  /// Shown as the eyebrow ("Cycle day 6"); null keeps "Petaly's note".
  final int? cycleDay;

  @override
  Widget build(BuildContext context) {
    final l = l10nOf(context);
    final p = askPromptFor(l, state, today: today, periodDay: periodDay);
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // A Wrap: long phase names (other languages, large text) move
          // the badge to its own line instead of overflowing.
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const LumaIcon(
                    Ix('sparkle', style: IxStyle.bold),
                    size: 16,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    cycleDay != null && phase != null
                        ? l.tdCycleDay(cycleDay!)
                        : l.tdNoteTitle,
                    style: AppText.eyebrow,
                  ),
                ],
              ),
              // The phase track above already names the phase; the badge
              // only stays where there is no track (energy mode).
              if (phase != null && cycleDay == null) PhaseBadge(phase: phase!),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  phase != null ? phaseHintL10n(l, phase!) : p.text,
                  style: AppText.lead.copyWith(
                    color: AppColors.plum,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.tile),
                child: const LumaScene(
                  'today',
                  height: 120,
                  width: 96,
                  motion: ArtMotion.none,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          LumaButton.secondary(
            label: phase != null ? l.tdAskWhy : p.text,
            icon: Ix.message,
            onPressed: () => openAsk(context, state, p.question),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Today v4 pieces (DESIGN.md 41)
// ---------------------------------------------------------------------------

/// Four phases in a row, today's one lit: where she is in the cycle at a
/// glance. Informational, not a control.
class _PhaseTrack extends StatelessWidget {
  const _PhaseTrack({required this.phase});

  final Phase phase;

  static const _steps = [
    Phase.menstruation,
    Phase.follicular,
    Phase.ovulation,
    Phase.luteal,
  ];

  static String _name(AppLocalizations l, Phase p) => switch (p) {
    Phase.menstruation => l.tdPhPeriod,
    Phase.follicular => l.tdPhFollicular,
    Phase.fertile || Phase.ovulation => l.tdPhOvulation,
    Phase.luteal => l.tdPhLuteal,
  };

  @override
  Widget build(BuildContext context) {
    final l = l10nOf(context);
    final current = phase == Phase.fertile ? Phase.ovulation : phase;
    return Semantics(
      label: '${l.tdPhaseTrack}: ${_name(l, current)}',
      excludeSemantics: true,
      child: Row(
        children: [
          for (final (i, p) in _steps.indexed) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(
              child: Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    height: p == current ? 8 : 6,
                    decoration: BoxDecoration(
                      borderRadius: AppRadii.pillBorder,
                      color: AppPhase.of(
                        p,
                      ).fill.withValues(alpha: p == current ? 1 : 0.35),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _name(l, p),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.caption.copyWith(
                      color: p == current
                          ? AppColors.primary
                          : AppColors.plumSoft,
                      fontWeight: p == current ? FontWeight.w700 : null,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// "How do you feel today?": one tap logs a mood for today, a second tap
/// removes it. The day sheet keeps the full list.
class _FeelCard extends StatelessWidget {
  const _FeelCard({required this.state, required this.today});

  final AppState state;
  final DateTime today;

  static const _choices = [
    ('happy', Ix.emojiHappy),
    ('calm', Ix.emojiCalm),
    ('sad', Ix.emojiSad),
    ('anxious', Ix.emojiAnxious),
    ('irritable', Ix.emojiAngry),
  ];

  void _toggle(String key) {
    HapticFeedback.selectionClick();
    final log = state.logFor(today)?.copy() ?? DayLog();
    if (!log.moods.remove(key)) log.moods.add(key);
    state.saveLog(today, log);
  }

  @override
  Widget build(BuildContext context) {
    final l = l10nOf(context);
    final chosen = state.logFor(today)?.moods ?? const <String>{};
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.tdFeelTitle, style: AppText.titleSmall),
          // Under the title, so long titles (fr, de) keep the full width.
          if (chosen.isNotEmpty) ...[
            const SizedBox(height: 2),
            Row(
              children: [
                const LumaIcon(
                  Ix.checkCircle,
                  size: 14,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 4),
                Text(
                  l.tdFeelSaved,
                  style: AppText.caption.copyWith(color: AppColors.plumSoft),
                ),
              ],
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (key, icon) in _choices)
                Expanded(
                  child: _MoodChoice(
                    icon: icon,
                    label: moodLabel(l, key),
                    selected: chosen.contains(key),
                    onTap: () => _toggle(key),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MoodChoice extends StatelessWidget {
  const _MoodChoice({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final Ix icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    label: label,
    excludeSemantics: true,
    child: LumaPressable(
      onPressed: onTap,
      pressedScale: 0.92,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? AppColors.primary : AppColors.primarySoft,
            ),
            child: LumaIcon(
              icon,
              size: 30,
              color: selected ? AppColors.onStrongFill : AppColors.primary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppText.caption.copyWith(
              color: selected ? AppColors.primary : AppColors.plum,
              fontWeight: selected ? FontWeight.w700 : null,
            ),
          ),
        ],
      ),
    ),
  );
}

/// The floating "Ask Petaly anything" field above the tab bar.
class _AskPill extends StatelessWidget {
  const _AskPill({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = l10nOf(context);
    return Semantics(
      button: true,
      label: l.tdAskPill,
      excludeSemantics: true,
      child: LumaPressable(
        onPressed: onTap,
        pressedScale: 0.98,
        child: Container(
          height: AppDims.dockHeight,
          padding: const EdgeInsetsDirectional.fromSTEB(16, 6, 6, 6),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppRadii.pillBorder,
            border: Border.all(color: AppColors.hairline),
            boxShadow: AppShadows.float,
          ),
          child: Row(
            children: [
              const LumaIcon(
                Ix('sparkle', style: IxStyle.bold),
                size: 18,
                color: AppColors.primary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l.tdAskPill,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body.copyWith(color: AppColors.plumSoft),
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary,
                ),
                child: const LumaIcon(
                  Ix.arrowUp,
                  size: 18,
                  color: AppColors.onStrongFill,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
