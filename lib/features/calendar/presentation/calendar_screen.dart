import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show DateFormat, toBeginningOfSentenceCase;
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:table_calendar/table_calendar.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:cycle_app/core/theme/phase_copy.dart';
import 'package:cycle_app/domain/entities/day_log.dart' hide moodLabel;
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/day_log/presentation/day_sheet.dart';
import 'package:cycle_app/features/today/presentation/widgets/next_period_card.dart'
    show confidenceLabel, periodRange;
import 'package:cycle_app/l10n/l10n.dart'
    show AppLocalizations, flowLabel, moodLabel, symptomLabel, testLabel;

// Calendar v2 (DESIGN.md 19). Ranges are continuous capsules, ovulation a
// lilac disc, today a wine ring, the chosen day a wine disc. Shapes differ
// per type, so nothing relies on colour alone.

const _wine = AppColors.primary;
const _title = Color(0xFF5A1F3D);
const _body = Color(0xFF654A5A);
const _rose = Color(0xFFE07A98);
const _roseSoft = Color(0xFFF9DCE5);
const _lilac = Color(0xFFEDE3F7);
const _iris = Color(0xFF8E6BB8);

/// What a day shows, in drawing order of importance.
enum _Band { period, predicted, possible, fertile, ovulation, none }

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
  Set<DateTime>? _periodDraft;
  bool _savingPeriod = false;

  void _editPeriod() => setState(() {
    _periodDraft = Set.of(_s.periodDays);
    _yearView = false;
    final today = dateOnly(DateTime.now());
    if (_focused.isAfter(today)) _focused = today;
  });

  Future<void> _savePeriod() async {
    setState(() => _savingPeriod = true);
    try {
      await _s.replacePeriodDays(_periodDraft!);
      if (!mounted) return;
      setState(() => _periodDraft = null);
      showLumaToast(context, l10nOf(context).calPredictionsUpdated);
    } catch (_) {
      if (mounted) {
        showLumaToast(
          context,
          l10nOf(context).calSaveError,
          kind: ToastKind.error,
        );
      }
    } finally {
      if (mounted) setState(() => _savingPeriod = false);
    }
  }

  AppState get _s => widget.state;

  AppLocalizations get _l => l10nOf(context);

  // Phosphor icons mirror themselves in RTL (matchTextDirection).
  static const _prevIcon = PhosphorIconsRegular.caretLeft;
  static const _nextIcon = PhosphorIconsRegular.caretRight;

  _Band _band(CycleEngine e, PeriodWindow? w, DateTime day) {
    if (_s.energyMode) {
      // No estimates in energy mode: only what was logged.
      final logged =
          e.typeOf(day) == DayType.period || (_s.logFor(day)?.flow ?? 0) > 0;
      return logged ? _Band.period : _Band.none;
    }
    final t = e.typeOf(day);
    final band = switch (t) {
      DayType.period => _Band.period,
      DayType.predictedPeriod => _Band.predicted,
      DayType.ovulation => _Band.ovulation,
      DayType.fertile => _Band.fertile,
      DayType.none => _Band.none,
    };
    // A wide window (cycles vary): mark the other days it may start.
    if (band == _Band.none &&
        w != null &&
        w.confidence.index <= Confidence.low.index &&
        w.contains(day) &&
        day.isAfter(dateOnly(DateTime.now()))) {
      return _Band.possible;
    }
    return band;
  }

  void _select(DateTime day, DateTime focused) {
    if (_savingPeriod) return;
    if (_periodDraft != null) {
      day = dateOnly(day);
      if (day.isAfter(dateOnly(DateTime.now()))) return;
      HapticFeedback.selectionClick();
      setState(() {
        _focused = focused;
        if (!_periodDraft!.remove(day)) _periodDraft!.add(day);
      });
      return;
    }
    HapticFeedback.selectionClick();
    setState(() {
      _focused = focused;
      _selected = dateOnly(day);
    });
  }

  // Header ---------------------------------------------------------------

  static String _phaseName(AppLocalizations l, Phase p) => switch (p) {
    Phase.menstruation => l.tdPhPeriod,
    Phase.follicular => l.tdPhFollicular,
    Phase.fertile || Phase.ovulation => l.tdPhOvulation,
    Phase.luteal => l.tdPhLuteal,
  };

  /// Calendar v3 header (DESIGN.md 42): eyebrow + Fraunces title on the
  /// start side, Month / Year on the end side.
  Widget _header(DateTime today) {
    final l = _l;
    final starts = _s.periodStarts.where((d) => !d.isAfter(today));
    final cd =
        starts.isEmpty || _s.energyMode || _s.goal == 'Follow my pregnancy'
        ? null
        : diffDays(today, starts.last) + 1;
    final phase = cd == null ? null : _s.engine.phase(today);
    final eyebrow = [
      if (cd != null) l.calCycleDay(cd),
      if (phase != null) _phaseName(l, phase),
    ].join(' · ');
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (eyebrow.isNotEmpty)
                Text(
                  eyebrow,
                  style: AppText.label.copyWith(color: AppColors.plumSoft),
                ),
              Semantics(
                header: true,
                child: Text(l.shellCalendar, style: AppText.editorial),
              ),
            ],
          ),
        ),
        if (_periodDraft == null) ...[
          const SizedBox(width: 12),
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: _segmented(),
          ),
        ],
      ],
    );
  }

  Widget _segmented() {
    Widget seg(String label, bool year) {
      final on = _yearView == year;
      return Expanded(
        child: Semantics(
          button: true,
          selected: on,
          label: label,
          excludeSemantics: true,
          child: LumaPressable(
            pressedScale: 0.96,
            onPressed: () {
              HapticFeedback.selectionClick();
              setState(() => _yearView = year);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              height: 32,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: on ? Colors.white : const Color(0x00FFFFFF),
                borderRadius: BorderRadius.circular(10),
                boxShadow: on
                    ? const [BoxShadow(color: Color(0x1A7A2E52), blurRadius: 8)]
                    : null,
              ),
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.labelSmall.copyWith(
                  color: _title,
                  fontWeight: on ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      width: 148,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: _roseSoft,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(children: [seg(_l.calMonth, false), seg(_l.calYear, true)]),
    );
  }

  /// Month name in Fraunces, year lighter; "Today" when away, then the
  /// round previous / next buttons (Amie, Joi).
  Widget _monthHeader() {
    final today = dateOnly(DateTime.now());
    final month = toBeginningOfSentenceCase(DateFormat.MMMM().format(_focused));
    final year = DateFormat.y().format(_focused);
    final away =
        _periodDraft == null &&
        (_focused.year != today.year ||
            _focused.month != today.month ||
            _selected != today);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 0, 0, 10),
      child: Row(
        children: [
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: Text.rich(
                key: ValueKey('$month $year'),
                TextSpan(
                  children: [
                    TextSpan(text: month),
                    TextSpan(
                      text: ' $year',
                      style: const TextStyle(color: AppColors.plumSoft),
                    ),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.editorialSmall,
              ),
            ),
          ),
          if (away)
            LumaPressable(
              semanticLabel: _l.calGoToday,
              onPressed: () => setState(() {
                HapticFeedback.selectionClick();
                _focused = _selected = today;
              }),
              child: Container(
                constraints: const BoxConstraints(minHeight: 44),
                alignment: Alignment.center,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: const BoxDecoration(
                    color: _roseSoft,
                    borderRadius: AppRadii.pillBorder,
                  ),
                  child: Text(
                    _l.commonToday,
                    style: AppText.labelSmall.copyWith(
                      color: _wine,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          _RoundNav(
            icon: _prevIcon,
            semanticLabel: _l.calPrevMonth,
            onPressed: _focused.year == 2020 && _focused.month == 1
                ? null
                : () => setState(
                    () =>
                        _focused = DateTime(_focused.year, _focused.month - 1),
                  ),
          ),
          _RoundNav(
            icon: _nextIcon,
            semanticLabel: _l.calNextMonth,
            onPressed:
                DateTime(_focused.year, _focused.month + 1).isAfter(
                  _periodDraft != null
                      ? dateOnly(DateTime.now())
                      : addDays(dateOnly(DateTime.now()), 365),
                )
                ? null
                : () => setState(
                    () =>
                        _focused = DateTime(_focused.year, _focused.month + 1),
                  ),
          ),
        ],
      ),
    );
  }

  // Month grid -------------------------------------------------------------

  Widget _month(DateTime today) {
    final e = _s.engine;
    final w = _s.goal == 'Follow my pregnancy' ? null : e.nextWindow;
    Widget cell(DateTime day, {bool outside = false}) {
      if (_periodDraft != null) {
        final checked = _periodDraft!.contains(dateOnly(day));
        final future = dateOnly(day).isAfter(today);
        return Semantics(
          key: ValueKey('period-edit-${dateKey(day)}'),
          label: [
            DateFormat.yMMMMEEEEd().format(day),
            if (future) _l.calSemUnavailable,
          ].join(_l.calSemSeparator),
          checked: checked,
          enabled: !future && !_savingPeriod,
          button: true,
          excludeSemantics: true,
          child: Opacity(
            opacity: future || outside ? 0.35 : 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${day.day}',
                  style: AppText.label.copyWith(
                    color: _title,
                    fontWeight: isSameDay(day, today)
                        ? FontWeight.w700
                        : FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: checked ? _rose : null,
                    border: Border.all(
                      color: checked
                          ? _rose
                          : (isSameDay(day, today)
                                ? _wine
                                : const Color(0xFFB69BA8)),
                      width: isSameDay(day, today) ? 2 : 1,
                    ),
                  ),
                  child: checked
                      ? const Icon(
                          PhosphorIconsBold.check,
                          color: Colors.white,
                          size: 12,
                        )
                      : null,
                ),
              ],
            ),
          ),
        );
      }
      final band = _band(e, w, day);
      // Monday first. Capsules join within a week row only; in RTL the row
      // is mirrored, which the painter handles (start/end, not left/right).
      final col = day.weekday - 1;
      final prev = col == 0 ? _Band.none : _band(e, w, addDays(day, -1));
      final next = col == 6 ? _Band.none : _band(e, w, addDays(day, 1));
      bool joins(_Band a, _Band b) =>
          a == b ||
          (a == _Band.fertile && b == _Band.ovulation) ||
          (a == _Band.ovulation && b == _Band.fertile);
      return _DayCell(
        day: day,
        band: band,
        joinStart: band != _Band.none && joins(band, prev),
        joinEnd: band != _Band.none && joins(band, next),
        isToday: isSameDay(day, today),
        isSelected: isSameDay(day, _selected),
        hasLog: _s.logFor(day) != null,
        outside: outside,
      );
    }

    return TableCalendar(
      firstDay: DateTime(2020),
      lastDay: addDays(today, 365),
      enabledDayPredicate: (day) =>
          _periodDraft == null || !dateOnly(day).isAfter(today),
      focusedDay: _focused,
      startingDayOfWeek: StartingDayOfWeek.monday,
      availableCalendarFormats: const {CalendarFormat.month: 'Month'},
      headerVisible: false,
      rowHeight: 52,
      daysOfWeekHeight: 28,
      daysOfWeekStyle: DaysOfWeekStyle(
        weekdayStyle: AppText.caption.copyWith(
          color: _body,
          fontWeight: FontWeight.w600,
        ),
        weekendStyle: AppText.caption.copyWith(
          color: _body,
          fontWeight: FontWeight.w600,
        ),
        // The locale's narrow weekday (M, L, ن…), never a cut-off word.
        dowTextFormatter: (d, _) => DateFormat('EEEEE').format(d),
      ),
      calendarStyle: const CalendarStyle(cellMargin: EdgeInsets.zero),
      onPageChanged: (d) => setState(() => _focused = d),
      onDaySelected: _select,
      selectedDayPredicate: (d) => isSameDay(d, _selected),
      calendarBuilders: CalendarBuilders(
        defaultBuilder: (c, day, _) => cell(day),
        todayBuilder: (c, day, _) => cell(day),
        selectedBuilder: (c, day, _) => cell(day),
        outsideBuilder: (c, day, _) => cell(day, outside: true),
        disabledBuilder: (c, day, _) => cell(day, outside: true),
      ),
    );
  }

  // Year grid ----------------------------------------------------------------

  Widget _yearGrid(DateTime today) {
    final last = addDays(today, 365);
    final year = _focused.year;
    final e = _s.engine;
    bool hasPeriod(int m) {
      final first = DateTime(year, m);
      for (var d = first; d.month == m; d = addDays(d, 1)) {
        if (e.typeOf(d) == DayType.period) return true;
      }
      return false;
    }

    return Column(
      children: [
        Row(
          children: [
            Tooltip(
              message: _l.calPrevYear,
              child: LumaIconButton(
                icon: _prevIcon,
                semanticLabel: _l.calPrevYear,
                onPressed: year > 2020
                    ? () => setState(() => _focused = DateTime(year - 1))
                    : null,
              ),
            ),
            Expanded(
              child: Text(
                '$year',
                textAlign: TextAlign.center,
                style: AppText.title.copyWith(color: _title),
              ),
            ),
            Tooltip(
              message: _l.calNextYear,
              child: LumaIconButton(
                icon: _nextIcon,
                semanticLabel: _l.calNextYear,
                onPressed: year < last.year
                    ? () => setState(() => _focused = DateTime(year + 1))
                    : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 3,
          childAspectRatio: 1.7,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            for (var m = 1; m <= 12; m++)
              Builder(
                builder: (context) {
                  final date = DateTime(year, m);
                  final enabled = !date.isAfter(last);
                  final current = year == today.year && m == today.month;
                  return Opacity(
                    opacity: enabled ? 1 : 0.4,
                    child: LumaPressable(
                      semanticLabel: DateFormat.yMMMM().format(date),
                      pressedScale: 0.95,
                      onPressed: enabled
                          ? () => setState(() {
                              HapticFeedback.selectionClick();
                              _focused = date;
                              _yearView = false;
                            })
                          : null,
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: current ? _roseSoft : const Color(0xB3FFFFFF),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: current ? _rose : const Color(0xFFEBD3DC),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              DateFormat.MMM().format(date),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.label.copyWith(
                                color: _title,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: hasPeriod(m)
                                    ? _rose
                                    : const Color(0x00FFFFFF),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ],
    );
  }

  // Legend ---------------------------------------------------------------

  /// One wrapping line of short labels plus one estimates caption
  /// (Ultrahuman).
  Widget _legend(bool showPossible) {
    Widget item(_Band band, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 22,
          height: 14,
          child: CustomPaint(painter: _SwatchPainter(band)),
        ),
        const SizedBox(width: 6),
        Text(label, style: AppText.caption.copyWith(color: _title)),
      ],
    );
    final l = _l;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 14,
          runSpacing: 8,
          children: [
            item(_Band.period, l.tdPhPeriod),
            item(_Band.predicted, l.cvPredicted),
            item(_Band.fertile, l.cvFertile),
            item(_Band.ovulation, l.tdPhOvulation),
            if (showPossible) item(_Band.possible, l.cvMayStart),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          l.cvEstimates,
          style: AppText.caption.copyWith(color: AppColors.plumSoft),
        ),
      ],
    );
  }

  // Selected day -----------------------------------------------------------

  Widget _dayCard(DateTime today) {
    final l = _l;
    final e = _s.engine;
    final log = _s.logFor(_selected);
    final starts = _s.periodStarts.where((s) => !s.isAfter(_selected));
    final cycleDay = starts.isEmpty || _s.energyMode
        ? null
        : diffDays(_selected, starts.last) + 1;
    final future = _selected.isAfter(today);
    final phase = _s.energyMode || future ? null : e.phase(_selected);
    final type = _s.energyMode ? DayType.none : e.typeOf(_selected);
    final estimateNote = switch (type) {
      DayType.predictedPeriod => l.calPredictedEst,
      DayType.fertile => l.phaseFertile,
      DayType.ovulation => l.phaseOvulation,
      _ => null,
    };
    final entries = <(IconData, String)>[
      if (_s.isPeriodStart(_selected))
        (PhosphorIconsFill.drop, l.calPeriodStarted),
      if ((log?.flow ?? 0) > 0)
        (
          PhosphorIconsRegular.drop,
          l.calFlow(flowLabel(l, flowLabels[log!.flow])),
        ),
      for (final m in log?.moods ?? const <String>{})
        (PhosphorIconsRegular.smiley, moodLabel(l, m)),
      for (final s in log?.symptoms ?? const <String>{})
        (PhosphorIconsRegular.bandaids, symptomLabel(l, s)),
      if (log?.ovulationTest != null)
        (
          PhosphorIconsRegular.testTube,
          l.calOvulationTest(testLabel(l, log!.ovulationTest!)),
        ),
      if (log?.pregnancyTest != null)
        (
          PhosphorIconsRegular.testTube,
          l.calPregnancyTest(testLabel(l, log!.pregnancyTest!)),
        ),
      if ((log?.water ?? 0) > 0)
        (PhosphorIconsRegular.drop, l.calWater(log!.water)),
      if (log?.weightKg != null)
        (
          PhosphorIconsRegular.scales,
          _s.imperialUnits
              ? '${kgToLb(log!.weightKg!).toStringAsFixed(1)} lb'
              : '${log!.weightKg!.toStringAsFixed(1)} kg',
        ),
    ];
    final note = log?.note.trim() ?? '';
    final isToday = _selected == today;
    final dateLine = isToday
        ? '${l.commonToday} · ${DateFormat.MMMEd().format(_selected)}'
        : DateFormat.MMMMEEEEd().format(_selected);
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 240),
      switchInCurve: Curves.easeOutCubic,
      transitionBuilder: (c, a) => FadeTransition(
        opacity: a,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).animate(a),
          child: c,
        ),
      ),
      child: LumaCard(
        key: ValueKey(_selected),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Eyebrow date, then "Cycle day N" in Fraunces
                      // (Stardust, Fitbit). Without a cycle day the date
                      // itself is the title.
                      if (cycleDay != null)
                        Text(
                          dateLine,
                          style: AppText.label.copyWith(
                            color: AppColors.plumSoft,
                          ),
                        ),
                      Text(
                        cycleDay != null ? l.calCycleDay(cycleDay) : dateLine,
                        style: AppText.editorialSmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // Under the title, so long names never squeeze the date line.
            if (phase != null) ...[
              const SizedBox(height: 10),
              PhaseBadge(phase: phase),
            ],
            if (estimateNote != null && phase == null) ...[
              const SizedBox(height: 10),
              _Chip(
                icon: PhosphorIconsRegular.sparkle,
                label: estimateNote,
                soft: true,
              ),
            ],
            const SizedBox(height: 12),
            if (entries.isEmpty && note.isEmpty)
              Text(
                future ? l.calFutureEmpty : l.calNothingLogged,
                style: AppText.bodySmall.copyWith(color: _body),
              )
            else ...[
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final (icon, label) in entries)
                    _Chip(icon: icon, label: label),
                ],
              ),
              if (note.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  '“$note”',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.bodySmall.copyWith(
                    color: _title,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ],
            if (!future) ...[
              const SizedBox(height: 16),
              LumaButton(
                label: entries.isEmpty && note.isEmpty
                    ? l.calLogDay
                    : l.calEditDay,
                arrow: false,
                onPressed: () => showDaySheet(context, _s, _selected),
              ),
            ],
            const SizedBox(height: 4),
            Center(
              child: LumaButton.text(
                label: l.todayEditPeriod,
                icon: PhosphorIconsRegular.pencilSimple,
                onPressed: _editPeriod,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Stats -----------------------------------------------------------------

  Widget _nextPeriodSummary(PeriodWindow window) {
    final l = _l;
    return Semantics(
      container: true,
      label: l.todayNextSem(
        DateFormat.MMMMd().format(window.earliest),
        DateFormat.MMMMd().format(window.latest),
        DateFormat.MMMEd().format(window.likely),
        confidenceLabel(l, window.confidence),
      ),
      child: ExcludeSemantics(
        child: LumaCard(
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: _roseSoft,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  PhosphorIconsFill.drop,
                  color: _rose,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.todayNextPeriod,
                      style: AppText.label.copyWith(color: AppColors.plumSoft),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      periodRange(window.earliest, window.latest),
                      style: AppText.editorialSmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      confidenceLabel(l, window.confidence),
                      style: AppText.caption.copyWith(color: _body),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stats(DateTime today) {
    final e = _s.engine;
    var periodDays = 0;
    if (e.starts.isNotEmpty) {
      for (var d = e.starts.first; !d.isAfter(today); d = addDays(d, 1)) {
        if (e.typeOf(d) == DayType.period) periodDays++;
      }
    }
    Widget tile(String label, String value, IconData icon) => Expanded(
      child: LumaCard(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 14, color: _rose),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    style: AppText.caption.copyWith(color: _body),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(value, style: AppText.editorial),
          ],
        ),
      ),
    );
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          tile(_l.calStatPeriodDays, '$periodDays', PhosphorIconsFill.drop),
          const SizedBox(width: 12),
          tile(
            _l.calStatCycles,
            '${e.cycleLengths.length}',
            PhosphorIconsRegular.arrowsClockwise,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = _l;
    final today = dateOnly(DateTime.now());
    final noData = _s.periodStarts.isEmpty;
    final w = _s.goal == 'Follow my pregnancy' ? null : _s.engine.nextWindow;
    final showPossible =
        !_s.energyMode &&
        w != null &&
        w.confidence.index <= Confidence.low.index;
    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screen,
        AppSpacing.lg,
        AppSpacing.screen,
        AppDims.bottomReserve(context),
      ),
      children: [
        _header(today),

        if (_periodDraft == null && noData && !_s.energyMode) ...[
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 8, 12),
            decoration: lumaFrost(radius: 20),
            child: Row(
              children: [
                const Icon(PhosphorIconsFill.drop, color: _rose, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l.calNoDataBanner,
                    style: AppText.bodySmall.copyWith(color: _title),
                  ),
                ),
                LumaPressable(
                  semanticLabel: l.todayLogPeriodStart,
                  onPressed: () => pickPeriodStart(context, _s),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      l.todayLogPeriodStart,
                      style: AppText.label.copyWith(
                        color: _rose,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        LumaCard(
          key: const ValueKey('calendar-card'),
          padding: const EdgeInsets.fromLTRB(10, 16, 10, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                child: _yearView
                    ? KeyedSubtree(
                        key: const ValueKey('year'),
                        child: _yearGrid(today),
                      )
                    : Column(
                        key: const ValueKey('month'),
                        children: [_monthHeader(), _month(today)],
                      ),
              ),
              if (_periodDraft != null) ...[
                const SizedBox(height: 12),
                Text(
                  l.calTapDays,
                  textAlign: TextAlign.center,
                  style: AppText.bodySmall.copyWith(color: _body),
                ),
                const SizedBox(height: 5),
                Text(
                  l.calDaysSelected(_periodDraft!.length),
                  textAlign: TextAlign.center,
                  style: AppText.caption.copyWith(color: _body),
                ),
                const SizedBox(height: 14),
                LumaButton(
                  label: _savingPeriod ? l.calSaving : l.commonDone,
                  arrow: false,
                  onPressed: _savingPeriod ? null : _savePeriod,
                ),
                LumaButton.text(
                  label: l.commonCancel,
                  onPressed: _savingPeriod
                      ? null
                      : () => setState(() => _periodDraft = null),
                ),
              ],
              if (_periodDraft == null && !_s.energyMode && !_yearView) ...[
                const SizedBox(height: 14),
                Container(height: 1, color: AppColors.hairline),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: _legend(showPossible),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (!_yearView && _periodDraft == null) ...[
          _dayCard(today),
          const SizedBox(height: AppSpacing.md),
          if (!_s.energyMode && w != null) ...[
            _nextPeriodSummary(w),
            const SizedBox(height: AppSpacing.md),
          ],
          if (!noData) ...[
            _stats(today),
            const SizedBox(height: AppSpacing.md),
          ],
        ],
        if (_periodDraft == null)
          Text(
            l.calFooterHint,
            textAlign: TextAlign.center,
            style: AppText.caption.copyWith(color: _body),
          ),
      ],
    );
  }
}

/// Previous / next month: a 40 pt rose disc inside a 44 pt target.
class _RoundNav extends StatelessWidget {
  const _RoundNav({
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final on = onPressed != null;
    return LumaPressable(
      semanticLabel: semanticLabel,
      onPressed: on
          ? () {
              HapticFeedback.selectionClick();
              onPressed!();
            }
          : null,
      child: SizedBox.square(
        dimension: 44,
        child: Center(
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: on ? _roseSoft : const Color(0x66F9DCE5),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 18,
              color: on ? _wine : const Color(0x665A1F3D),
            ),
          ),
        ),
      ),
    );
  }
}

/// A small pill for what was logged on a day.
class _Chip extends StatelessWidget {
  const _Chip({required this.icon, required this.label, this.soft = false});

  final IconData icon;
  final String label;
  final bool soft;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(9, 5, 11, 5),
      decoration: BoxDecoration(
        color: soft ? _lilac : _roseSoft,
        borderRadius: AppRadii.pillBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: soft ? _iris : _wine),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              style: AppText.caption.copyWith(
                color: _title,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One day: its band segment (joined to neighbours in the same week row),
/// the number, a log dot, the today ring and the selected disc.
class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.band,
    required this.joinStart,
    required this.joinEnd,
    required this.isToday,
    required this.isSelected,
    required this.hasLog,
    required this.outside,
  });

  final DateTime day;
  final _Band band;

  /// Joins the day before / after (in reading order) in the same week row.
  final bool joinStart;
  final bool joinEnd;
  final bool isToday;
  final bool isSelected;
  final bool hasLog;
  final bool outside;

  @override
  Widget build(BuildContext context) {
    final onBand = switch (band) {
      _Band.period => Colors.white,
      _Band.ovulation => Colors.white,
      _Band.fertile => _iris,
      _ => _title,
    };
    final color = isSelected ? Colors.white : onBand;
    final l = l10nOf(context);
    final bandWords = switch (band) {
      _Band.period => l.calSemLogged,
      _Band.predicted => l.calSemPredicted,
      _Band.possible => l.calSemPossible,
      _Band.fertile => l.calSemFertile,
      _Band.ovulation => l.calSemOvulation,
      _Band.none => null,
    };
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Semantics(
      button: true,
      selected: isSelected,
      label: [
        DateFormat.MMMMEEEEd().format(day),
        ?bandWords,
        if (isToday) l.calSemToday,
        if (hasLog) l.calSemHasLog,
      ].join(l.calSemSeparator),
      excludeSemantics: true,
      child: Opacity(
        opacity: outside ? 0.35 : 1,
        child: CustomPaint(
          painter: _BandPainter(
            band: band,
            // The week row is mirrored in RTL: the next day sits on the left.
            joinLeft: rtl ? joinEnd : joinStart,
            joinRight: rtl ? joinStart : joinEnd,
          ),
          child: Center(
            // No overshooting curve here: easeOutBack pushes the shadow
            // lerp past 1 and the blur goes negative (red screen).
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              width: isSelected ? 38 : 36,
              height: isSelected ? 38 : 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? _wine : null,
                border: isToday && !isSelected
                    ? Border.all(color: _wine, width: 2)
                    : null,
                boxShadow: isSelected
                    ? const [
                        BoxShadow(
                          color: Color(0x407A2E52),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${day.day}',
                    style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 15,
                      height: 1.1,
                      fontWeight: band == _Band.none && !isToday
                          ? FontWeight.w500
                          : FontWeight.w700,
                      color: color,
                    ),
                  ),
                  if (hasLog)
                    Container(
                      margin: const EdgeInsets.only(top: 2),
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color,
                      ),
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

/// Paints the band segment of one cell: capsules join across days.
class _BandPainter extends CustomPainter {
  const _BandPainter({
    required this.band,
    required this.joinLeft,
    required this.joinRight,
  });

  final _Band band;
  final bool joinLeft;
  final bool joinRight;

  @override
  void paint(Canvas canvas, Size size) {
    if (band == _Band.none) return;
    const h = 38.0;
    final top = (size.height - h) / 2;
    if (band == _Band.ovulation) {
      // Fertile band behind, the ovulation disc on top.
      _segment(canvas, size, top, h, Paint()..color = _lilac, null);
      final c = Offset(size.width / 2, size.height / 2);
      canvas.drawCircle(c, 21, Paint()..color = _iris.withValues(alpha: 0.18));
      canvas.drawCircle(
        c,
        18,
        Paint()
          ..shader = const RadialGradient(
            colors: [Color(0xFFB394DB), _iris],
          ).createShader(Rect.fromCircle(center: c, radius: 18)),
      );
      return;
    }
    final (fill, stroke) = switch (band) {
      _Band.period => (Paint()..color = _rose, null),
      _Band.predicted => (
        Paint()..color = const Color(0x66F9DCE5),
        Paint()
          ..color = _rose
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4,
      ),
      _Band.possible => (
        null,
        Paint()
          ..color = _rose.withValues(alpha: 0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      ),
      _Band.fertile => (Paint()..color = _lilac, null),
      _ => (null, null),
    };
    _segment(canvas, size, top, h, fill, stroke, dots: band == _Band.possible);
  }

  void _segment(
    Canvas canvas,
    Size size,
    double top,
    double h,
    Paint? fill,
    Paint? stroke, {
    bool dots = false,
  }) {
    const inset = 3.0;
    // Joined sides overlap by half a pixel: no seam between days.
    final left = joinLeft ? -0.5 : inset;
    final right = joinRight ? size.width + 0.5 : size.width - inset;
    final r = const Radius.circular(19);
    final rrect = RRect.fromLTRBAndCorners(
      left,
      top,
      right,
      top + h,
      topLeft: joinLeft ? Radius.zero : r,
      bottomLeft: joinLeft ? Radius.zero : r,
      topRight: joinRight ? Radius.zero : r,
      bottomRight: joinRight ? Radius.zero : r,
    );
    if (fill != null) canvas.drawRRect(rrect, fill);
    if (stroke == null) return;
    // Dashed outline: top and bottom edges, plus a rounded cap only on the
    // ends of the capsule, so joined days read as one shape.
    const e = 0.7;
    final t = top + e;
    final bt = top + h - e;
    final rad = h / 2 - e;
    final path = Path();
    if (!joinLeft) {
      path
        ..moveTo(left + rad + e, bt)
        ..arcToPoint(Offset(left + rad + e, t), radius: Radius.circular(rad));
    } else {
      path.moveTo(left, t);
    }
    path.lineTo(joinRight ? right : right - rad - e, t);
    if (!joinRight) {
      path.arcToPoint(
        Offset(right - rad - e, bt),
        radius: Radius.circular(rad),
      );
    } else {
      path.moveTo(right, bt);
    }
    path.lineTo(joinLeft ? left : left + rad + e, bt);
    final dash = dots ? 2.0 : 4.0;
    final gap = dots ? 3.0 : 3.0;
    for (final m in path.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, d + dash), stroke);
        d += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(_BandPainter old) =>
      old.band != band ||
      old.joinLeft != joinLeft ||
      old.joinRight != joinRight;
}

/// Legend swatch: a short horizontal capsule in the band's style.
class _SwatchPainter extends CustomPainter {
  const _SwatchPainter(this.band);

  final _Band band;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    if (band == _Band.ovulation) {
      canvas.drawCircle(c, size.height / 2, Paint()..color = _iris);
      return;
    }
    final rr = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: c,
        width: size.width - 2,
        height: size.height - 4,
      ),
      Radius.circular(size.height / 2),
    );
    switch (band) {
      case _Band.period:
        canvas.drawRRect(rr, Paint()..color = _rose);
      case _Band.fertile:
        canvas.drawRRect(rr, Paint()..color = _lilac);
      case _Band.predicted || _Band.possible:
        if (band == _Band.predicted) {
          canvas.drawRRect(rr, Paint()..color = const Color(0x66F9DCE5));
        }
        final stroke = Paint()
          ..color = band == _Band.possible
              ? _rose.withValues(alpha: 0.55)
              : _rose
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.3;
        final dash = band == _Band.possible ? 2.0 : 3.5;
        for (final m in (Path()..addRRect(rr.deflate(0.6))).computeMetrics()) {
          for (var d = 0.0; d < m.length; d += dash + 2.5) {
            canvas.drawPath(m.extractPath(d, d + dash), stroke);
          }
        }
      default:
    }
  }

  @override
  bool shouldRepaint(_SwatchPainter old) => old.band != band;
}
