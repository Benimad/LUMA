import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/ai/ask_service.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/week_summary.dart';
import 'package:cycle_app/features/insights/presentation/weekly_report_card.dart';
import 'package:cycle_app/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:shared_preferences/shared_preferences.dart';

final today = dateOnly(DateTime.now());

class FakeReport implements AskService {
  Map<String, Object>? sent;
  String? language;
  Object? fail;

  @override
  Future<String> ask({
    required String question,
    required String language,
    required Map<String, Object> context,
    List<AskMessage> history = const [],
  }) async => '';

  @override
  Future<String> weeklyReport({
    required String language,
    required Map<String, Object> context,
  }) async {
    if (fail != null) throw fail!;
    sent = context;
    this.language = language;
    return 'A calm week with steady energy.';
  }
}

Map<String, Object> prefs({int loggedDays = 3}) => {
  'onboarded': true,
  'aiConsent': true,
  'starts': [dateKey(addDays(today, -10))],
  'logs': jsonEncode({
    for (var i = 0; i < loggedDays; i++)
      dateKey(addDays(today, -i)): DayLog(
        symptoms: {'Bloating'},
        moods: {'sad'},
        note: 'secret note',
      ).toJson(),
  }),
};

Future<AppState> pump(
  WidgetTester tester,
  Map<String, Object> p, {
  required bool premium,
  required FakeReport fake,
}) async {
  tester.view.physicalSize = const Size(430, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(p);
  final s = await AppState.load(await PreferencesAppRepository.create());
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => g.GlassHost(child: child!),
      home: Scaffold(
        body: ListView(
          children: [
            WeeklyReportCard(state: s, service: fake, premium: premium),
          ],
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return s;
}

void main() {
  test('the week summary counts, never sends notes', () {
    final logs = {
      for (var i = 0; i < 3; i++)
        dateKey(addDays(today, -i)): DayLog(
          flow: i == 0 ? 2 : 0,
          symptoms: {'Bloating'},
          moods: {'sad'},
          note: 'secret',
          water: 6,
        ),
      dateKey(addDays(today, -9)): DayLog(symptoms: {'Acne'}),
    };
    final w = buildWeekSummary(logs, today);
    expect(w['loggedDays'], 3);
    expect(w['periodDays'], 1);
    expect(w['symptoms'], ['Bloating x3']);
    expect(w['moods'], ['Low x3']);
    expect(w['waterAvg'], 6);
    expect(jsonEncode(w), isNot(contains('secret')));
    expect(weekStart(DateTime(2026, 12, 3)), DateTime(2026, 11, 30));
  });

  testWidgets('free users see what it is and Premium', (tester) async {
    final fake = FakeReport();
    await pump(tester, prefs(), premium: false, fake: fake);
    expect(find.text('Your weekly report'), findsOneWidget);
    expect(find.text('See Premium'), findsOneWidget);
    expect(find.text('Write my report'), findsNothing);
  });

  testWidgets('Premium writes the report once for the week', (tester) async {
    final fake = FakeReport();
    await pump(tester, prefs(), premium: true, fake: fake);
    await tester.tap(find.text('Write my report'));
    await tester.pumpAndSettle();
    expect(find.text('A calm week with steady energy.'), findsOneWidget);
    expect((fake.sent!['week']! as Map)['loggedDays'], 3);
    expect(jsonEncode(fake.sent), isNot(contains('secret note')));

    // Opening again the same week shows the saved report.
    final again = FakeReport();
    await tester.pumpWidget(const SizedBox());
    await pump(
      tester,
      {
        ...prefs(),
        'weeklyReport': (await SharedPreferences.getInstance()).getString(
          'weeklyReport',
        )!,
      },
      premium: true,
      fake: again,
    );
    expect(find.text('A calm week with steady energy.'), findsOneWidget);
    expect(again.sent, isNull);
  });

  testWidgets('not enough logs, and errors in plain words', (tester) async {
    final fake = FakeReport()..fail = const AskException(AskError.busy);
    await pump(tester, prefs(loggedDays: 1), premium: true, fake: fake);
    expect(
      find.text('Log at least 2 days this week to get your report.'),
      findsOneWidget,
    );
    await pump(tester, prefs(), premium: true, fake: fake);
    await tester.tap(find.text('Write my report'));
    await tester.pumpAndSettle();
    expect(
      find.text('Lots of questions right now. Try again in a minute.'),
      findsOneWidget,
    );
  });
}
