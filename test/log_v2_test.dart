import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/billing/billing_service.dart';
import 'package:cycle_app/data/billing/fake_billing_service.dart';
import 'package:cycle_app/data/export/data_export.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/symptom_patterns.dart';
import 'package:cycle_app/features/day_log/presentation/measure_chart_screen.dart';
import 'package:cycle_app/features/today/presentation/widgets/symptom_patterns_card.dart';
import 'package:cycle_app/l10n/generated/app_localizations_en.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

final today = dateOnly(DateTime.now());
final l = AppLocalizationsEn();

/// Three 28-day cycles; fatigue logged 3 days before each next period.
Map<String, Object> threeCycles({bool fatigue = true}) {
  final starts = [-61, -33, -5].map((d) => addDays(today, d)).toList();
  return {
    'onboarded': true,
    'starts': starts.map(dateKey).toList(),
    'logs': jsonEncode({
      if (fatigue)
        for (final s in starts.take(2))
          dateKey(addDays(s, 25)): DayLog(symptoms: {'Fatigue'}).toJson(),
      dateKey(addDays(starts[1], 1)): DayLog(
        symptoms: {'Cramps'},
        other: {'Stress'},
        weightKg: 60,
      ).toJson(),
      dateKey(addDays(starts[2], 1)): DayLog(weightKg: 60.6).toJson(),
    }),
  };
}

Future<AppState> load(Map<String, Object> prefs, {bool premium = true}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final s = await AppState.load(
    await PreferencesAppRepository.create(),
    billing: FakeBillingService(current: BillingStatus(active: premium)),
  );
  await s.refreshBilling();
  return s;
}

void main() {
  test('"Other" factors are saved, read back and exported', () async {
    final s = await load(threeCycles());
    final day = addDays(today, -32);
    expect(s.logFor(day)!.other, {'Stress'});
    expect(DayLog.fromJson(s.logFor(day)!.toJson()).other, {'Stress'});
    expect(DayLog(other: {'Travel'}).isEmpty, isFalse);
    expect(buildLogsCsv(s), contains('Stress'));
    expect(buildLogsCsv(s).split('\n').first, contains(',other,'));
  });

  test('a symptom that comes back before the period is a pattern', () async {
    final s = await load(threeCycles());
    final patterns = symptomPatterns(
      engine: s.engine,
      logs: s.logs,
      today: today,
    );
    final fatigue = patterns.firstWhere((p) => p.symptom == 'Fatigue');
    expect(fatigue.rows, hasLength(3));
    expect(fatigue.rows.first.current, isTrue); // newest first
    expect(fatigue.moment, CycleMoment.beforePeriod);
    expect(fatigue.cyclesWithMoment, 2);
    expect(
      patternSentence(l, fatigue),
      'You logged it between your fertile window and your next period '
      'in 2 of your last 3 cycles.',
    );
    final cramps = patterns.firstWhere((p) => p.symptom == 'Cramps');
    expect(cramps.moment, isNull); // one cycle only
    expect(patternSentence(l, cramps), startsWith('Logged once so far'));
  });

  test('chart points are the logged values of the last 90 days', () async {
    final s = await load(threeCycles());
    final pts = measurePoints(s, Measure.weight, today: today);
    expect(pts.map((p) => p.value), [60, 60.6]);
  });

  testWidgets('Today shows the pattern and asks Petaly about it', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final state = await load(threeCycles());
    await tester.pumpWidget(CycleApp(state: state));
    await tester.pumpAndSettle();
    final title = find.text('My symptom patterns');
    await tester.scrollUntilVisible(
      title,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(tester.element(title), alignment: 0.2);
    await tester.pumpAndSettle();
    expect(find.text('Fatigue'), findsOneWidget);
    expect(find.text('1 of 2'), findsOneWidget);
    final ask = find.text('Ask Petaly about this');
    await Scrollable.ensureVisible(tester.element(ask), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(ask);
    await tester.pumpAndSettle();
    expect(find.text('Ask Petaly'), findsOneWidget);
  });

  testWidgets('free users see a locked pattern that opens Premium', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final state = await load(threeCycles(), premium: false);
    await tester.pumpWidget(CycleApp(state: state));
    await tester.pumpAndSettle();
    final unlock = find.text('See my patterns');
    await tester.scrollUntilVisible(
      unlock,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(tester.element(unlock), alignment: 0.5);
    await tester.pumpAndSettle();
    expect(find.text('Fatigue'), findsNothing);
    expect(find.text('Ask Petaly about this'), findsNothing);
    await tester.tap(unlock);
    await tester.pumpAndSettle();
    expect(find.text('What’s included'), findsOneWidget);
  });
}
