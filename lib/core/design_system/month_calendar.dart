import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/design_system/controls.dart';
import 'package:cycle_app/core/design_system/core_l10n.dart';
import 'package:cycle_app/core/design_system/pressable.dart';

/// A one-month date picker in the Petaly style: Monday first, round 40px days,
/// today ringed, days outside [firstDate]..[lastDate] faded and disabled.
///
/// When [rangeLength] > 1, the days after the selected one are tinted blush,
/// so picking a period start also previews the period.
/// Each day has the key `ValueKey('day-yyyy-mm-dd')`.
class LumaMonthCalendar extends StatefulWidget {
  const LumaMonthCalendar({
    super.key,
    required this.firstDate,
    required this.lastDate,
    required this.selected,
    required this.onSelected,
    this.rangeLength = 1,
  });

  final DateTime firstDate;
  final DateTime lastDate;
  final DateTime? selected;
  final ValueChanged<DateTime> onSelected;
  final int rangeLength;

  @override
  State<LumaMonthCalendar> createState() => _LumaMonthCalendarState();
}

class _LumaMonthCalendarState extends State<LumaMonthCalendar> {
  late DateTime _month;
  int _direction = 1;

  @override
  void initState() {
    super.initState();
    final today = dateOnly(DateTime.now());
    final anchor =
        widget.selected ??
        (today.isAfter(widget.lastDate) ? widget.lastDate : today);
    _month = DateTime(anchor.year, anchor.month);
  }

  bool get _canBack => DateTime(
    _month.year,
    _month.month,
  ).isAfter(DateTime(widget.firstDate.year, widget.firstDate.month));

  bool get _canForward => DateTime(
    _month.year,
    _month.month,
  ).isBefore(DateTime(widget.lastDate.year, widget.lastDate.month));

  void _go(int delta) => setState(() {
    _direction = delta;
    _month = DateTime(_month.year, _month.month + delta);
  });

  @override
  Widget build(BuildContext context) {
    final l = coreL10n(context);
    final rtl = isRtl(context);
    // Narrow weekday names in the app language, Monday first
    // (2024-01-01 was a Monday).
    final narrow = DateFormat('EEEEE');
    final weekdays = [
      for (var i = 0; i < 7; i++) narrow.format(DateTime(2024, 1, 1 + i)),
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  DateFormat.yMMMM().format(_month),
                  style: AppText.titleSmall,
                ),
              ),
            ),
            LumaIconButton(
              icon: PhosphorIconsRegular.caretLeft,
              semanticLabel: l.corePrevMonth,
              onPressed: _canBack ? () => _go(-1) : null,
            ),
            const SizedBox(width: AppSpacing.sm),
            LumaIconButton(
              icon: PhosphorIconsRegular.caretRight,
              semanticLabel: l.coreNextMonth,
              onPressed: _canForward ? () => _go(1) : null,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        ExcludeSemantics(
          child: Row(
            children: [
              for (final d in weekdays)
                Expanded(
                  child: Text(
                    d,
                    textAlign: TextAlign.center,
                    style: AppText.caption,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 260),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween(
                begin: Offset(0.06 * _direction * (rtl ? -1 : 1), 0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          ),
          layoutBuilder: (current, previous) =>
              Stack(alignment: Alignment.topCenter, children: [?current]),
          child: _MonthGrid(
            key: ValueKey(_month),
            month: _month,
            firstDate: dateOnly(widget.firstDate),
            lastDate: dateOnly(widget.lastDate),
            selected: widget.selected == null
                ? null
                : dateOnly(widget.selected!),
            rangeLength: widget.rangeLength,
            onSelected: widget.onSelected,
          ),
        ),
      ],
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    super.key,
    required this.month,
    required this.firstDate,
    required this.lastDate,
    required this.selected,
    required this.rangeLength,
    required this.onSelected,
  });

  final DateTime month;
  final DateTime firstDate;
  final DateTime lastDate;
  final DateTime? selected;
  final int rangeLength;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final today = dateOnly(DateTime.now());
    final first = DateTime(month.year, month.month);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final lead = first.weekday - 1; // Monday first
    final cells = lead + daysInMonth;
    final rows = (cells / 7).ceil();
    final label = DateFormat.yMMMMEEEEd();

    return Column(
      children: [
        for (var r = 0; r < rows; r++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              children: [
                for (var c = 0; c < 7; c++)
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        final n = r * 7 + c - lead + 1;
                        if (n < 1 || n > daysInMonth) {
                          return const SizedBox(height: 40);
                        }
                        final day = DateTime(month.year, month.month, n);
                        final enabled =
                            !day.isBefore(firstDate) && !day.isAfter(lastDate);
                        final offset = selected == null
                            ? -1
                            : diffDays(day, selected!);
                        final isSelected = offset == 0;
                        final inRange = offset > 0 && offset < rangeLength;
                        return _DayCell(
                          key: ValueKey('day-${dateKey(day)}'),
                          day: n,
                          semanticLabel: label.format(day),
                          enabled: enabled,
                          selected: isSelected,
                          inRange: inRange,
                          today: diffDays(day, today) == 0,
                          onTap: () {
                            HapticFeedback.selectionClick();
                            onSelected(day);
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    super.key,
    required this.day,
    required this.semanticLabel,
    required this.enabled,
    required this.selected,
    required this.inRange,
    required this.today,
    required this.onTap,
  });

  final int day;
  final String semanticLabel;
  final bool enabled;
  final bool selected;
  final bool inRange;
  final bool today;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fill = selected
        ? AppColors.primary
        : inRange
        ? AppColors.phasePredicted
        : const Color(0x00000000);
    final fg = selected ? AppColors.onStrongFill : AppColors.plum;
    return Semantics(
      selected: selected,
      child: LumaPressable(
        onPressed: enabled ? onTap : null,
        pressedScale: 0.9,
        semanticLabel: semanticLabel,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: fill,
              shape: BoxShape.circle,
              border: today && !selected
                  ? Border.all(color: AppColors.plum, width: 1.5)
                  : null,
            ),
            child: Text(
              '$day',
              style: AppText.calendarDay.copyWith(
                color: enabled ? fg : AppColors.plum.withValues(alpha: 0.3),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
