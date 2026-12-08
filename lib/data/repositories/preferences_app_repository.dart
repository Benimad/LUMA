import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:cycle_app/domain/entities/app_data.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/entities/reminder_settings.dart';
import 'package:cycle_app/domain/repositories/app_repository.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

DayLog _decodeLog(Map<String, dynamic> json) => DayLog.fromJson(json);

Map<String, dynamic> _encodeLog(DayLog log) => log.toJson();

/// Stores data using the original preference keys so existing installs load.
class PreferencesAppRepository implements AppRepository {
  PreferencesAppRepository(this._preferences);

  final SharedPreferences _preferences;

  static Future<PreferencesAppRepository> create() async =>
      PreferencesAppRepository(await SharedPreferences.getInstance());

  @override
  Future<AppData> load() async {
    final rawLogs = _preferences.getString('logs');
    final decodedLogs = rawLogs == null
        ? <String, dynamic>{}
        : jsonDecode(rawLogs) as Map<String, dynamic>;
    final starts =
        (_preferences.getStringList('starts') ?? [])
            .map((value) => dateOnly(DateTime.parse(value)))
            .toList()
          ..sort();
    return AppData(
      displayName: _preferences.getString('displayName') ?? '',
      dueDate: DateTime.tryParse(_preferences.getString('dueDate') ?? ''),
      tryingDuration: _preferences.getString('tryingDuration') ?? '',
      tryingFeeling: _preferences.getString('tryingFeeling') ?? '',
      tryingTiming: _preferences.getString('tryingTiming') ?? '',
      goal: _preferences.getString('goal') ?? '',
      onboarded: _preferences.getBool('onboarded') ?? false,
      cycleLength: _preferences.getInt('cycleLength') ?? 28,
      periodLength: _preferences.getInt('periodLength') ?? 5,
      periodStarts: starts,
      periodDays: _preferences
          .getStringList('periodDays')
          ?.map(DateTime.parse)
          .toList(),
      energyMode: _preferences.getBool('energyMode') ?? false,
      moveMinutes: _preferences.getInt('moveMinutes') ?? 20,
      foodStyle: _preferences.getString('foodStyle') ?? 'Everything',
      remindersOptIn: _preferences.getBool('remindersOptIn') ?? false,
      healthGoals: _preferences.getStringList('healthGoals') ?? const [],
      imperialUnits: _preferences.getBool('imperialUnits') ?? false,
      logOrder: _preferences.getStringList('logOrder') ?? const [],
      logHidden: _preferences.getStringList('logHidden') ?? const [],
      readThreads: _preferences.getStringList('readThreads') ?? const [],
      programId: _preferences.getString('programId') ?? '',
      programDone: _preferences.getStringList('programDone') ?? const [],
      customPills: _preferences.getStringList('customPills') ?? const [],
      localeCode: _preferences.getString('locale'),
      avatar: _preferences.getString('avatar'),
      aiConsent: _preferences.getBool('aiConsent') ?? false,
      askDay: _preferences.getString('askDay') ?? '',
      askCount: _preferences.getInt('askCount') ?? 0,
      reminders: ReminderSettings.fromJson(
        jsonDecode(_preferences.getString('reminders') ?? '{}')
            as Map<String, dynamic>,
      ),
      plans:
          jsonDecode(_preferences.getString('plans') ?? '{}')
              as Map<String, dynamic>,
      logs: decodedLogs.map(
        (key, value) =>
            MapEntry(key, _decodeLog(Map<String, dynamic>.from(value as Map))),
      ),
    );
  }

  @override
  Future<void> save(AppData data) async {
    await _preferences.setString('displayName', data.displayName);
    await _preferences.setString('goal', data.goal);
    await _preferences.setString('tryingDuration', data.tryingDuration);
    await _preferences.setString('tryingFeeling', data.tryingFeeling);
    await _preferences.setString('tryingTiming', data.tryingTiming);
    if (data.dueDate == null) {
      await _preferences.remove('dueDate');
    } else {
      await _preferences.setString('dueDate', dateKey(data.dueDate!));
    }
    await _preferences.setBool('energyMode', data.energyMode);
    await _preferences.setInt('moveMinutes', data.moveMinutes);
    await _preferences.setString('foodStyle', data.foodStyle);
    await _preferences.setBool('remindersOptIn', data.remindersOptIn);
    await _preferences.setStringList('healthGoals', data.healthGoals);
    await _preferences.setBool('imperialUnits', data.imperialUnits);
    await _preferences.setStringList('logOrder', data.logOrder);
    await _preferences.setStringList('logHidden', data.logHidden);
    await _preferences.setStringList('readThreads', data.readThreads);
    await _preferences.setString('programId', data.programId);
    await _preferences.setStringList('programDone', data.programDone);
    await _preferences.setStringList('customPills', data.customPills);
    await _preferences.setBool('aiConsent', data.aiConsent);
    await _preferences.setString('askDay', data.askDay);
    await _preferences.setInt('askCount', data.askCount);
    if (data.avatar == null) {
      await _preferences.remove('avatar');
    } else {
      await _preferences.setString('avatar', data.avatar!);
    }
    if (data.localeCode == null) {
      await _preferences.remove('locale');
    } else {
      await _preferences.setString('locale', data.localeCode!);
    }
    await _preferences.setString(
      'reminders',
      jsonEncode(data.reminders.toJson()),
    );
    await _preferences.setString('plans', jsonEncode(data.plans));
    await _preferences.setBool('onboarded', data.onboarded);
    await _preferences.setInt('cycleLength', data.cycleLength);
    await _preferences.setInt('periodLength', data.periodLength);
    await _preferences.setStringList(
      'starts',
      data.periodStarts.map(dateKey).toList(),
    );
    if (data.periodDays != null) {
      await _preferences.setStringList(
        'periodDays',
        data.periodDays!.map(dateKey).toList(),
      );
    } else {
      await _preferences.remove('periodDays');
    }
    await _preferences.setString(
      'logs',
      jsonEncode(data.logs.map((key, log) => MapEntry(key, _encodeLog(log)))),
    );
  }

  @override
  Future<void> clear() async {
    await _preferences.clear();
  }
}
