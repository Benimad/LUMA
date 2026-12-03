import 'package:shared_preferences/shared_preferences.dart';

import 'package:cycle_app/features/advice/data/saved_articles.dart';

/// The saved keys that make up a backup: everything the user created or
/// chose (DESIGN.md 32). Device-only keys (the backup's own settings, the
/// daily question counter) stay out.
const backupKeys = [
  'onboarded',
  'displayName',
  'avatar',
  'goal',
  'healthGoals',
  'energyMode',
  'cycleLength',
  'periodLength',
  'starts',
  'periodDays',
  'logs',
  'dueDate',
  'tryingDuration',
  'tryingFeeling',
  'tryingTiming',
  'moveMinutes',
  'foodStyle',
  'remindersOptIn',
  'reminders',
  'imperialUnits',
  'logOrder',
  'logHidden',
  'customPills',
  'readThreads',
  'programId',
  'programDone',
  'locale',
  'aiConsent',
  'plans',
  SavedArticles.prefsKey,
];

/// Snapshot format (stored with the backup).
const snapshotFormat = 1;

/// Each saved value with its type, so a restore writes it back exactly.
Map<String, Object> takeSnapshot(SharedPreferences p) => {
  for (final k in backupKeys)
    if (p.containsKey(k))
      k: switch (p.get(k)) {
        final bool v => {'t': 'bool', 'v': v},
        final int v => {'t': 'int', 'v': v},
        final double v => {'t': 'double', 'v': v},
        final String v => {'t': 'string', 'v': v},
        final List<Object?> v => {'t': 'list', 'v': v.cast<String>()},
        _ => {'t': 'none'},
      },
};

/// True when the snapshot holds something the user logged or set up.
bool snapshotHasData(Map<String, Object?> data) =>
    data.containsKey('starts') ||
    data.containsKey('periodDays') ||
    data.containsKey('logs') ||
    (data['onboarded'] as Map?)?['v'] == true;

/// Replaces the backed-up keys with the snapshot's values.
Future<void> restoreSnapshot(
  SharedPreferences p,
  Map<String, Object?> data,
) async {
  for (final k in backupKeys) {
    final entry = data[k];
    if (entry is! Map) {
      await p.remove(k);
      continue;
    }
    final v = entry['v'];
    switch (entry['t']) {
      case 'bool' when v is bool:
        await p.setBool(k, v);
      case 'int' when v is num:
        await p.setInt(k, v.toInt());
      case 'double' when v is num:
        await p.setDouble(k, v.toDouble());
      case 'string' when v is String:
        await p.setString(k, v);
      case 'list' when v is List:
        await p.setStringList(k, v.map((e) => '$e').toList());
      default:
        await p.remove(k);
    }
  }
}
