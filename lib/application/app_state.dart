import 'package:flutter/foundation.dart';

import 'package:cycle_app/domain/entities/app_data.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/repositories/app_repository.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

/// App-wide state, persisted locally (all data stays on the device).
class AppState extends ChangeNotifier {
  AppState._(this._repository);

  final AppRepository _repository;

  bool onboarded = false;
  String displayName = '';
  String goal = '';
  String tryingDuration = '';
  String tryingFeeling = '';
  String tryingTiming = '';
  DateTime? dueDate;
  bool energyMode = false;
  int moveMinutes = 20;
  String foodStyle = 'Everything';
  bool remindersOptIn = false;
  List<String> healthGoals = [];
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

  static Future<AppState> load(AppRepository repository) async {
    final s = AppState._(repository);
    s._read(await repository.load());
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

  void _read(AppData data) {
    displayName = data.displayName;
    dueDate = data.dueDate;
    tryingDuration = data.tryingDuration;
    tryingFeeling = data.tryingFeeling;
    tryingTiming = data.tryingTiming;
    goal = data.goal;
    onboarded = data.onboarded;
    cycleLength = data.cycleLength;
    periodLength = data.periodLength;
    periodStarts = List.of(data.periodStarts);
    energyMode = data.energyMode;
    moveMinutes = data.moveMinutes;
    foodStyle = data.foodStyle;
    remindersOptIn = data.remindersOptIn;
    healthGoals = List.of(data.healthGoals);
    _plans = data.plans.map(
      (key, value) => MapEntry(key, Map<String, dynamic>.from(value as Map)),
    );
    logs = Map.of(data.logs);
  }

  Future<void> _save() => _repository.save(
    AppData(
      displayName: displayName,
      dueDate: dueDate,
      tryingDuration: tryingDuration,
      tryingFeeling: tryingFeeling,
      tryingTiming: tryingTiming,
      goal: goal,
      onboarded: onboarded,
      cycleLength: cycleLength,
      periodLength: periodLength,
      periodStarts: List.of(periodStarts),
      energyMode: energyMode,
      moveMinutes: moveMinutes,
      foodStyle: foodStyle,
      remindersOptIn: remindersOptIn,
      healthGoals: List.of(healthGoals),
      plans: _plans.map(
        (key, value) => MapEntry(key, Map<String, dynamic>.from(value as Map)),
      ),
      logs: logs.map(
        (key, log) => MapEntry(
          key,
          DayLog(
            flow: log.flow,
            mood: log.mood,
            ovulationTest: log.ovulationTest,
            symptoms: Set.of(log.symptoms),
            note: log.note,
          ),
        ),
      ),
    ),
  );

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
    String tryingFeeling = '',
    String tryingTiming = '',
    DateTime? dueDate,
    bool energyMode = false,
    int moveMinutes = 20,
    String foodStyle = 'Everything',
    bool remindersOptIn = false,
    List<String> healthGoals = const [],
    required int cycle,
    required int period,
  }) {
    cycleLength = cycle;
    periodLength = period;
    this.displayName = displayName.trim();
    this.goal = goal;
    this.dueDate = goal == 'Follow my pregnancy' ? dueDate : null;
    this.tryingDuration = goal == 'Trying to conceive' ? tryingDuration : '';
    this.tryingFeeling = goal == 'Trying to conceive' ? tryingFeeling : '';
    this.tryingTiming = goal == 'Trying to conceive' ? tryingTiming : '';
    this.energyMode = energyMode || lastPeriod == null;
    this.moveMinutes = moveMinutes;
    this.foodStyle = foodStyle;
    this.remindersOptIn = remindersOptIn;
    this.healthGoals = List.of(healthGoals);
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
    tryingFeeling = '';
    tryingTiming = '';
    dueDate = null;
    energyMode = false;
    moveMinutes = 20;
    foodStyle = 'Everything';
    remindersOptIn = false;
    healthGoals = [];
    _plans = {};
    cycleLength = 28;
    periodLength = 5;
    periodStarts = [];
    logs = {};
    await _pendingSave;
    await _repository.clear();
    notifyListeners();
  }
}
