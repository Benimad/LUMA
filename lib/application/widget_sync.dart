import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/reminder_sync.dart' show reminderLocale;
import 'package:cycle_app/core/theme/phase_copy.dart' show phaseShortLabelL10n;
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/pregnancy.dart';
import 'package:cycle_app/features/pregnancy/presentation/pregnancy_copy.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// The App Group the iOS widget reads from (DESIGN.md 33).
const widgetAppGroup = 'group.com.petaly.cycle.tracker';
const widgetDataKey = 'luma_widget';
const widgetIosName = 'LumaWidget';
const widgetAndroidName = 'com.example.cycle_app.LumaWidgetProvider';

/// The home-screen widget's text for today and the next days, already in
/// the app language (so the widget needs no translations): one entry per
/// day while the estimate holds, then the widget asks to open Petaly.
Map<String, Object> widgetFeed({
  required AppState state,
  required AppLocalizations l,
  required DateTime today,
  int days = 14,
}) {
  today = dateOnly(today);
  final e = state.engine;
  final discreet = state.reminders.discreet;
  final entries = <Map<String, String>>[];
  for (var i = 0; i < days; i++) {
    final day = addDays(today, i);
    final entry = _entry(state, e, l, day, discreet: discreet, first: i == 0);
    if (entry == null) break;
    entries.add({'d': dateKey(day), ...entry});
  }
  return {
    'v': 1,
    'days': entries,
    'empty': l.wgEmpty,
    'stale': l.wgUpdate,
    'name': l.wgName,
  };
}

Map<String, String>? _entry(
  AppState s,
  CycleEngine e,
  AppLocalizations l,
  DateTime day, {
  required bool discreet,
  required bool first,
}) {
  if (s.goal == 'Follow my pregnancy') {
    final due = s.dueDate;
    if (due == null) return null;
    final p = PregnancyProgress.fromDue(due, day);
    if (p.week > 42) return null;
    final daysLeft = p.daysLeft(day);
    return {
      't': l.pgWeekDay(p.week, p.dayOfWeek),
      's': trimesterName(l, p.trimester),
      'n': daysLeft >= 0 ? l.pgDaysToGo(daysLeft) : '',
      'k': 'pregnancy',
      'e': babySize(p.week).emoji,
    };
  }
  final cd = e.cycleDay(day);
  if (cd == null) return null;
  if (s.energyMode) {
    return {'t': l.wgDay(cd), 's': l.wgEnergy, 'n': '', 'k': 'energy', 'e': ''};
  }
  final until = e.daysUntilNext(day);
  // Past the estimated start, a future day can't be known: stop there.
  if (!first && (until == null || until < 0)) return null;
  final phase = e.phase(day);
  final String next;
  if (until == null) {
    next = '';
  } else if (until > 0) {
    next = discreet ? l.wgDiscreetIn(until) : l.wgPeriodIn(until);
  } else if (until == 0) {
    next = discreet ? l.wgDiscreetToday : l.wgPeriodToday;
  } else if (phase == Phase.menstruation) {
    next = discreet ? '' : l.wgPeriodDay(cd);
  } else {
    next = discreet ? '' : l.wgLate(-until);
  }
  return {
    't': l.wgDay(cd),
    's': discreet || phase == null ? '' : phaseShortLabelL10n(l, phase),
    'n': next,
    'k': phase?.name ?? 'none',
    'e': '',
  };
}

/// Keeps the home-screen widget in step with the data and the language.
class WidgetSync {
  WidgetSync(this.state) {
    state.addListener(_changed);
    _changed();
  }

  final AppState state;
  Timer? _debounce;
  String? _last;
  bool _groupSet = false;

  void _changed() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), sync);
  }

  Future<void> sync({DateTime? now}) async {
    final l = lookupAppLocalizations(reminderLocale(state.localeCode));
    final json = jsonEncode(
      widgetFeed(state: state, l: l, today: now ?? DateTime.now()),
    );
    if (json == _last) return;
    try {
      if (!_groupSet) {
        await HomeWidget.setAppGroupId(widgetAppGroup);
        _groupSet = true;
      }
      await HomeWidget.saveWidgetData<String>(widgetDataKey, json);
      await HomeWidget.updateWidget(
        iOSName: widgetIosName,
        qualifiedAndroidName: widgetAndroidName,
      );
      _last = json;
    } catch (e) {
      // No widget support here (tests, web): the app works without it.
      debugPrint('Widget not updated: $e');
    }
  }
}
