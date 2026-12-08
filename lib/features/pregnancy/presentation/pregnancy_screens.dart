// Pregnancy mode (DESIGN.md 28): Flo's week-by-week logic in Petaly's look.
// Today shows a progress disc (week + day, the baby's size as a fruit, the
// 40-week ring); a wheel sets the week (or a due date); the week page has
// the size, "your baby", "your body", a tip, when to call for help, and a
// strip to browse every week.

import 'dart:math' as math;

import 'package:flutter/cupertino.dart'
    show CupertinoPageRoute, CupertinoPicker;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/pregnancy.dart';
import 'package:cycle_app/features/messages/presentation/ask_screen.dart';
import 'package:cycle_app/features/pregnancy/presentation/pregnancy_copy.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

String _num(num v) => NumberFormat('0.#').format(v);

/// Opens the week page for [week] (completed weeks).
void openPregnancyWeek(BuildContext context, AppState state, int week) {
  Navigator.of(context).push(
    CupertinoPageRoute<void>(
      builder: (_) => PregnancyWeekScreen(state: state, initialWeek: week),
    ),
  );
}

/// The wheel: "Select your pregnancy week" (or a due date instead).
Future<void> showPregnancyWeekPicker(BuildContext context, AppState state) {
  final today = dateOnly(DateTime.now());
  final due = state.dueDate;
  var week = due == null
      ? 6
      : PregnancyProgress.fromDue(due, today).week.clamp(1, 42);
  return g.showGlassSheet<void>(
    context: context,
    builder: (c) {
      final l = c.l10n;
      return Material(
        type: MaterialType.transparency,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 6, 22, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l.pgPickWeek,
                  textAlign: TextAlign.center,
                  style: AppText.hero.copyWith(fontSize: 22),
                ),
                const SizedBox(height: 6),
                Text(
                  l.pgPickWeekHint,
                  textAlign: TextAlign.center,
                  style: AppText.bodySmall.copyWith(color: settingsBodyColor),
                ),
                SizedBox(
                  height: 190,
                  child: CupertinoPicker(
                    itemExtent: 44,
                    scrollController: FixedExtentScrollController(
                      initialItem: week - 1,
                    ),
                    selectionOverlay: Container(
                      decoration: BoxDecoration(
                        color: settingsRoseSoft.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onSelectedItemChanged: (i) {
                      HapticFeedback.selectionClick();
                      week = i + 1;
                    },
                    children: [
                      for (var w = 1; w <= 42; w++)
                        Center(
                          child: Text(
                            l.pgWeek(w),
                            style: AppText.title.copyWith(
                              color: settingsTitleColor,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                LumaButton(
                  label: l.pgSave,
                  arrow: false,
                  onPressed: () async {
                    await state.updateDueDate(dueFromWeek(week, today));
                    if (c.mounted) Navigator.of(c).pop();
                  },
                ),
                const SizedBox(height: 4),
                LumaButton.text(
                  label: l.pgUseDueDate,
                  onPressed: () async {
                    final last = addDays(today, pregnancyDays);
                    final initial = due != null && !due.isBefore(today)
                        ? (due.isAfter(last) ? last : due)
                        : addDays(today, 200);
                    final chosen = await showDatePicker(
                      context: c,
                      firstDate: addDays(today, -14),
                      lastDate: last,
                      initialDate: initial,
                      helpText: l.todayPregDueHelp,
                    );
                    if (chosen == null) return;
                    await state.updateDueDate(chosen);
                    if (c.mounted) Navigator.of(c).pop();
                  },
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// The pregnancy hero on Today.
class PregnancyToday extends StatelessWidget {
  const PregnancyToday({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final today = dateOnly(DateTime.now());
    final due = state.dueDate;
    if (due == null) {
      return _Empty(onAdd: () => showPregnancyWeekPicker(context, state));
    }
    final p = PregnancyProgress.fromDue(due, today);
    if (p.week > 42) {
      return LumaCard(
        child: Column(
          children: [
            const LumaScene('pregnancy', height: 170, width: 220),
            const SizedBox(height: 4),
            Text(l.pgPast, textAlign: TextAlign.center, style: AppText.body),
            const SizedBox(height: 10),
            LumaButton.text(
              label: l.pgChange,
              onPressed: () => showPregnancyWeekPicker(context, state),
            ),
          ],
        ),
      );
    }
    final size = babySize(p.week);
    final daysLeft = math.max(0, p.daysLeft(today));
    return Column(
      children: [
        Semantics(
          button: true,
          label:
              '${l.pgWeekDay(p.week, p.dayOfWeek)}. '
              '${trimesterName(l, p.trimester)}. '
              '${l.pgSizeOf(fruitName(l, size.fruit))}',
          excludeSemantics: true,
          child: LumaPressable(
            pressedScale: 0.97,
            onPressed: () => openPregnancyWeek(context, state, p.week),
            child: PregnancyDisc(
              fraction: p.fraction,
              emoji: size.emoji,
              title: l.pgWeekDay(p.week, p.dayOfWeek),
              subtitle: trimesterName(l, p.trimester),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          l.pgSizeOf(fruitName(l, size.fruit)),
          textAlign: TextAlign.center,
          style: AppText.hero.copyWith(fontSize: 22, height: 28 / 22),
        ),
        const SizedBox(height: 4),
        Text(
          sizeLine(l, size, _num),
          textAlign: TextAlign.center,
          style: AppText.bodySmall.copyWith(color: settingsBodyColor),
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            _Pill(
              icon: PhosphorIconsRegular.hourglass,
              text: l.pgDaysToGo(daysLeft),
            ),
            _Pill(
              icon: PhosphorIconsRegular.calendarHeart,
              text: l.pgDue(DateFormat.yMMMd().format(due)),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        LumaButton(
          label: l.pgDetails,
          arrow: false,
          icon: PhosphorIconsRegular.baby,
          onPressed: () => openPregnancyWeek(context, state, p.week),
        ),
        LumaButton.text(
          label: l.pgChange,
          onPressed: () => showPregnancyWeekPicker(context, state),
        ),
      ],
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return LumaCard(
      highlighted: true,
      child: Column(
        children: [
          const LumaScene('pregnancy', height: 190, width: 240),
          const SizedBox(height: 4),
          Text(
            l.pgEmptyTitle,
            textAlign: TextAlign.center,
            style: AppText.hero.copyWith(fontSize: 22),
          ),
          const SizedBox(height: 6),
          Text(
            l.pgEmptyBody,
            textAlign: TextAlign.center,
            style: AppText.body.copyWith(color: settingsBodyColor),
          ),
          const SizedBox(height: 16),
          LumaButton(label: l.pgAdd, arrow: false, onPressed: onAdd),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
    decoration: lumaFrost(radius: 999),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: AppColors.primary),
        const SizedBox(width: 6),
        Text(
          text,
          style: AppText.labelSmall.copyWith(color: settingsTitleColor),
        ),
      ],
    ),
  );
}

/// A white → blush disc with the fruit, the week and a 40-week ring.
class PregnancyDisc extends StatelessWidget {
  const PregnancyDisc({
    super.key,
    required this.fraction,
    required this.emoji,
    required this.title,
    required this.subtitle,
    this.size = 248,
  });

  final double fraction;
  final String emoji;
  final String title;
  final String subtitle;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: fraction),
        duration: MediaQuery.of(context).disableAnimations
            ? Duration.zero
            : const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (context, v, child) =>
            CustomPaint(painter: _RingPainter(v), child: child),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [Colors.white, Color(0xFFFBE3EA)],
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0x267A2E52),
                  blurRadius: 30,
                  offset: Offset(0, 14),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(emoji, style: TextStyle(fontSize: size * 0.24)),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: AppText.hero.copyWith(
                      fontSize: 22,
                      height: 26 / 22,
                      color: settingsTitleColor,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppText.caption.copyWith(color: settingsBodyColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.value);

  final double value;

  @override
  void paint(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(5, 5, size.width - 10, size.height - 10);
    canvas.drawArc(
      r,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..color = settingsRoseSoft,
    );
    if (value <= 0) return;
    canvas.drawArc(
      r,
      -math.pi / 2,
      math.pi * 2 * value,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8
        ..strokeCap = StrokeCap.round
        ..shader = const SweepGradient(
          colors: [settingsRose, AppColors.primary, settingsRose],
        ).createShader(r),
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.value != value;
}

/// One week of the pregnancy, with a strip to browse the others.
class PregnancyWeekScreen extends StatefulWidget {
  const PregnancyWeekScreen({
    super.key,
    required this.state,
    required this.initialWeek,
  });

  final AppState state;
  final int initialWeek;

  @override
  State<PregnancyWeekScreen> createState() => _PregnancyWeekScreenState();
}

class _PregnancyWeekScreenState extends State<PregnancyWeekScreen> {
  static const _first = 4;
  static const _last = 42;
  static const _chip = 56.0;
  late int _week = widget.initialWeek.clamp(_first, _last);
  late final _strip = ScrollController(
    initialScrollOffset: math.max(0, (_week - _first - 2) * _chip),
  );

  @override
  void dispose() {
    _strip.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final size = babySize(_week);
    final copy = weekCopy(l, _week);
    final current = widget.initialWeek.clamp(_first, _last);
    return SettingsPage(
      title: l.pgWeek(_week),
      subtitle: trimesterName(
        l,
        _week < 14
            ? 1
            : _week < 28
            ? 2
            : 3,
      ),
      children: [
        SizedBox(
          height: 48,
          child: ListView.builder(
            controller: _strip,
            scrollDirection: Axis.horizontal,
            itemCount: _last - _first + 1,
            itemExtent: _chip,
            itemBuilder: (context, i) {
              final w = _first + i;
              final selected = w == _week;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Semantics(
                  button: true,
                  selected: selected,
                  label: l.pgWeek(w),
                  excludeSemantics: true,
                  child: LumaPressable(
                    onPressed: () {
                      HapticFeedback.selectionClick();
                      setState(() => _week = w);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: selected ? AppColors.primary : Colors.white,
                        border: Border.all(
                          color: w == current && !selected
                              ? AppColors.primary
                              : const Color(0xFFEBD3DC),
                          width: w == current && !selected ? 2 : 1,
                        ),
                      ),
                      child: Text(
                        '$w',
                        style: AppText.label.copyWith(
                          color: selected ? Colors.white : settingsTitleColor,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(20),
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
          child: Row(
            children: [
              Text(size.emoji, style: const TextStyle(fontSize: 64)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.pgSizeOf(fruitName(l, size.fruit)),
                      style: AppText.title.copyWith(color: settingsTitleColor),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      sizeLine(l, size, _num),
                      style: AppText.bodySmall.copyWith(
                        color: settingsBodyColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _Section(icon: 'baby', title: l.pgYourBaby, body: copy.baby),
        _Section(icon: 'blossom', title: l.pgYourBody, body: copy.body),
        _Section(icon: 'sparkles', title: l.pgTip, body: copy.tip),
        Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.error.withValues(alpha: 0.18)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                PhosphorIconsFill.phoneCall,
                size: 22,
                color: AppColors.error,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.pgWarnTitle,
                      style: AppText.label.copyWith(color: AppColors.error),
                    ),
                    const SizedBox(height: 4),
                    Text(l.pgWarn, style: AppText.bodySmall),
                  ],
                ),
              ),
            ],
          ),
        ),
        LumaButton(
          label: l.askTitle,
          arrow: false,
          icon: PhosphorIconsRegular.sparkle,
          onPressed: () => Navigator.of(context).push(
            CupertinoPageRoute<void>(
              builder: (_) => AskScreen(
                state: widget.state,
                initialQuestion: l.pgAskQ(_week),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.icon, required this.title, required this.body});

  final String icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: lumaFrost(radius: 22),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: settingsRoseSoft,
          ),
          child: LumaEmoji(icon, size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppText.label.copyWith(color: settingsTitleColor),
              ),
              const SizedBox(height: 4),
              Text(body, style: AppText.body.copyWith(color: AppColors.plum)),
            ],
          ),
        ),
      ],
    ),
  );
}
