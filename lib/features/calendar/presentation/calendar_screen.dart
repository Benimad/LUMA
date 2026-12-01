import 'package:phosphor_icons/phosphor_icons.dart';

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:cycle_app/features/day_log/presentation/day_sheet.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key, required this.state});

  final AppState state;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focused = DateTime.now();

  DateTime _selected = dateOnly(DateTime.now());
  bool _yearView = false;

  Widget _yearGrid(DateTime today) {
    final last = addDays(today, 365);
    final year = _focused.year;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              tooltip: 'Previous year',
              icon: const Icon(PhosphorIconsRegular.caretLeft),
              onPressed: year > 2020
                  ? () => setState(() => _focused = DateTime(year - 1))
                  : null,
            ),
            Text('$year', style: AppText.title),
            IconButton(
              tooltip: 'Next year',
              icon: const Icon(PhosphorIconsRegular.caretRight),
              onPressed: year < last.year
                  ? () => setState(() => _focused = DateTime(year + 1))
                  : null,
            ),
          ],
        ),
        GridView.count(
          crossAxisCount: 3,
          childAspectRatio: 1.65,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            for (int m = 1; m <= 12; m++)
              TextButton(
                onPressed: DateTime(year, m).isAfter(last)
                    ? null
                    : () => setState(() {
                        _focused = DateTime(year, m);
                        _yearView = false;
                      }),
                child: Text(DateFormat.MMM().format(DateTime(year, m))),
              ),
          ],
        ),
      ],
    );
  }

  Widget _summary(DateTime today) {
    final log = widget.state.logFor(_selected);
    final starts = widget.state.periodStarts.where(
      (s) => !s.isAfter(_selected),
    );
    final day = starts.isEmpty || widget.state.energyMode
        ? null
        : diffDays(_selected, starts.last) + 1;
    final entries = [
      if (widget.state.isPeriodStart(_selected)) 'Period started',
      if ((log?.flow ?? 0) > 0)
        'Flow: ${['', 'Light', 'Medium', 'Heavy'][log!.flow]}',
      if (log?.mood != null) moodLabel(log!.mood!),
      ...?log?.symptoms,
      if (log?.ovulationTest != null) 'Ovulation test: ${log!.ovulationTest}',
      if (log != null && log.note.isNotEmpty) log.note,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          DateFormat('MMMM d').format(_selected) +
              (day == null ? '' : ' \u00b7 Cycle day $day'),
          style: AppText.title,
        ),
        const SizedBox(height: 8),
        Text(
          entries.isEmpty
              ? 'No symptoms or activities logged.'
              : entries.join(' \u00b7 '),
          style: AppText.bodySmall,
        ),
        if (!_selected.isAfter(today))
          TextButton.icon(
            onPressed: () => showDaySheet(context, widget.state, _selected),
            icon: const Icon(PhosphorIconsRegular.plusCircle),
            label: Text(entries.isEmpty ? 'Log this day' : 'Edit this day'),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final today = dateOnly(DateTime.now());
    final noData = widget.state.periodStarts.isEmpty;
    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screen,
        AppSpacing.lg,
        AppSpacing.screen,
        AppDims.bottomReserve(context),
      ),
      children: [
        Row(
          children: [
            Expanded(child: Text('Calendar', style: AppText.headline)),
            TextButton(
              onPressed: () => setState(() {
                _focused = _selected = today;
                _yearView = false;
              }),
              child: const Text('Today'),
            ),
          ],
        ),
        Center(
          child: SegmentedButton<bool>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: false, label: Text('Month')),
              ButtonSegment(value: true, label: Text('Year')),
            ],
            selected: {_yearView},
            onSelectionChanged: (v) => setState(() => _yearView = v.first),
          ),
        ),
        if (noData && !widget.state.energyMode) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Log your last period to see predictions.',
            style: AppText.bodySmall,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () => pickPeriodStart(context, widget.state),
              child: const Text('Log period start'),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.sm),
        LumaCard(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_yearView)
                _yearGrid(today)
              else
                TableCalendar(
                  firstDay: DateTime(2020),
                  lastDay: addDays(today, 365),
                  focusedDay: _focused,
                  startingDayOfWeek: StartingDayOfWeek.monday,
                  availableCalendarFormats: const {
                    CalendarFormat.month: 'Month',
                  },
                  rowHeight: AppDims.dayCellHeight,
                  headerStyle: HeaderStyle(
                    titleCentered: true,
                    formatButtonVisible: false,
                    titleTextStyle: AppText.titleSmall,
                    titleTextFormatter: (d, locale) =>
                        DateFormat('MMMM yyyy', locale).format(d),
                    leftChevronIcon: const Icon(
                      PhosphorIconsRegular.caretLeft,
                      color: AppColors.plum,
                    ),
                    rightChevronIcon: const Icon(
                      PhosphorIconsRegular.caretRight,
                      color: AppColors.plum,
                    ),
                  ),
                  daysOfWeekStyle: DaysOfWeekStyle(
                    weekdayStyle: AppText.caption,
                    weekendStyle: AppText.caption,
                    dowTextFormatter: (d, locale) =>
                        DateFormat.E(locale).format(d).substring(0, 1),
                  ),
                  onPageChanged: (d) => _focused = d,
                  onDaySelected: (day, focused) {
                    setState(() {
                      _focused = focused;
                      _selected = dateOnly(day);
                    });
                    if (dateOnly(day).isAfter(today)) {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          const SnackBar(
                            content: Text('You can log today or earlier days.'),
                          ),
                        );
                      return;
                    }
                  },
                  selectedDayPredicate: (d) => isSameDay(d, _selected),
                  calendarBuilders: CalendarBuilders(
                    selectedBuilder: (c, day, _) => _DayCell(
                      type: widget.state.engine.typeOf(day),
                      day: day.day,
                      hasLog: widget.state.logFor(day) != null,
                      isToday: true,
                    ),
                    defaultBuilder: (c, day, _) => _DayCell(
                      type: widget.state.engine.typeOf(day),
                      day: day.day,
                      hasLog: widget.state.logFor(day) != null,
                    ),
                    todayBuilder: (c, day, _) => _DayCell(
                      type: widget.state.engine.typeOf(day),
                      day: day.day,
                      hasLog: widget.state.logFor(day) != null,
                      isToday: true,
                    ),
                    outsideBuilder: (c, day, _) => Opacity(
                      opacity: .35,
                      child: _DayCell(
                        type: widget.state.engine.typeOf(day),
                        day: day.day,
                        hasLog: widget.state.logFor(day) != null,
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: AppSpacing.md),
              const Divider(),
              const SizedBox(height: AppSpacing.sm),
              if (!widget.state.energyMode && !_yearView)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _LegendRow(type: DayType.period, label: 'Period'),
                      _LegendRow(
                        type: DayType.predictedPeriod,
                        label: 'Predicted period',
                      ),
                      _LegendRow(
                        type: DayType.fertile,
                        label: 'Fertile window (estimate)',
                      ),
                      _LegendRow(
                        type: DayType.ovulation,
                        label: 'Ovulation (estimate)',
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (!_yearView) _summary(today),
        Text(
          "Tap a day to edit it. Future days can't be logged yet.",
          style: AppText.caption,
        ),
      ],
    );
  }
}

