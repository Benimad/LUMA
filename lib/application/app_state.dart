import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:cycle_app/data/billing/billing_service.dart';

import 'package:cycle_app/domain/entities/app_data.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/entities/reminder_settings.dart';
import 'package:cycle_app/domain/repositories/app_repository.dart';
import 'package:cycle_app/domain/services/ask_context.dart' show freeAsksPerDay;
import 'package:cycle_app/domain/services/cycle_engine.dart';

/// App-wide state, persisted locally (all data stays on the device).
class AppState extends ChangeNotifier {
  AppState._(this._repository, this._billing) {
    _billingSubscription = _billing.changes.listen((status) {
      if (_disposed) return;
      _billingRevision++;
      billingStatus = status;
      notifyListeners();
    });
  }

  final AppRepository _repository;
  final BillingService _billing;
  late final StreamSubscription<BillingStatus> _billingSubscription;
  BillingStatus billingStatus = const BillingStatus();
  List<BillingPlan> billingPlans = const [];
  bool billingBusy = false;

  /// Diagnostic English text of the last billing problem (store message).
  /// Screens show [billingIssue] in the user's language instead.
  String? billingError;

  /// What went wrong with the last billing action, for the UI to word.
  BillingIssue? billingIssue;
  bool _paywallShown = false;

  /// Set when onboarding just finished: the Shell opens the paywall once,
  /// right after the dashboard appears (closable, never on later launches).
  bool welcomePaywallPending = false;
  bool _disposed = false;
  int _billingRevision = 0;
  bool get isPremium => billingStatus.isPremium;

  /// Logging and other free features never call this gate. It only stops a
  /// second paywall opening on top of one already showing: [releasePaywall]
  /// runs when it closes, so every later tap opens it again (App Review
  /// 3.1.1: the reviewer must always be able to reach the purchases).
  bool claimPaywall() {
    if (_paywallShown || isPremium) return false;
    _paywallShown = true;
    return true;
  }

  void releasePaywall() => _paywallShown = false;

  Future<void> refreshBilling() => _billingAction(() async {
    // Refresh entitlement first: an offerings failure must not hide ownership.
    final revision = _billingRevision;
    final status = await _billing.status().timeout(const Duration(seconds: 7));
    if (_disposed) return;
    // A store listener may have delivered a newer purchase while this read
    // was in flight. Never replace it with an older response.
    if (revision == _billingRevision) billingStatus = status;
    final plans = await _billing.plans().timeout(const Duration(seconds: 7));
    if (_disposed) return;
    billingPlans = List.unmodifiable(plans);
  });

  Future<void> purchasePremium(BillingPlan plan) => _billingAction(() async {
    final status = await _billing.purchase(plan);
    if (_disposed) return;
    billingStatus = status;
    if (!isPremium) _fail(BillingIssue.processing);
  }, failure: BillingIssue.purchaseFailed);

  Future<void> restorePurchases() => _billingAction(() async {
    final status = await _billing.restore();
    if (_disposed) return;
    billingStatus = status;
    if (!isPremium) _fail(BillingIssue.notFound);
  }, failure: BillingIssue.restoreFailed);

  void _fail(BillingIssue issue, [String? detail]) {
    billingIssue = issue;
    billingError = detail ?? issue.english;
  }

