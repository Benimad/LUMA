import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'cycle_engine.dart';

/// Mood key (stored) -> label (shown). Keys stay stable so saved logs keep
/// working; 'sad' is shown as "Low" per DESIGN.md.
const moods = {
  'calm': 'Calm',
  'happy': 'Happy',
  'sad': 'Low',
  'irritable': 'Irritable',
  'anxious': 'Anxious',
};

/// Label for a stored mood key, falling back to the key itself.
String moodLabel(String key) =>
    moods[key] ?? '${key[0].toUpperCase()}${key.substring(1)}';

const symptomList = [
  'Cramps',
  'Headache',
  'Bloating',
  'Fatigue',
  'Acne',
  'Back pain',
  'Nausea',
  'Cravings',
];

class DayLog {
  DayLog({
    this.ovulationTest,
    this.flow = 0,
    this.mood,
    Set<String>? symptoms,
    this.note = '',
  }) : symptoms = symptoms ?? {};

  int flow; // 0 none, 1 light, 2 medium, 3 heavy
  String? mood;
  String? ovulationTest;
  Set<String> symptoms;
  String note;

  bool get isEmpty =>
      flow == 0 &&
      ovulationTest == null &&
      mood == null &&
      symptoms.isEmpty &&
      note.trim().isEmpty;

  Map<String, dynamic> toJson() => {
    'flow': flow,
    'ovulationTest': ovulationTest,
    'mood': mood,
    'symptoms': symptoms.toList(),
    'note': note,
  };

  factory DayLog.fromJson(Map<String, dynamic> j) => DayLog(
    ovulationTest: j['ovulationTest'] as String?,
    flow: j['flow'] as int? ?? 0,
    mood: j['mood'] as String?,
    symptoms: ((j['symptoms'] as List?) ?? []).cast<String>().toSet(),
    note: j['note'] as String? ?? '',
  );
}

/// App-wide state, persisted locally (all data stays on the device).
class AppState extends ChangeNotifier {
  AppState._(this._p);

  final SharedPreferences _p;

  bool onboarded = false;
  String displayName = '';
  String goal = '';
  String tryingDuration = '';
  DateTime? dueDate;
  bool energyMode = false;
  int moveMinutes = 20;
  String foodStyle = 'Everything';
  Map<String, dynamic> _plans = {};

  Map<String, dynamic> _plan(DateTime day) =>
      _plans.putIfAbsent(dateKey(day), () => <String, dynamic>{})
          as Map<String, dynamic>;

  int? energyFor(DateTime day) => _plans[dateKey(day)]?['energy'] as int?;
  int planSwap(DateTime day, String slot) =>
      _plans[dateKey(day)]?['swap_$slot'] as int? ?? 0;
  bool planDone(DateTime day, String slot) =>
      _plans[dateKey(day)]?['done_$slot'] == true;

  Future<void> setEnergy(DateTime day, int value) {
    if (energyFor(day) == value) return Future.value();
    final plan = _plan(day);
    plan.clear();
    plan['energy'] = value;
    return _commit();
  }

  Future<void> swapPlan(DateTime day, String slot) {
    final plan = _plan(day);
    plan['swap_$slot'] = planSwap(day, slot) + 1;
    plan.remove('done_$slot');
    return _commit();
  }

  Future<void> togglePlanDone(DateTime day, String slot) {
    _plan(day)['done_$slot'] = !planDone(day, slot);
    return _commit();
  }

  int cycleLength = 28;
  int periodLength = 5;
  List<DateTime> periodStarts = [];
  Map<String, DayLog> logs = {};

  static Future<AppState> load() async {
    final s = AppState._(await SharedPreferences.getInstance());
    s._read();
    return s;
  }

  CycleEngine get engine => CycleEngine(
    starts: periodStarts,
    estimatesEnabled: !energyMode && goal != 'Follow my pregnancy',
    cycleLength: cycleLength,
    periodLength: periodLength,
  );

  DayLog? logFor(DateTime d) => logs[dateKey(d)];

  bool isPeriodStart(DateTime d) =>
      periodStarts.any((s) => diffDays(s, d) == 0);

