import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/health/health_service.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

enum HealthIssue { unavailable, denied }

/// Apple Health / Health Connect connection (DESIGN.md 38): today's sleep
/// and steps for the Today card, and weights added to the log on days that
/// have none. Device-only: not part of the backup.
class HealthController extends ChangeNotifier {
  HealthController(this.state, this.service, this._prefs) {
    connected = _prefs.getBool(_key) ?? false;
  }

  static const _key = 'healthConnected';
  static HealthController? instance;

  final AppState state;
  final HealthService service;
  final SharedPreferences _prefs;

  bool connected = false;
  HealthToday? today;
  HealthIssue? issue;
  bool busy = false;

  bool get supported => service.supported;

  /// Asks for access; returns how many weights were added to the log.
  Future<int> connect() async {
    busy = true;
    issue = null;
    notifyListeners();
    try {
      if (!await service.available()) {
        issue = HealthIssue.unavailable;
        return 0;
      }
      if (!await service.requestAccess()) {
        issue = HealthIssue.denied;
        return 0;
      }
      connected = true;
      await _prefs.setBool(_key, true);
      return await refresh();
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  Future<void> disconnect() async {
    connected = false;
    today = null;
    await _prefs.setBool(_key, false);
    notifyListeners();
  }

  /// Reads today's numbers and adds missing weights from the last 14 days.
  Future<int> refresh({DateTime? now}) async {
    if (!connected) return 0;
    final t = now ?? DateTime.now();
    today = await service.today(t);
    notifyListeners();
    final weights = await service.weights(addDays(dateOnly(t), -13), t);
    var added = 0;
    for (final MapEntry(key: day, value: kg) in weights.entries) {
      final date = DateTime.parse(day);
      final log = state.logFor(date)?.copy() ?? DayLog();
      if (log.weightKg != null || kg < 20 || kg > 250) continue;
      log.weightKg = (kg * 10).round() / 10;
      await state.saveLog(date, log);
      added++;
    }
    return added;
  }
}