  Future<void> _billingAction(
    Future<void> Function() action, {
    BillingIssue failure = BillingIssue.unreachable,
  }) async {
    if (_disposed || billingBusy) return;
    billingBusy = true;
    billingError = null;
    billingIssue = null;
    notifyListeners();
    try {
      await action();
    } on BillingException catch (e) {
      if (!_disposed && !e.cancelled) {
        _fail(
          _billing is UnavailableBillingService
              ? BillingIssue.unavailable
              : failure,
          e.message,
        );
      }
    } catch (e) {
      debugPrint('Billing action failed: $e');
      if (!_disposed) _fail(BillingIssue.unreachable);
    } finally {
      billingBusy = false;
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _billingSubscription.cancel();
    _billing.dispose();
    super.dispose();
  }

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
  bool imperialUnits = false;
  List<String> logOrder = [];
  List<String> logHidden = [];

  /// Messages threads already opened (newest last, capped).
  List<String> readThreads = [];

  bool isThreadRead(String id) => readThreads.contains(id);

  /// 7-day program (DESIGN.md 36): the one in progress and the days done
  /// (one step per calendar day; a missed day never resets it).
  String programId = '';
  List<String> programDone = [];

  bool get programActive => programId.isNotEmpty;
  int get programDayNumber => (programDone.length + 1).clamp(1, 7);
  bool get programComplete => programDone.length >= 7;
  bool programDoneOn(DateTime day) => programDone.contains(dateKey(day));

  Future<void> startProgram(String id) {
    programId = id;
    programDone = [];
    return _commit();
  }

  Future<void> markProgramDone(DateTime day) {
    if (!programActive || programComplete || programDoneOn(day)) {
      return Future.value();
    }
    programDone = [...programDone, dateKey(day)];
    return _commit();
  }

  Future<void> stopProgram() {
    programId = '';
    programDone = [];
    return _commit();
  }

  /// Marks several ids read at once (the notifications centre).
  Future<void> markAllRead(Iterable<String> ids) {
    final fresh = ids.where((id) => !readThreads.contains(id)).toList();
    if (fresh.isEmpty) return Future.value();
    readThreads = [...readThreads, ...fresh];
    if (readThreads.length > 200) {
      readThreads = readThreads.sublist(readThreads.length - 200);
    }
    return _commit();
  }

  Future<void> markThreadRead(String id) {
    if (readThreads.contains(id)) return Future.value();
    readThreads = [...readThreads, id];
    if (readThreads.length > 200) {
      readThreads = readThreads.sublist(readThreads.length - 200);
    }
    return _commit();
  }

  List<String> customPills = [];
  ReminderSettings reminders = const ReminderSettings();

  /// Language chosen in Settings; null follows the phone (see CycleApp).
  String? localeCode;

  /// Profile picture key (see profileAvatars); null shows the initial.
  String? avatar;

  /// Messages / Ask Petaly: consent and the free daily question counter.
  bool aiConsent = false;
  String _askDay = '';
  int _askCount = 0;

  int get asksToday => _askDay == dateKey(DateTime.now()) ? _askCount : 0;

  /// Premium has no daily limit; free users get [freeAsksPerDay].
  bool get canAsk => isPremium || asksToday < freeAsksPerDay;

  Future<void> setAiConsent(bool value) {
    aiConsent = value;
    return _commit();
  }

  /// Counts one answered question for today.
  Future<void> recordAsk() {
    final today = dateKey(DateTime.now());
    _askCount = _askDay == today ? _askCount + 1 : 1;
    _askDay = today;
    return _commit();
  }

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
  Set<DateTime> _periodDays = {};
  Set<DateTime> get periodDays => Set.unmodifiable(_periodDays);
  bool isPeriodDay(DateTime day) => _periodDays.contains(dateOnly(day));

  void _derivePeriodStarts() {
    periodStarts =
        _periodDays.where((d) => !_periodDays.contains(addDays(d, -1))).toList()
          ..sort();
  }

  Map<String, DayLog> logs = {};

  static Future<AppState> load(
    AppRepository repository, {
    BillingService billing = const UnavailableBillingService(),
  }) async {
    final s = AppState._(repository, billing);
    s._read(await repository.load());
    return s;
  }

  /// Reads everything again from storage (after a backup restore).
  Future<void> reload() async {
    await _pendingSave;
    _read(await _repository.load());
    notifyListeners();
  }

  /// Something the user logged or set up (decides restore vs. keep).
  bool get hasUserData =>
      onboarded || logs.isNotEmpty || periodStarts.isNotEmpty;

  CycleEngine get engine => CycleEngine(
    starts: periodStarts,
    estimatesEnabled: !energyMode && goal != 'Follow my pregnancy',
    cycleLength: cycleLength,
    periodLength: periodLength,
    periodDays: _periodDays.toList(),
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
    imperialUnits = data.imperialUnits;
    logOrder = List.of(data.logOrder);
    logHidden = List.of(data.logHidden);
    readThreads = List.of(data.readThreads);
    programId = data.programId;
    programDone = List.of(data.programDone);
    customPills = List.of(data.customPills);
    reminders = data.reminders;
    localeCode = data.localeCode;
    avatar = data.avatar;
    aiConsent = data.aiConsent;
    _askDay = data.askDay;
    _askCount = data.askCount;
    _plans = data.plans.map(
      (key, value) => MapEntry(key, Map<String, dynamic>.from(value as Map)),
    );
    logs = Map.of(data.logs);
    final today = dateOnly(DateTime.now());
    _periodDays =
        data.periodDays?.map(dateOnly).toSet() ??
        {
          for (final start in data.periodStarts)
            for (var i = 0; i < data.periodLength; i++)
              if (!addDays(start, i).isAfter(today)) addDays(start, i),
          for (final entry in logs.entries)
            if (entry.value.flow > 0) dateOnly(DateTime.parse(entry.key)),
        };
    _derivePeriodStarts();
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
      periodDays: _periodDays.toList()..sort(),
      energyMode: energyMode,
      moveMinutes: moveMinutes,
      foodStyle: foodStyle,
      remindersOptIn: remindersOptIn,
      healthGoals: List.of(healthGoals),
      imperialUnits: imperialUnits,
      logOrder: List.of(logOrder),
      logHidden: List.of(logHidden),
      readThreads: List.of(readThreads),
      programId: programId,
      programDone: List.of(programDone),
      customPills: List.of(customPills),
      reminders: reminders,
      localeCode: localeCode,
      avatar: avatar,
      aiConsent: aiConsent,
      askDay: _askDay,
      askCount: _askCount,
      plans: _plans.map(
        (key, value) => MapEntry(key, Map<String, dynamic>.from(value as Map)),
      ),
      logs: logs.map((key, log) => MapEntry(key, log.copy())),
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
    // "Enable Notifications" in onboarding turns on the cycle reminders;
    // the phone asks for permission when the flow finishes.
    if (remindersOptIn && !reminders.anyOn) {
      reminders = reminders.copyWith(periodSoon: true, periodStart: true);
    }
    this.healthGoals = List.of(healthGoals);
    periodStarts = lastPeriod == null ? [] : [dateOnly(lastPeriod)];
    _periodDays = {
      if (lastPeriod != null)
        for (var i = 0; i < period; i++)
          if (!addDays(
            dateOnly(lastPeriod),
            i,
          ).isAfter(dateOnly(DateTime.now())))
            addDays(dateOnly(lastPeriod), i),
    };
    _derivePeriodStarts();
    welcomePaywallPending = !isPremium;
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
    if (d.isAfter(dateOnly(DateTime.now()))) return Future.value();
    final log = logFor(d)?.copy() ?? DayLog();
    if (log.flow == 0) log.flow = 1;
    return saveLog(d, log);
  }

  Future<void> removePeriodStart(DateTime d) {
    final log = logFor(d)?.copy() ?? DayLog();
    log.flow = 0;
    return saveLog(d, log, periodDay: false);
  }

  /// Saves a day. Flow > 0 marks it as a period day. Only an explicit
  /// [periodDay] = false (the day sheet's "None") unmarks it: a mood or a
  /// symptom saved without flow must never erase a logged period.
  Future<void> saveLog(DateTime d, DayLog log, {bool? periodDay}) {
    d = dateOnly(d);
    if (d.isAfter(dateOnly(DateTime.now()))) return Future.value();
    if (periodDay ?? log.flow > 0) {
      _periodDays.add(d);
    } else if (periodDay == false) {
      _periodDays.remove(d);
    }
    _derivePeriodStarts();
    if (log.isEmpty) {
      logs.remove(dateKey(d));
    } else {
      logs[dateKey(d)] = log;
    }
    return _commit();
  }

  /// Saves an editing draft together. A rejected write restores the old view.
  Future<void> replacePeriodDays(Set<DateTime> days) async {
    final today = dateOnly(DateTime.now());
    final next = days.map(dateOnly).toSet();
    if (next.any((d) => d.isAfter(today))) {
      throw ArgumentError('Future days cannot be logged.');
    }
    final oldDays = _periodDays;
    final oldLogs = Map<String, DayLog>.of(logs);
    for (final day in {...oldDays, ...next}) {
      if (oldDays.contains(day) == next.contains(day)) continue;
      final log = logFor(day)?.copy() ?? DayLog();
      log.flow = next.contains(day) ? (log.flow > 0 ? log.flow : 1) : 0;
      if (log.isEmpty) {
        logs.remove(dateKey(day));
      } else {
        logs[dateKey(day)] = log;
      }
    }
    _periodDays = next;
    _derivePeriodStarts();
    try {
      await _commit();
    } catch (_) {
      _periodDays = oldDays;
      logs = oldLogs;
      _derivePeriodStarts();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> setAvatar(String? key) {
    if (key == avatar) return Future.value();
    avatar = key;
    return _commit();
  }

  /// Name shown in greetings (trimmed, at most 40 characters).
  Future<void> setDisplayName(String value) {
    final v = value.trim();
    final name = v.length > 40 ? v.substring(0, 40) : v;
    if (name == displayName) return Future.value();
    displayName = name;
    return _commit();
  }

  /// null = follow the phone's language.
  Future<void> setLocale(String? code) {
    if (code == localeCode) return Future.value();
    localeCode = code;
    return _commit();
  }

  Future<void> setReminders(ReminderSettings value) {
    if (value == reminders) return Future.value();
    reminders = value;
    return _commit();
  }

  Future<void> setImperialUnits(bool value) {
    imperialUnits = value;
    return _commit();
  }

  /// Saves the daily log layout chosen in "Edit categories".
  Future<void> setLogLayout(List<String> order, Set<String> hidden) {
    logOrder = List.of(order);
    logHidden = hidden.toList();
    return _commit();
  }

  /// Adds a pill to "Other pills" (trimmed, no duplicates, max 30 chars).
  Future<void> addCustomPill(String name) {
    final n = name.trim();
    if (n.isEmpty || n.length > 30 || customPills.contains(n)) {
      return Future.value();
    }
    customPills = [...customPills, n];
    return _commit();
  }

  /// Removes a pill from the list; past logs keep their history.
  Future<void> removeCustomPill(String name) {
    customPills = customPills.where((p) => p != name).toList();
    return _commit();
  }

  Future<void> resetAll() async {
    onboarded = false;
    localeCode = null;
    avatar = null;
    aiConsent = false;
    _askDay = '';
    _askCount = 0;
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
    imperialUnits = false;
    logOrder = [];
    logHidden = [];
    readThreads = [];
    programId = '';
    programDone = [];
    customPills = [];
    reminders = const ReminderSettings();
    _plans = {};
    cycleLength = 28;
    periodLength = 5;
    periodStarts = [];
    _periodDays = {};
    logs = {};
    await _pendingSave;
    await _repository.clear();
    notifyListeners();
  }
}

/// Billing problems the screens word in the user's language (AppState holds
/// no UI text). [english] is only a diagnostic fallback.
enum BillingIssue {
  processing(
    'Your purchase is still processing. Try restoring purchases shortly.',
  ),
  notFound('No active Premium subscription was found for this store account.'),
  unreachable("Couldn't reach the store. Check your connection and try again."),
  purchaseFailed("Couldn't complete the purchase. Try again."),
  restoreFailed(
    "Couldn't restore purchases. Check your connection and try again.",
  ),
  unavailable(
    'Purchases are not available on this device yet. Try again later.',
  );

  const BillingIssue(this.english);
  final String english;
}