  void _read() {
    displayName = _p.getString('displayName') ?? '';
    dueDate = DateTime.tryParse(_p.getString('dueDate') ?? '');
    tryingDuration = _p.getString('tryingDuration') ?? '';
    goal = _p.getString('goal') ?? '';
    onboarded = _p.getBool('onboarded') ?? false;
    cycleLength = _p.getInt('cycleLength') ?? 28;
    periodLength = _p.getInt('periodLength') ?? 5;
    periodStarts =
        (_p.getStringList('starts') ?? [])
            .map((e) => dateOnly(DateTime.parse(e)))
            .toList()
          ..sort();
    energyMode = _p.getBool('energyMode') ?? false;
    moveMinutes = _p.getInt('moveMinutes') ?? 20;
    foodStyle = _p.getString('foodStyle') ?? 'Everything';
    _plans = jsonDecode(_p.getString('plans') ?? '{}') as Map<String, dynamic>;
    final raw = _p.getString('logs');
    if (raw != null) {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      logs = m.map(
        (k, v) =>
            MapEntry(k, DayLog.fromJson(Map<String, dynamic>.from(v as Map))),
      );
    }
  }

  Future<void> _save() async {
    await _p.setString('displayName', displayName);
    await _p.setString('goal', goal);
    await _p.setString('tryingDuration', tryingDuration);
    if (dueDate == null) {
      await _p.remove('dueDate');
    } else {
      await _p.setString('dueDate', dateKey(dueDate!));
    }
    await _p.setBool('energyMode', energyMode);
    await _p.setInt('moveMinutes', moveMinutes);
    await _p.setString('foodStyle', foodStyle);
    await _p.setString('plans', jsonEncode(_plans));
    await _p.setBool('onboarded', onboarded);
    await _p.setInt('cycleLength', cycleLength);
    await _p.setInt('periodLength', periodLength);
    await _p.setStringList('starts', periodStarts.map(dateKey).toList());
    await _p.setString(
      'logs',
      jsonEncode(logs.map((k, v) => MapEntry(k, v.toJson()))),
    );
  }

  Future<void> _pendingSave = Future.value();

  Future<void> _commit() {
    notifyListeners();
    final save = _pendingSave.then((_) => _save());
    _pendingSave = save.catchError((Object _) {});
    return save;
  }

  Future<void> completeOnboarding({
    DateTime? lastPeriod,
    String displayName = '',
    String goal = '',
    String tryingDuration = '',
    DateTime? dueDate,
    bool energyMode = false,
    int moveMinutes = 20,
    String foodStyle = 'Everything',
    required int cycle,
    required int period,
  }) {
    cycleLength = cycle;
    periodLength = period;
    this.displayName = displayName.trim();
    this.goal = goal;
    this.dueDate = goal == 'Follow my pregnancy' ? dueDate : null;
    this.tryingDuration = goal == 'Trying to conceive' ? tryingDuration : '';
    this.energyMode = energyMode || lastPeriod == null;
    this.moveMinutes = moveMinutes;
    this.foodStyle = foodStyle;
    periodStarts = lastPeriod == null ? [] : [dateOnly(lastPeriod)];
    onboarded = true;
    return _commit();
  }

  Future<void> changeGoal(String value) {
    goal = value;
    return _commit();
  }

  Future<void> updateDueDate(DateTime? value) {
    dueDate = value == null ? null : dateOnly(value);
    return _commit();
  }

  Future<void> updateSettings({required int cycle, required int period}) {
    cycleLength = cycle;
    periodLength = period;
    return _commit();
  }

  Future<void> updatePlanPreferences({
    int? minutes,
    String? diet,
    bool? useEnergy,
  }) {
    moveMinutes = minutes ?? moveMinutes;
    foodStyle = diet ?? foodStyle;
    energyMode = useEnergy ?? energyMode;
    final today = _plans[dateKey(DateTime.now())] as Map<String, dynamic>?;
    today?.removeWhere((key, _) => key != 'energy');
    return _commit();
  }

  Future<void> addPeriodStart(DateTime d) {
    d = dateOnly(d);
    if (!isPeriodStart(d)) {
      periodStarts = [...periodStarts, d]..sort();
    }
    return _commit();
  }

  Future<void> removePeriodStart(DateTime d) {
    periodStarts = periodStarts.where((s) => diffDays(s, d) != 0).toList();
    return _commit();
  }

  Future<void> saveLog(DateTime d, DayLog log) {
    if (log.isEmpty) {
      logs.remove(dateKey(d));
    } else {
      logs[dateKey(d)] = log;
    }
    return _commit();
  }

  Future<void> resetAll() async {
    onboarded = false;
    displayName = '';
    goal = '';
    tryingDuration = '';
    dueDate = null;
    energyMode = false;
    moveMinutes = 20;
    foodStyle = 'Everything';
    _plans = {};
    cycleLength = 28;
    periodLength = 5;
    periodStarts = [];
    logs = {};
    await _pendingSave;
    await _p.clear();
    notifyListeners();
  }
}
