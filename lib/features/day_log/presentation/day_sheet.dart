import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:intl/intl.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/day_log/presentation/log_widgets.dart';

/// Opens the daily log (DESIGN.md 17). [moodFirst] puts the mood card on top
/// (Today dock, "Log how today feels"); [testFirst] the tests card.
Future<void> showDaySheet(
  BuildContext context,
  AppState state,
  DateTime day, {
  bool moodFirst = false,
  bool testFirst = false,
}) {
  final height = MediaQuery.sizeOf(context).height * 0.9;
  return g.showGlassSheet<void>(
    context: context,
    constraints: const BoxConstraints(maxWidth: 560),
    // Material: the text fields need one; transparent keeps the glass.
    builder: (_) => Material(
      type: MaterialType.transparency,
      child: SizedBox(
        height: height,
        child: DaySheet(
          state: state,
          day: day,
          moodFirst: moodFirst,
          testFirst: testFirst,
        ),
      ),
    ),
  );
}

class DaySheet extends StatefulWidget {
  const DaySheet({
    super.key,
    required this.state,
    required this.day,
    this.moodFirst = false,
    this.testFirst = false,
  });

  final AppState state;
  final DateTime day;
  final bool moodFirst;
  final bool testFirst;

  @override
  State<DaySheet> createState() => _DaySheetState();
}

class _DaySheetState extends State<DaySheet> {
  late DateTime _day;
  late bool _periodStart;
  late DayLog _log;
  final _note = TextEditingController();
  final _search = TextEditingController();
  String _query = '';
  bool _saving = false;

  AppState get _s => widget.state;
  DateTime get _today => dateOnly(DateTime.now());

  @override
  void initState() {
    super.initState();
    _search.addListener(
      () => setState(() => _query = _search.text.trim().toLowerCase()),
    );
    _load(dateOnly(widget.day));
  }

  void _load(DateTime day) {
    _day = day;
    _periodStart = _s.isPeriodStart(day);
    _log = _s.logFor(day)?.copy() ?? DayLog();
    if (_s.isPeriodDay(day) && _log.flow == 0) _log.flow = 1;
    _note.text = _log.note;
  }

  @override
  void dispose() {
    _note.dispose();
    _search.dispose();
    super.dispose();
  }

  void _edit(VoidCallback change) => setState(change);

  /// Writes the period start and the log of [_day].
  Future<void> _write() async {
    _log.note = _note.text;
    final was = _s.isPeriodStart(_day);
    if (_periodStart && !was && _log.flow == 0) _log.flow = 1;
    if (!_periodStart && was) _log.flow = 0;
    // The sheet shows the flow, so "None" here is an explicit choice.
    await _s.saveLog(_day, _log, periodDay: _log.flow > 0);
  }

  bool get _dirty {
    final saved = _s.logFor(_day) ?? DayLog();
    final now = _log.copy()..note = _note.text;
    return _periodStart != _s.isPeriodStart(_day) ||
        saved.toJson().toString() != now.toJson().toString();
  }

  /// ‹ › change the day; edits of the current day are kept (saved) first.
  Future<void> _shift(int days) async {
    final target = addDays(_day, days);
    if (target.isAfter(_today)) return;
    if (_dirty) {
      try {
        await _write();
      } catch (_) {
        _snack("Couldn't save this day. Try again.");
        return;
      }
    }
    HapticFeedback.selectionClick();
    setState(() => _load(target));
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    final isToday = _day == _today;
    final when = isToday ? 'today' : DateFormat('EEE d MMM').format(_day);
    final navigator = Navigator.of(context);
    try {
      await _write();
      HapticFeedback.lightImpact();
      navigator.pop();
      _snack('Saved for $when.');
    } catch (_) {
      if (mounted) setState(() => _saving = false);
      _snack(
        "Couldn't save. Your phone may be out of storage. "
        'Free some space and try again.',
      );
    }
  }

