import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/export/data_export.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/calendar/presentation/calendar_screen.dart';
import 'package:cycle_app/features/day_log/presentation/day_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' show GlassHost;
import 'package:shared_preferences/shared_preferences.dart';

Future<AppState> load([Map<String, Object> prefs = const {}]) async {
  SharedPreferences.setMockInitialValues(prefs);
  final state = await AppState.load(await PreferencesAppRepository.create());
  addTearDown(state.dispose);
  return state;
}

Widget host(Widget child) => MaterialApp(
  theme: buildAppTheme(),
  builder: (_, child) => GlassHost(child: child!),
  home: Scaffold(body: child),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final a = DateTime(2026, 11, 1);
  final b = addDays(a, 1);
  final c = addDays(a, 2);

  test(
    'migrates fixed legacy ranges and flow-only days without dropping logs',
    () async {
      final state = await load({
        'starts': [dateKey(a)],
        'periodLength': 3,
        'logs': jsonEncode({
          dateKey(b): DayLog(note: 'Keep this', moods: {'calm'}).toJson(),
          '2026-11-20': DayLog(flow: 3).toJson(),
        }),
      });
      expect(state.periodDays, {a, b, c, DateTime(2026, 11, 20)});
      expect(state.periodStarts, [a, DateTime(2026, 11, 20)]);
      expect(state.logFor(b)?.note, 'Keep this');
      await state.replacePeriodDays(state.periodDays);
      final restored = await AppState.load(
        await PreferencesAppRepository.create(),
      );
      addTearDown(restored.dispose);
      expect(restored.periodDays, state.periodDays);
    },
  );

  test('toggle gap merges ranges; removing first day moves start and engine honors exact length', () async {
    final state = await load();
    await state.replacePeriodDays({a, c});
    expect(state.periodStarts, [a, c]);
    await state.replacePeriodDays({a, b, c});
    expect(state.periodStarts, [a]);
    await state.replacePeriodDays({b, c});
    expect(state.periodStarts, [b]);
    expect(state.engine.typeOf(a), isNot(DayType.period));
    expect(state.engine.typeOf(c), DayType.period);
    expect(state.engine.typeOf(addDays(c, 1)), isNot(DayType.period));
    await state.replacePeriodDays({});
    final restored = await AppState.load(
      await PreferencesAppRepository.create(),
    );
    addTearDown(restored.dispose);
    expect(restored.periodDays, isEmpty);
    expect(restored.periodStarts, isEmpty);
  });

  test(
    'editing retains intensity and clears only flow for removed dates',
    () async {
      final state = await load();
      await state.saveLog(
        a,
        DayLog(flow: 3, note: 'Keep note', moods: {'calm'}, weightKg: 62),
      );
      await state.saveLog(b, DayLog(flow: 2));
      await state.replacePeriodDays({a, c});
      expect(state.logFor(a)?.flow, 3);
      expect(state.logFor(c)?.flow, 1);
      await state.replacePeriodDays({c});
      expect(state.logFor(a)?.flow, 0);
      expect(state.logFor(a)?.note, 'Keep note');
      expect(state.logFor(a)?.moods, {'calm'});
      expect(state.logFor(a)?.weightKg, 62);
      expect(state.logFor(b), isNull);
    },
  );

  test(
    'future dates are rejected; starts and daily flow stay synchronized',
    () async {
      final state = await load();
      await state.addPeriodStart(a);
      await state.saveLog(b, DayLog(flow: 2));
      expect(state.periodStarts, [a]);
      await state.removePeriodStart(a);
      expect(state.periodStarts, [b]);
      final future = addDays(dateOnly(DateTime.now()), 1);
      await expectLater(state.replacePeriodDays({future}), throwsArgumentError);
      await state.addPeriodStart(future);
      expect(state.periodDays, {b});
      final json = jsonDecode(buildFullJson(state)) as Map<String, dynamic>;
      expect(json['periodDays'], [dateKey(b)]);
      expect(buildLogsCsv(state), contains('period_day'));
    },
  );

  testWidgets('calendar draft cancels without mutation and saves on Done', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final state = await load();
    final today = dateOnly(DateTime.now());
    await tester.pumpWidget(host(CalendarScreen(state: state)));
    // v6 text is larger (iOS sizes): scroll the button into view first.
    await tester.ensureVisible(find.text('Edit period'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit period'));
    await tester.pumpAndSettle();
    final day = find.byKey(ValueKey('period-edit-${dateKey(today)}'));
    await showVertically(tester, day);
    await tester.tap(day);
    await tester.pumpAndSettle();
    expect(state.periodDays, isEmpty);
    expect(find.text('1 day selected'), findsOneWidget);
    expect(find.text('Year'), findsNothing);
    expect(find.text('Log this day'), findsNothing);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(state.periodDays, isEmpty);
    await tester.ensureVisible(find.text('Edit period'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit period'));
    await tester.pumpAndSettle();
    await showVertically(tester, day);
    await tester.tap(day);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(state.periodDays, {today});
    expect(find.text('Predictions updated'), findsOneWidget);
  });

  testWidgets('saving mood on a migrated period day keeps recorded bleeding', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final state = await load({
      'starts': [dateKey(a)],
      'periodLength': 3,
    });
    await tester.pumpWidget(host(DaySheet(state: state, day: b)));
    await tester.ensureVisible(find.text('Calm'));
    await tester.tap(find.text('Calm'));
    await tester.ensureVisible(find.text('Save day'));
    await tester.tap(find.text('Save day'));
    await tester.pumpAndSettle();
    expect(state.periodDays, {a, b, c});
    expect(state.logFor(b)?.moods, contains('calm'));
  });
}

/// Scrolls only the page (vertical), never the month pager: a plain
/// ensureVisible also pages the calendar sideways on some weekdays.
Future<void> showVertically(WidgetTester tester, Finder finder) async {
  final context = tester.element(finder);
  final scrollable = Scrollable.maybeOf(context, axis: Axis.vertical);
  if (scrollable != null) {
    await scrollable.position.ensureVisible(
      context.findRenderObject()!,
      alignment: 0.5,
    );
  }
  await tester.pumpAndSettle();
}
