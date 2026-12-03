import 'package:cycle_app/domain/entities/reminder_settings.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/reminder_planner.dart';
import 'package:cycle_app/application/reminder_sync.dart';
import 'package:cycle_app/l10n/l10n.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';

/// Words a discreet lock screen must never show, per language.
final discreetForbidden = {
  'en': RegExp('period|fertile|pill|ovulat|menstru', caseSensitive: false),
  'fr': RegExp('règles|fertil|pilule|ovulat|menstru', caseSensitive: false),
  'es': RegExp(
    'regla|fértil|fertil|píldora|pastilla|ovulac|menstru',
    caseSensitive: false,
  ),
  'de': RegExp(
    'period|fruchtbar|pille|eisprung|menstru|blutung',
    caseSensitive: false,
  ),
  'it': RegExp('mestru|fertil|pillola|ovulaz|ciclo', caseSensitive: false),
  'nb': RegExp(r'\bmens|fruktbar|pille|eggløsning', caseSensitive: false),
  'ar': RegExp('الدورة|دورت|الخصوبة|حبوب|حبت|حبة|الإباضة|حيض|الطمث'),
};

final _now = DateTime(2026, 12, 1, 12);

CycleEngine _engine({List<int> lengths = const [28, 28, 28], int ago = 10}) {
  var d = addDays(dateOnly(_now), -ago);
  final starts = [d];
  for (final l in lengths.reversed) {
    d = addDays(d, -l);
    starts.insert(0, d);
  }
  return CycleEngine(starts: starts, cycleLength: 28, periodLength: 5);
}

List<PlannedReminder> _plan(
  ReminderSettings s, {
  CycleEngine? engine,
  String goal = 'Track my cycle',
  bool energyMode = false,
  ReminderTexts texts = ReminderTexts.english,
}) => planReminders(
  settings: s,
  engine: engine ?? _engine(),
  goal: goal,
  energyMode: energyMode,
  now: _now,
  texts: texts,
);

void main() {
  test('nothing is scheduled until the user turns something on', () {
    expect(_plan(const ReminderSettings()), isEmpty);
    expect(const ReminderSettings().anyOn, isFalse);
    expect(const ReminderSettings().discreet, isTrue);
  });

  test('period soon fires N days before the likely day, at the set time', () {
    final r = _plan(
      const ReminderSettings(periodSoon: true, cycleMinutes: 8 * 60 + 30),
    ).single;
    // Last start 10 days ago, 28-day cycles: likely in 18 days.
    expect(r.id, ReminderIds.periodSoon);
    expect(r.at, DateTime(2026, 12, 17, 8, 30)); // 19th minus 2 days
    expect(r.title, 'Petaly'); // discreet by default
  });

  test('a wide window warns before its first day', () {
    final r = _plan(
      const ReminderSettings(periodSoon: true, discreet: false),
      engine: _engine(lengths: const [24, 41, 30]),
    ).single;
    final w = _engine(lengths: const [24, 41, 30]).nextWindow!;
    expect(
      r.at,
      DateTime(w.earliest.year, w.earliest.month, w.earliest.day - 2, 9),
    );
    expect(r.title, 'Your period may start soon');
  });

  test('daily reminders repeat at their own times', () {
    final list = _plan(
      const ReminderSettings(
        dailyLog: true,
        dailyLogMinutes: 20 * 60,
        pill: true,
        pillMinutes: 7 * 60,
      ),
    );
    expect(list.map((r) => r.id), [ReminderIds.dailyLog, ReminderIds.pill]);
    expect(list.first.dailyMinutes, 20 * 60);
    expect(list.last.dailyMinutes, 7 * 60);
    expect(list.every((r) => r.at == null), isTrue);
  });

  test('pregnancy keeps daily reminders but no cycle ones', () {
    final list = _plan(
      const ReminderSettings(periodSoon: true, periodStart: true, pill: true),
      goal: 'Follow my pregnancy',
    );
    expect(list.map((r) => r.id), [ReminderIds.pill]);
  });

  test('no estimate yet: no cycle reminders', () {
    final list = _plan(
      const ReminderSettings(periodSoon: true, fertile: true),
      engine: CycleEngine(starts: const [], cycleLength: 28, periodLength: 5),
    );
    expect(list, isEmpty);
  });

  test('past moments are skipped; energy mode skips fertile', () {
    final late = _plan(
      const ReminderSettings(periodStart: true, fertile: true),
      engine: _engine(ago: 30), // likely day already passed
    );
    expect(late, isEmpty);
    final energy = _plan(
      const ReminderSettings(fertile: true),
      engine: _engine(ago: 2),
      energyMode: true,
    );
    expect(energy, isEmpty);
  });

  test('explicit text names the period; discreet text never does', () {
    final words = RegExp('period|fertile|pill|ovulat', caseSensitive: false);
    final discreet = _plan(
      const ReminderSettings(
        periodSoon: true,
        periodStart: true,
        fertile: true,
        pill: true,
        dailyLog: true,
      ),
      engine: _engine(ago: 2),
    );
    expect(discreet, hasLength(5));
    for (final r in discreet) {
      expect(words.hasMatch('${r.title} ${r.body}'), isFalse, reason: '$r');
    }
  });

  test('discreet text never names the period in any language', () {
    const all = ReminderSettings(
      periodSoon: true,
      periodStart: true,
      fertile: true,
      pill: true,
      dailyLog: true,
    );
    for (final code in supportedLanguageCodes) {
      final texts = reminderTextsOf(lookupAppLocalizations(Locale(code)));
      final words = discreetForbidden[code]!;
      final discreet = _plan(all, engine: _engine(ago: 2), texts: texts);
      expect(discreet, hasLength(5), reason: code);
      for (final r in discreet) {
        expect(r.title, 'Petaly', reason: '$code $r');
        expect(words.hasMatch(r.body), isFalse, reason: '$code $r');
      }
      // The explicit wording does name it, so the check has teeth.
      final explicit = _plan(
        const ReminderSettings(periodSoon: true, discreet: false),
        engine: _engine(ago: 2),
        texts: texts,
      ).single;
      expect(words.hasMatch(explicit.title), isTrue, reason: code);
      expect(texts.trialQuiet, isNot(contains(texts.trialTitle)));
    }
  });

  test('settings survive JSON', () {
    const s = ReminderSettings(pill: true, pillMinutes: 450, discreet: false);
    expect(ReminderSettings.fromJson(s.toJson()), s);
  });
}