  void _snack(String text) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  // Search ---------------------------------------------------------------

  bool _matches(String text) =>
      _query.isEmpty || text.toLowerCase().contains(_query);

  /// Options of a card that match the search (all of them when the card
  /// title matches).
  List<String> _visible(String title, List<String> options) =>
      _matches(title) ? options : options.where(_matches).toList();

  // Chip helpers -----------------------------------------------------------

  /// One choice (tap again to clear).
  Widget _single(
    String title,
    IconData icon,
    List<String> options,
    String? value,
    ValueChanged<String?> onChanged, {
    Map<String, IconData> icons = const {},
  }) {
    final shown = _visible(title, options);
    if (shown.isEmpty) return const SizedBox.shrink();
    return LogCard(
      title: title,
      icon: icon,
      child: LogChips(
        children: [
          for (final o in shown)
            LogChip(
              label: o,
              icon: icons[o],
              selected: value == o,
              onTap: () => _edit(() => onChanged(value == o ? null : o)),
            ),
        ],
      ),
    );
  }

  /// Several choices; [exclusive] clears the others (and is cleared by them).
  Widget _multi(
    String title,
    IconData icon,
    List<String> options,
    Set<String> values, {
    String? exclusive,
    Map<String, IconData> icons = const {},
    String Function(String)? label,
  }) {
    final shown = _visible(title, options.map(label ?? (o) => o).toList());
    if (shown.isEmpty) return const SizedBox.shrink();
    return LogCard(
      title: title,
      icon: icon,
      child: LogChips(
        children: [
          for (final o in options)
            if (shown.contains((label ?? (o) => o)(o)))
              LogChip(
                label: (label ?? (o) => o)(o),
                icon: icons[o],
                selected: values.contains(o),
                onTap: () => _edit(() {
                  if (values.contains(o)) {
                    values.remove(o);
                  } else if (o == exclusive) {
                    values
                      ..clear()
                      ..add(o);
                  } else {
                    values
                      ..remove(exclusive)
                      ..add(o);
                  }
                }),
              ),
        ],
      ),
    );
  }

  // Cards ----------------------------------------------------------------

