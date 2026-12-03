import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/entities/day_log.dart' hide moodLabel;
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/day_log/presentation/log_widgets.dart';
import 'package:cycle_app/domain/services/ttc.dart';
import 'package:cycle_app/features/day_log/presentation/measure_chart_screen.dart';
import 'package:cycle_app/features/day_log/presentation/ovulation_strip_sheet.dart';
import 'package:cycle_app/l10n/l10n.dart';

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
  AppLocalizations get _l => logL10n(context);

  /// Category id -> title in the app language.
  Map<String, String> get _titles => {
    for (final id in logCategories.keys) id: _title(id),
  };

  String _title(String id) => switch (id) {
    'period' => _l.logCatPeriod,
    'mood' => _l.logCatMood,
    'symptoms' => _l.logCatSymptoms,
    'discharge' => _l.logCatDischarge,
    'sex' => _l.logCatSex,
    'activity' => _l.logCatActivity,
    'other' => _l.logCatOther,
    'tests' => _l.logCatTests,
    'pills' => _l.logCatPills,
    'water' => _l.logCatWater,
    'weight' => _l.logCatWeight,
    'temperature' => _l.logCatTemperature,
    'notes' => _l.logCatNotes,
    _ => logCategories[id] ?? id,
  };

  /// Words the search matches for a card: its title (shown and English) and
  /// a few extra [keywords].
  String _words(String id, [String keywords = '']) =>
      '${_title(id)} ${logCategories[id] ?? ''} $keywords';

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
        if (mounted) {
          showLumaToast(context, _l.logSaveDayError, kind: ToastKind.error);
        }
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
    final l = _l;
    final saved = isToday
        ? l.logSavedToday
        : l.logSavedOn(DateFormat.MMMEd().format(_day));
    final navigator = Navigator.of(context);
    final toaster = LumaToaster.of(context);
    try {
      await _write();
      navigator.pop();
      toaster.show(saved);
    } catch (_) {
      if (mounted) setState(() => _saving = false);
      toaster.show(l.logSaveStorageError, kind: ToastKind.error);
    }
  }

  // Search ---------------------------------------------------------------

  bool _matches(String text) =>
      _query.isEmpty || text.toLowerCase().contains(_query);

  /// Stored options of a card whose shown [label] (or stored value)
  /// matches the search; all of them when the card [words] match.
  List<String> _visible(
    String words,
    List<String> options,
    String Function(AppLocalizations, String) label,
  ) => _matches(words)
      ? options
      : options.where((o) => _matches(label(_l, o)) || _matches(o)).toList();

  // Chip helpers -----------------------------------------------------------

  /// One choice (tap again to clear).
  Widget _single(
    String id,
    IconData icon,
    List<String> options,
    String? value,
    ValueChanged<String?> onChanged, {
    required String Function(AppLocalizations, String) label,
    Map<String, IconData> icons = const {},
  }) {
    final shown = _visible(_words(id), options, label);
    if (shown.isEmpty) return const SizedBox.shrink();
    return LogCard(
      title: _title(id),
      icon: icon,
      child: LogChips(
        children: [
          for (final o in shown)
            LogChip(
              label: label(_l, o),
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
    String id,
    IconData icon,
    List<String> options,
    Set<String> values, {
    required String Function(AppLocalizations, String) label,
    String? exclusive,
    Map<String, IconData> icons = const {},
    String keywords = '',
  }) {
    final shown = _visible(_words(id, keywords), options, label);
    if (shown.isEmpty) return const SizedBox.shrink();
    return LogCard(
      title: _title(id),
      icon: icon,
      child: LogChips(
        children: [
          for (final o in shown)
            LogChip(
              label: label(_l, o),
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
    final l = _l;
    final flows = [for (final f in flowLabels) flowLabel(l, f)];
    if (!_matches(
      '${_words('period', l.logKwPeriod)} flow started bleeding '
      '${flows.join(' ')} ${flowLabels.join(' ')}',
    )) {
      return const SizedBox.shrink();
    }
    return LogCard(
      title: l.logCatPeriod,
      icon: PhosphorIconsFill.drop,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LogChips(
            children: [
              for (var i = 0; i < flowLabels.length; i++)
                LogChip(
                  label: flows[i],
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
                    l.logPeriodStarted,
                    style: AppText.label.copyWith(
                      color: const Color(0xFF5A1F3D),
                    ),
                  ),
                ),
                g.GlassSwitch(
                  value: _periodStart,
                  activeColor: const Color(0xFFE07A98),
                  semanticLabel: l.logPeriodStarted,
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
    'mood',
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
    final l = _l;
    final words = _words('tests', '${l.logKwTests} ovulation pregnancy test');
    final ov = _visible(
      '$words ${l.logOvulationTest}',
      ovulationTestOptions,
      testLabel,
    );
    final pr = _visible(
      '$words ${l.logPregnancyTest}',
      pregnancyTestOptions,
      testLabel,
    );
    if (ov.isEmpty && pr.isEmpty) return const SizedBox.shrink();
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
                label: testLabel(l, o),
                selected: value == o,
                onTap: () => _edit(() => set(value == o ? null : o)),
              ),
          ],
        ),
      ],
    );
    return LogCard(
      title: l.logCatTests,
      icon: PhosphorIconsRegular.testTube,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          row(
            l.logOvulationTest,
            ovulationTestOptions,
            _log.ovulationTest,
            (v) => _log.ovulationTest = v,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  l.ttcTests(
                    ttcStatus(
                      engine: _s.engine,
                      logs: _s.logs,
                      today: _day,
                    ).ovulationTests,
                  ),
                  style: AppText.caption.copyWith(
                    color: const Color(0xFF654A5A),
                  ),
                ),
              ),
              LumaButton.text(
                label: l.ttcReadStrip,
                icon: PhosphorIconsRegular.eyedropper,
                onPressed: () async {
                  final r = await showOvulationStrip(context);
                  if (r != null) _edit(() => _log.ovulationTest = r);
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          row(
            l.logPregnancyTest,
            pregnancyTestOptions,
            _log.pregnancyTest,
            (v) => _log.pregnancyTest = v,
          ),
        ],
      ),
    );
  }

  Widget _waterCard() {
    final l = _l;
    if (!_matches(_words('water', '${l.logKwWater} drink glasses'))) {
      return const SizedBox.shrink();
    }
    return LogCard(
      title: l.logCatWater,
      icon: PhosphorIconsRegular.drop,
      subtitle: l.logWaterServing,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          LogRoundButton(
            icon: PhosphorIconsBold.minus,
            label: l.logWaterLess,
            onPressed: _log.water > 0 ? () => _edit(() => _log.water--) : null,
          ),
          const SizedBox(width: 8),
          LogRoundButton(
            icon: PhosphorIconsBold.plus,
            label: l.logWaterMore,
            onPressed: _log.water < 30 ? () => _edit(() => _log.water++) : null,
          ),
        ],
      ),
      child: Semantics(
        value: l.logWaterValue(_log.water, waterGoal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LogValue(value: '${_log.water}', unit: l.logWaterGoal(waterGoal)),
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

  /// One decimal, with the app language's separator ("60.0", "60,0").
  String _fmt(double v) => NumberFormat('0.0').format(v);

  Widget _weightCard() {
    final l = _l;
    if (!_matches(_words('weight', '${l.logKwWeight} kg lb'))) {
      return const SizedBox.shrink();
    }
    final kg = _log.weightKg;
    final lb = kg == null ? null : kgToLb(kg);
    final kgUnit = l.logUnitKg;
    final lbUnit = l.logUnitLb;
    return LogMeasureCard(
      title: l.logCatWeight,
      icon: PhosphorIconsRegular.scales,
      prompt: l.logWeightPrompt,
      clearLabel: l.logClearWeight,
      editLabel: l.logEditWeight,
      value: kg == null ? null : _fmt(_imperial ? lb! : kg),
      unit: _imperial ? lbUnit : kgUnit,
      secondary: kg == null
          ? null
          : (_imperial ? '${_fmt(kg)} $kgUnit' : '${_fmt(lb!)} $lbUnit'),
      onClear: () => _edit(() => _log.weightKg = null),
      chartLabel: l.logViewChart,
      onChart: () => _openChart(Measure.weight),
      onEdit: () async {
        final r = await showMeasurePicker(
          context,
          title: l.logWeightPicker,
          first: (label: kgUnit, min: 30, max: 200),
          second: (label: lbUnit, min: 66, max: 440),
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

  void _openChart(Measure m) => Navigator.of(context).push(
    CupertinoPageRoute<void>(
      builder: (_) => MeasureChartScreen(state: _s, measure: m),
    ),
  );

  double? _lastWeight() {
    final keys = _s.logs.keys.toList()..sort();
    for (final k in keys.reversed) {
      final w = _s.logs[k]?.weightKg;
      if (w != null) return w;
    }
    return null;
  }

  Widget _temperatureCard() {
    final l = _l;
    if (!_matches(_words('temperature', '${l.logKwTemperature} body'))) {
      return const SizedBox.shrink();
    }
    final c = _log.temperatureC;
    final f = c == null ? null : cToF(c);
    return LogMeasureCard(
      title: l.logCatTemperature,
      icon: PhosphorIconsRegular.thermometerSimple,
      prompt: l.logTempPrompt,
      clearLabel: l.logClearTemp,
      editLabel: l.logEditTemp,
      value: c == null ? null : _fmt(_imperial ? f! : c),
      unit: _imperial ? '°F' : '°C',
      secondary: c == null
          ? null
          : (_imperial ? '${_fmt(c)} °C' : '${_fmt(f!)} °F'),
      onClear: () => _edit(() => _log.temperatureC = null),
      chartLabel: l.logViewChart,
      onChart: () => _openChart(Measure.temperature),
      onEdit: () async {
        final r = await showMeasurePicker(
          context,
          title: l.logCatTemperature,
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
    final l = _l;
    final custom = _s.customPills;
    final words = _words('pills', '${l.logKwPills} add pill');
    final ocShown = _visible(
      '$words ${l.logBirthControl} birth control pill',
      pillOptions,
      pillLabel,
    );
    final otherShown = _visible(
      '$words ${l.logOtherPills} other pills',
      custom,
      (_, p) => p,
    );
    if (ocShown.isEmpty && otherShown.isEmpty) {
      return const SizedBox.shrink();
    }
    const caption = TextStyle(
      fontFamily: AppFonts.body,
      fontSize: 13,
      color: Color(0xFF654A5A),
    );
    return LogCard(
      title: l.logCatPills,
      icon: PhosphorIconsRegular.pill,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.logBirthControl, style: caption),
          const SizedBox(height: 6),
          LogChips(
            children: [
              for (final o in pillOptions)
                LogChip(
                  label: pillLabel(l, o),
                  selected: _log.pill == o,
                  onTap: () =>
                      _edit(() => _log.pill = _log.pill == o ? null : o),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(l.logOtherPills, style: caption),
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
                label: custom.isEmpty ? l.logAddPill : l.logEditPills,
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
    if (!_matches(_words('notes'))) return const SizedBox.shrink();
    return LogCard(
      title: _l.logCatNotes,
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
          hintText: _day == _today ? _l.logNotesHintToday : _l.logNotesHintDay,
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
      'discharge',
      PhosphorIconsRegular.dropHalf,
      dischargeOptions,
      _log.discharge,
      (v) => _log.discharge = v,
      label: dischargeLabel,
    ),
    'sex' => _sexCard(),
    'activity' => _activityCard(),
    'other' => _otherCard(),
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
      titles: _titles,
      order: resolveLogOrder(_s.logOrder),
      hidden: _s.logHidden.toSet(),
      locked: lockedLogCategory,
    );
    if (r == null) return;
    await _s.setLogLayout(r.$1, r.$2);
    if (mounted) setState(() {});
  }

  Widget _symptomsCard() => _multi(
    'symptoms',
    PhosphorIconsRegular.bandaids,
    allSymptoms,
    _log.symptoms,
    label: symptomLabel,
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
    'sex',
    PhosphorIconsRegular.heartStraight,
    sexOptions,
    _log.sex,
    label: sexLabel,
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
    'activity',
    PhosphorIconsRegular.personSimpleRun,
    activityOptions,
    _log.activity,
    label: activityLabel,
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

  Widget _otherCard() => _multi(
    'other',
    PhosphorIconsRegular.sparkle,
    otherOptions,
    _log.other,
    label: otherLabel,
    keywords: _l.logKwOther,
    icons: const {
      'Stress': PhosphorIconsRegular.lightning,
      'Poor sleep': PhosphorIconsRegular.moonStars,
      'Travel': PhosphorIconsRegular.airplaneTilt,
      'Illness or injury': PhosphorIconsRegular.firstAidKit,
      'Alcohol': PhosphorIconsRegular.wine,
      'Meditation': PhosphorIconsRegular.flowerLotus,
      'Breathing exercises': PhosphorIconsRegular.wind,
      'Journaling': PhosphorIconsRegular.notebook,
      'Pelvic floor exercises': PhosphorIconsRegular.heartbeat,
    },
  );

  @override
  Widget build(BuildContext context) {
    final l = _l;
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
                // The Row mirrors in Arabic (previous day on the right), so
                // the carets swap to keep pointing outwards.
                LumaIconButton(
                  icon: PhosphorIconsRegular.caretLeft,
                  semanticLabel: l.logPrevDay,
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
                                ? l.commonToday
                                : DateFormat.MMMMEEEEd().format(_day),
                            key: ValueKey(_day),
                            style: AppText.title.copyWith(
                              color: const Color(0xFF5A1F3D),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        if (cycleDay != null)
                          Text(
                            l.logCycleDay(cycleDay),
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
                    semanticLabel: l.logNextDay,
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
                      decoration: InputDecoration(
                        hintText: l.logSearchHint,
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
                      semanticLabel: l.logSearchClear,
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
                        l.logNoMatch(_search.text.trim()),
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
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            4,
                            0,
                            0,
                            6,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  l.logCategories,
                                  style: AppText.titleSmall.copyWith(
                                    color: const Color(0xFF5A1F3D),
                                  ),
                                ),
                              ),
                              LumaPressable(
                                semanticLabel: l.logEditCategories,
                                onPressed: _editLayout,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 10,
                                  ),
                                  child: Text(
                                    l.logEdit,
                                    style: const TextStyle(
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
                label: l.logSaveDay,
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
