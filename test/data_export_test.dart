import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/export/data_export.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('CSV has one row per day, quotes commas, keeps every field', () async {
    SharedPreferences.setMockInitialValues({});
    final s = await AppState.load(await PreferencesAppRepository.create());
    await s.addPeriodStart(DateTime(2026, 11, 2));
    await s.saveLog(
      DateTime(2026, 11, 3),
      DayLog(
        flow: 2,
        moods: {'calm', 'happy'},
        symptoms: {'Cramps'},
        note: 'tired, "a bit" low',
        water: 5,
        weightKg: 61.2,
      ),
    );
    final lines = buildLogsCsv(s).trim().split('\n');
    expect(lines.first, startsWith('date,period_start,flow,moods'));
    expect(lines, hasLength(3)); // header, the start day, the logged day
    expect(lines[1], startsWith('2026-11-02,yes,'));
    expect(lines[2], contains('medium'));
    expect(lines[2], contains('"calm; happy"'));
    expect(lines[2], contains('"tired, ""a bit"" low"'));
    expect(lines[2], contains('61.2'));
  });

  test('JSON backup holds the profile, starts and logs', () async {
    SharedPreferences.setMockInitialValues({'onboarded': true});
    final s = await AppState.load(await PreferencesAppRepository.create());
    await s.addCustomPill('Iron');
    await s.saveLog(DateTime(2026, 11, 3), DayLog(pills: {'Iron'}));
    final json =
        jsonDecode(buildFullJson(s, now: DateTime.utc(2026, 12, 1)))
            as Map<String, dynamic>;
    expect(json['app'], 'Petaly');
    expect(json['profile']['customPills'], ['Iron']);
    expect(json['logs']['2026-11-03']['pills'], ['Iron']);
    final back = DayLog.fromJson(
      Map<String, dynamic>.from(json['logs']['2026-11-03'] as Map),
    );
    expect(back.pills, {'Iron'});
  });
}