/// One calendar day. Styles follow DESIGN.md section 2 and 8.3: logged period
/// solid, predicted period dashed outline on a tint, fertile tint, ovulation
/// solid. Today gets a 2px plum ring outside the fill.
class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.type,
    required this.day,
    this.hasLog = false,
    this.isToday = false,
    this.size = AppDims.dayCellMaxWidth,
  });

  final DayType type;
  final int day;
  final bool hasLog;
  final bool isToday;
  final double size;

  @override
  Widget build(BuildContext context) {
    final style = _styleFor(type);
    final textColor = style?.onFill ?? AppColors.plum;
    return LayoutBuilder(
      builder: (context, c) {
        // The card is narrower than 7 x 44, so shrink to the cell if needed.
        final d = math.min(size, math.min(c.maxWidth, c.maxHeight));
        return Center(child: _circle(d, style, textColor));
      },
    );
  }

  Widget _circle(double d, _CellStyle? style, Color textColor) {
    return Container(
      width: d,
      height: d,
      padding: const EdgeInsets.all(3),
      decoration: isToday
          ? BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.plum, width: 2),
            )
          : null,
      child: CustomPaint(
        painter: style?.dashedOutline == null
            ? null
            : _DashedCirclePainter(style!.dashedOutline!),
        child: Container(
          decoration: BoxDecoration(shape: BoxShape.circle, color: style?.fill),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$day',
                style: AppText.calendarDay.copyWith(color: textColor),
              ),
              if (hasLog) ...[
                const SizedBox(height: 2),
                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: textColor,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Fill, on-fill text and optional dashed outline for a calendar day type.
typedef _CellStyle = ({Color fill, Color onFill, Color? dashedOutline});

_CellStyle? _styleFor(DayType t) => switch (t) {
  DayType.period => (
    fill: AppColors.phaseMenstruation,
    onFill: AppColors.onStrongFill,
    dashedOutline: null,
  ),
  DayType.predictedPeriod => (
    fill: AppColors.phasePredicted,
    onFill: AppColors.onPastelFill,
    dashedOutline: AppColors.phaseMenstruation,
  ),
  DayType.fertile => (
    fill: AppColors.phaseFertile,
    onFill: AppColors.onPastelFill,
    dashedOutline: null,
  ),
  DayType.ovulation => (
    fill: AppColors.phaseOvulation,
    onFill: AppColors.onStrongFill,
    dashedOutline: null,
  ),
  DayType.none => null,
};

class _DashedCirclePainter extends CustomPainter {
  const _DashedCirclePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const dashes = 12;
    const sweep = 2 * math.pi / dashes;
    final rect = (Offset.zero & size).deflate(0.75);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (var i = 0; i < dashes; i++) {
      canvas.drawArc(rect, i * sweep, sweep * 0.6, false, paint);
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter old) => old.color != color;
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({required this.type, required this.label});

  final DayType type;
  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
    child: Row(
      children: [
        SizedBox(
          width: 28,
          height: 28,
          child: _DayCell(type: type, day: 8, size: 28),
        ),
        const SizedBox(width: AppSpacing.md),
        Text(label, style: AppText.caption.copyWith(color: AppColors.plum)),
      ],
    ),
  );
}
