import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/widget_sync.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/l10n/generated/app_localizations_ar.dart';
import 'package:cycle_app/l10n/generated/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

final today = dateOnly(DateTime.now());
final en = AppLocalizationsEn();

Future<AppState> load(Map<String, Object> prefs) async {
  SharedPreferences.setMockInitialValues(prefs);
  return AppState.load(await PreferencesAppRepository.create());
}

List<Map<String, String>> days(Map<String, Object> feed) =>
    (feed['days']! as List).cast<Map<String, String>>();

void main() {
  test('cycle: day, phase, countdown, then stops at the estimate', () async {
    final s = await load({
      'onboarded': true,
      'starts': [dateKey(addDays(today, -9))],
      'reminders': '{"discreet": false}',
    });
    final d = days(widgetFeed(state: s, l: en, today: today));
    expect(d.first['d'], dateKey(today));
    expect(d.first['t'], 'Day 10');
    expect(d.first['n'], 'Period in 19 days');
    expect(d.first['s'], isNotEmpty);
    expect(d, hasLength(14));
    expect(d[1]['t'], 'Day 11');

    // Two days before the estimate: only the days that can be known.
    final late = await load({
      'onboarded': true,
      'starts': [dateKey(addDays(today, -26))],
      'reminders': '{"discreet": false}',
    });
    final l = days(widgetFeed(state: late, l: en, today: today));
    expect(l.map((e) => e['n']), [
      'Period in 2 days',
      'Period in 1 day',
      'Period may start today',
    ]);
  });

  test('discreet mode never says "period"', () async {
    final s = await load({
      'onboarded': true,
      'starts': [dateKey(addDays(today, -9))],
    }); // discreet is the default
    final d = days(widgetFeed(state: s, l: en, today: today));
    expect(d.first['n'], 'Next in 19 days');
    expect(d.first['s'], isEmpty);
    expect(
      d.map((e) => e.values.join(' ')).join(' '),
      isNot(contains('eriod')),
    );
  });

  test('pregnancy shows the week, the fruit and the countdown', () async {
    final s = await load({
      'onboarded': true,
      'goal': 'Follow my pregnancy',
      'dueDate': dateKey(addDays(today, 193)),
    });
    final first = days(widgetFeed(state: s, l: en, today: today)).first;
    expect(first['t'], 'Week 12, day 3');
    expect(first['e'], '🥝');
    expect(first['n'], '193 days to go');
  });

  test('no data: no days, an invitation in the app language', () async {
    final s = await load({'onboarded': true});
    final feed = widgetFeed(state: s, l: AppLocalizationsAr(), today: today);
    expect(days(feed), isEmpty);
    expect(feed['empty'], 'افتحي Petaly لتسجيل دورتك');
  });
}