  Widget _periodCard() {
    if (!_matches('Period flow started bleeding')) {
      return const SizedBox.shrink();
    }
    return LogCard(
      title: 'Period',
      icon: PhosphorIconsFill.drop,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LogChips(
            children: [
              for (var i = 0; i < flowLabels.length; i++)
                LogChip(
                  label: flowLabels[i],
                  selected: _log.flow == i,
                  leading: i == 0
                      ? null
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (var d = 0; d < i; d++)
                              const Icon(
                                PhosphorIconsFill.drop,
                                size: 11,
                                color: AppColors.phaseMenstruation,
                              ),
                          ],
                        ),
                  onTap: () => _edit(() => _log.flow = i),
                ),
            ],
          ),
          const SizedBox(height: 12),
          MergeSemantics(
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Period started this day',
                    style: AppText.label.copyWith(
                      color: const Color(0xFF5A1F3D),
                    ),
                  ),
                ),
                g.GlassSwitch(
                  value: _periodStart,
                  activeColor: const Color(0xFFE07A98),
                  semanticLabel: 'Period started this day',
                  onChanged: (v) => _edit(() => _periodStart = v),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _moodCard() => _multi(
    'Mood',
    PhosphorIconsRegular.smiley,
    moods.keys.toList(),
    _log.moods,
    label: moodLabel,
    icons: const {
      'calm': PhosphorIconsRegular.flowerLotus,
      'happy': PhosphorIconsRegular.smiley,
      'energetic': PhosphorIconsRegular.lightning,
      'sad': PhosphorIconsRegular.smileySad,
      'irritable': PhosphorIconsRegular.smileyAngry,
      'anxious': PhosphorIconsRegular.smileyNervous,
      'sensitive': PhosphorIconsRegular.heartBreak,
      'swings': PhosphorIconsRegular.waves,
    },
  );

  Widget _testsCard() {
    final title = 'Tests';
    final ov = _visible(
      '$title ovulation',
      ovulationTestOptions,
    ).map((o) => 'Ovulation: $o');
    final pr = _visible(
      '$title pregnancy',
      pregnancyTestOptions,
    ).map((o) => 'Pregnancy: $o');
    if (ov.isEmpty && pr.isEmpty && !_matches('ovulation pregnancy test')) {
      return const SizedBox.shrink();
    }
    Widget row(
      String name,
      List<String> options,
      String? value,
      ValueChanged<String?> set,
    ) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: AppText.caption.copyWith(color: const Color(0xFF654A5A)),
        ),
        const SizedBox(height: 6),
        LogChips(
          children: [
            for (final o in options)
              LogChip(
                label: o,
                selected: value == o,
                onTap: () => _edit(() => set(value == o ? null : o)),
              ),
          ],
        ),
      ],
    );
    return LogCard(
      title: title,
      icon: PhosphorIconsRegular.testTube,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          row(
            'Ovulation test result',
            ovulationTestOptions,
            _log.ovulationTest,
            (v) => _log.ovulationTest = v,
          ),
          const SizedBox(height: 12),
          row(
            'Pregnancy test result',
            pregnancyTestOptions,
            _log.pregnancyTest,
            (v) => _log.pregnancyTest = v,
          ),
        ],
      ),
    );
  }

  Widget _waterCard() {
    if (!_matches('Water drink glasses')) return const SizedBox.shrink();
    return LogCard(
      title: 'Water',
      icon: PhosphorIconsRegular.drop,
      subtitle: '1 glass = 250 ml',
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          LogRoundButton(
            icon: PhosphorIconsBold.minus,
            label: 'One glass less',
            onPressed: _log.water > 0 ? () => _edit(() => _log.water--) : null,
          ),
          const SizedBox(width: 8),
          LogRoundButton(
            icon: PhosphorIconsBold.plus,
            label: 'One glass more',
            onPressed: _log.water < 30 ? () => _edit(() => _log.water++) : null,
          ),
        ],
      ),
      child: Semantics(
        value: '${_log.water} of $waterGoal glasses',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LogValue(value: '${_log.water}', unit: '/ $waterGoal glasses'),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: AppRadii.pillBorder,
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: (_log.water / waterGoal).clamp(0.0, 1.0)),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => LinearProgressIndicator(
                  value: v,
                  minHeight: 6,
                  backgroundColor: const Color(0xFFF3D3DE),
                  color: const Color(0xFFE07A98),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool get _imperial => _s.imperialUnits;

  String _fmt(double v) => v.toStringAsFixed(1);

  Widget _weightCard() {
    if (!_matches('Weight kg lb')) return const SizedBox.shrink();
    final kg = _log.weightKg;
    final lb = kg == null ? null : kgToLb(kg);
    return LogMeasureCard(
      title: 'Weight',
      icon: PhosphorIconsRegular.scales,
      prompt: 'Log your weight',
      value: kg == null ? null : _fmt(_imperial ? lb! : kg),
      unit: _imperial ? 'lb' : 'kg',
      secondary: kg == null
          ? null
          : (_imperial ? '${_fmt(kg)} kg' : '${_fmt(lb!)} lb'),
      onClear: () => _edit(() => _log.weightKg = null),
      onEdit: () async {
        final r = await showMeasurePicker(
          context,
          title: 'Your weight',
          first: (label: 'kg', min: 30, max: 200),
          second: (label: 'lb', min: 66, max: 440),
          useSecond: _imperial,
          metric: kg ?? _lastWeight() ?? 60,
          toSecond: kgToLb,
          fromSecond: lbToKg,
        );
        if (r == null) return;
        if (r.second != _imperial) await _s.setImperialUnits(r.second);
        _edit(() => _log.weightKg = (r.value * 10).round() / 10);
      },
    );
  }

  double? _lastWeight() {
    final keys = _s.logs.keys.toList()..sort();
    for (final k in keys.reversed) {
      final w = _s.logs[k]?.weightKg;
      if (w != null) return w;
    }
    return null;
  }

  Widget _temperatureCard() {
    if (!_matches('Basal body temperature')) return const SizedBox.shrink();
    final c = _log.temperatureC;
    final f = c == null ? null : cToF(c);
    return LogMeasureCard(
      title: 'Basal temperature',
      icon: PhosphorIconsRegular.thermometerSimple,
      prompt: 'Log your temperature',
      value: c == null ? null : _fmt(_imperial ? f! : c),
      unit: _imperial ? '°F' : '°C',
      secondary: c == null
          ? null
          : (_imperial ? '${_fmt(c)} °C' : '${_fmt(f!)} °F'),
      onClear: () => _edit(() => _log.temperatureC = null),
      onEdit: () async {
        final r = await showMeasurePicker(
          context,
          title: 'Basal temperature',
          first: (label: '°C', min: 34, max: 41),
          second: (label: '°F', min: 93, max: 106),
          useSecond: _imperial,
          metric: c ?? 36.5,
          toSecond: cToF,
          fromSecond: fToC,
        );
        if (r == null) return;
        if (r.second != _imperial) await _s.setImperialUnits(r.second);
        _edit(() => _log.temperatureC = (r.value * 100).round() / 100);
      },
    );
  }

  Widget _pillsCard() {
    final custom = _s.customPills;
    final ocShown = _visible('Birth control pill', pillOptions);
    final otherShown = _visible('Other pills', custom);
    if (ocShown.isEmpty && otherShown.isEmpty && !_matches('Pills add pill')) {
      return const SizedBox.shrink();
    }
    const caption = TextStyle(
      fontFamily: AppFonts.body,
      fontSize: 13,
      color: Color(0xFF654A5A),
    );
    return LogCard(
      title: 'Pills',
      icon: PhosphorIconsRegular.pill,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Birth control pill', style: caption),
          const SizedBox(height: 6),
          LogChips(
            children: [
              for (final o in pillOptions)
                LogChip(
                  label: o,
                  selected: _log.pill == o,
                  onTap: () =>
                      _edit(() => _log.pill = _log.pill == o ? null : o),
                ),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Other pills', style: caption),
          const SizedBox(height: 6),
          LogChips(
            children: [
              for (final p in custom)
                LogChip(
                  label: p,
                  icon: PhosphorIconsRegular.pill,
                  selected: _log.pills.contains(p),
                  onTap: () => _edit(
                    () => _log.pills.contains(p)
                        ? _log.pills.remove(p)
                        : _log.pills.add(p),
                  ),
                ),
              LogChip(
                label: custom.isEmpty ? 'Add pill' : 'Edit pills',
                icon: custom.isEmpty
                    ? PhosphorIconsBold.plus
                    : PhosphorIconsRegular.pencilSimple,
                selected: false,
                onTap: () async {
                  await showPillsEditor(
                    context,
                    pills: _s.customPills,
                    onAdd: _s.addCustomPill,
                    onRemove: (p) async {
                      await _s.removeCustomPill(p);
                      _log.pills.remove(p);
                    },
                  );
                  if (mounted) setState(() {});
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _notesCard() {
    if (!_matches('Notes')) return const SizedBox.shrink();
    return LogCard(
      title: 'Notes',
      icon: PhosphorIconsRegular.notePencil,
      child: TextField(
        controller: _note,
        maxLines: 4,
        minLines: 2,
        maxLength: 2000,
        textCapitalization: TextCapitalization.sentences,
        style: AppText.body.copyWith(color: const Color(0xFF5A1F3D)),
        cursorColor: const Color(0xFFE07A98),
        decoration: InputDecoration(
          hintText: _day == _today
              ? 'Anything else about today?'
              : 'Anything else about this day?',
          counterText: '',
          filled: false,
          isDense: true,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
        ),
      ),
    );
  }

  /// Category id -> card, built on demand.
  Widget _card(String id) => switch (id) {
    'period' => _periodCard(),
    'mood' => _moodCard(),
    'symptoms' => _symptomsCard(),
    'discharge' => _single(
      'Vaginal discharge',
      PhosphorIconsRegular.dropHalf,
      dischargeOptions,
      _log.discharge,
      (v) => _log.discharge = v,
    ),
    'sex' => _sexCard(),
    'activity' => _activityCard(),
    'tests' => _testsCard(),
    'pills' => _pillsCard(),
    'water' => _waterCard(),
    'weight' => _weightCard(),
    'temperature' => _temperatureCard(),
    'notes' => _notesCard(),
    _ => const SizedBox.shrink(),
  };

  /// The user's order without hidden categories. The shortcut card
  /// (mood / tests) goes first and always shows.
  List<String> get _layout {
    final first = widget.testFirst
        ? 'tests'
        : widget.moodFirst
        ? 'mood'
        : null;
    final hidden = _s.logHidden.toSet()..remove(lockedLogCategory);
    return [
      ?first,
      for (final id in resolveLogOrder(_s.logOrder))
        if (id != first && !hidden.contains(id)) id,
    ];
  }

  List<Widget> _cards() => [for (final id in _layout) _card(id)];

  Future<void> _editLayout() async {
    final r = await showLogLayoutEditor(
      context,
      titles: logCategories,
      order: resolveLogOrder(_s.logOrder),
      hidden: _s.logHidden.toSet(),
      locked: lockedLogCategory,
    );
    if (r == null) return;
    await _s.setLogLayout(r.$1, r.$2);
    if (mounted) setState(() {});
  }

  Widget _symptomsCard() => _multi(
    'Symptoms',
    PhosphorIconsRegular.bandaids,
    allSymptoms,
    _log.symptoms,
    exclusive: noSymptoms,
    icons: const {
      noSymptoms: PhosphorIconsRegular.handHeart,
      'Cramps': PhosphorIconsRegular.lightning,
      'Headache': PhosphorIconsRegular.brain,
      'Bloating': PhosphorIconsRegular.cloud,
      'Fatigue': PhosphorIconsRegular.bed,
      'Acne': PhosphorIconsRegular.sparkle,
      'Back pain': PhosphorIconsRegular.personArmsSpread,
      'Nausea': PhosphorIconsRegular.spiral,
      'Cravings': PhosphorIconsRegular.cookie,
      'Tender breasts': PhosphorIconsRegular.heart,
      'Abdominal pain': PhosphorIconsRegular.fire,
      'Insomnia': PhosphorIconsRegular.moon,
      'Dizziness': PhosphorIconsRegular.spiral,
      'Diarrhea': PhosphorIconsRegular.toilet,
      'Constipation': PhosphorIconsRegular.toilet,
      'Joint pain': PhosphorIconsRegular.bandaids,
    },
  );

  Widget _sexCard() => _multi(
    'Sex and sex drive',
    PhosphorIconsRegular.heartStraight,
    sexOptions,
    _log.sex,
    exclusive: noSex,
    icons: const {
      noSex: PhosphorIconsRegular.prohibit,
      'Protected sex': PhosphorIconsRegular.shieldCheck,
      'Unprotected sex': PhosphorIconsRegular.shieldSlash,
      'Masturbation': PhosphorIconsRegular.hand,
      'High sex drive': PhosphorIconsRegular.fire,
      'Neutral sex drive': PhosphorIconsRegular.heart,
      'Low sex drive': PhosphorIconsRegular.snowflake,
    },
  );

  Widget _activityCard() => _multi(
    'Physical activity',
    PhosphorIconsRegular.personSimpleRun,
    activityOptions,
    _log.activity,
    exclusive: noActivity,
    icons: const {
      noActivity: PhosphorIconsRegular.prohibit,
      'Walking': PhosphorIconsRegular.personSimpleWalk,
      'Yoga': PhosphorIconsRegular.flowerLotus,
      'Gym': PhosphorIconsRegular.barbell,
      'Running': PhosphorIconsRegular.personSimpleRun,
      'Cycling': PhosphorIconsRegular.personSimpleBike,
      'Swimming': PhosphorIconsRegular.personSimpleSwim,
      'Dancing': PhosphorIconsRegular.musicNotes,
      'Team sports': PhosphorIconsRegular.soccerBall,
    },
  );

  @override
  Widget build(BuildContext context) {
    final isToday = _day == _today;
    final cycleDay = _s.engine.cycleDay(_day);
    final cards = _cards();
    final nothing = cards.every((c) => c is SizedBox);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        children: [
          // Header: ‹ day › and the cycle day.
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
            child: Row(
              children: [
                LumaIconButton(
                  icon: PhosphorIconsRegular.caretLeft,
                  semanticLabel: 'Previous day',
                  onPressed: () => _shift(-1),
                ),
                Expanded(
                  child: Semantics(
                    header: true,
                    liveRegion: true,
                    child: Column(
                      children: [
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: Text(
                            isToday
                                ? 'Today'
                                : DateFormat('EEEE, d MMMM').format(_day),
                            key: ValueKey(_day),
                            style: AppText.title.copyWith(
                              color: const Color(0xFF5A1F3D),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        if (cycleDay != null)
                          Text(
                            'Cycle day $cycleDay',
                            style: AppText.caption.copyWith(
                              color: const Color(0xFF654A5A),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                Opacity(
                  opacity: isToday ? 0.35 : 1,
                  child: LumaIconButton(
                    icon: PhosphorIconsRegular.caretRight,
                    semanticLabel: 'Next day',
                    onPressed: isToday ? null : () => _shift(1),
                  ),
                ),
              ],
            ),
          ),
          // Search.
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: lumaFrost(radius: 14),
              child: Row(
                children: [
                  const Icon(
                    PhosphorIconsRegular.magnifyingGlass,
                    size: 18,
                    color: Color(0xFF654A5A),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _search,
                      textInputAction: TextInputAction.search,
                      style: AppText.body,
                      cursorColor: const Color(0xFFE07A98),
                      decoration: const InputDecoration(
                        hintText: 'Search symptoms, mood, tests…',
                        isDense: true,
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                    ),
                  ),
                  if (_query.isNotEmpty)
                    LumaPressable(
                      semanticLabel: 'Clear search',
                      onPressed: _search.clear,
                      child: const Icon(
                        PhosphorIconsFill.xCircle,
                        size: 18,
                        color: Color(0xFFB596A6),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: nothing
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        'Nothing matches “${_search.text.trim()}”. '
                        'Try another word.',
                        textAlign: TextAlign.center,
                        style: AppText.body.copyWith(
                          color: const Color(0xFF654A5A),
                        ),
                      ),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    children: [
                      if (_query.isEmpty)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(4, 0, 0, 6),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Categories',
                                  style: AppText.titleSmall.copyWith(
                                    color: const Color(0xFF5A1F3D),
                                  ),
                                ),
                              ),
                              LumaPressable(
                                semanticLabel: 'Edit categories',
                                onPressed: _editLayout,
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 10,
                                  ),
                                  child: Text(
                                    'Edit',
                                    style: TextStyle(
                                      fontFamily: AppFonts.body,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15,
                                      color: Color(0xFFE07A98),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      for (var i = 0; i < cards.length; i++)
                        StaggerIn(index: i.clamp(0, 6), child: cards[i]),
                    ],
                  ),
          ),
          // Sticky save.
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
              child: LumaButton(
                label: 'Save day',
                arrow: false,
                loading: _saving,
                onPressed: _save,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
