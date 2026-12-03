import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/health_controller.dart';
import 'package:cycle_app/data/health/health_service.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/health/presentation/health_screen.dart';
import 'package:cycle_app/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:shared_preferences/shared_preferences.dart';

final day0 = dateOnly(DateTime.now());

class FakeHealth implements HealthService {
  bool isAvailable = true;
  bool allow = true;

  @override
  bool get supported => true;
  @override
  Future<bool> available() async => isAvailable;
  @override
  Future<bool> requestAccess() async => allow;
  @override
  Future<HealthToday> today(DateTime now) async =>
      const HealthToday(sleepMinutes: 432, steps: 5230);
  @override
  Future<Map<String, double>> weights(DateTime from, DateTime to) async => {
    dateKey(day0): 61.24,
    dateKey(addDays(day0, -1)): 61.6,
    dateKey(addDays(day0, -2)): 300, // nonsense, ignored
  };
}

Future<(AppState, HealthController)> setup(FakeHealth fake) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'starts': [dateKey(day0)],
    'logs': jsonEncode({
      dateKey(day0): DayLog(flow: 2).toJson(),
      dateKey(addDays(day0, -1)): DayLog(weightKg: 60).toJson(),
    }),
  });
  final p = await SharedPreferences.getInstance();
  final s = await AppState.load(PreferencesAppRepository(p));
  return (s, HealthController(s, fake, p));
}

void main() {
  test('connect adds missing weights only, keeps the period', () async {
    final (s, c) = await setup(FakeHealth());
    expect(await c.connect(), 1);
    expect(c.connected, isTrue);
    expect(c.today!.steps, 5230);
    expect(s.logFor(day0)!.weightKg, 61.2);
    expect(s.logFor(day0)!.flow, 2);
    expect(s.isPeriodDay(day0), isTrue);
    expect(s.logFor(addDays(day0, -1))!.weightKg, 60); // user's value kept
    expect(s.logFor(addDays(day0, -2)), isNull);
  });

  test('unavailable or denied: not connected, a plain reason', () async {
    final (_, c) = await setup(FakeHealth()..isAvailable = false);
    await c.connect();
    expect((c.connected, c.issue), (false, HealthIssue.unavailable));
    final (_, d) = await setup(FakeHealth()..allow = false);
    await d.connect();
    expect((d.connected, d.issue), (false, HealthIssue.denied));
  });

  testWidgets('screen: connect, then sleep and steps; Today card', (
    tester,
  ) async {
    final (_, c) = await setup(FakeHealth());
    Widget app(Widget home) => MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => g.GlassHost(child: child!),
      home: home,
    );
    await tester.pumpWidget(app(HealthScreen(controller: c)));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Connect'));
    await tester.pumpAndSettle();
    expect(find.text('Connected'), findsOneWidget);
    expect(find.text('7 h 12 min sleep'), findsOneWidget);
    expect(find.text('5,230 steps'), findsOneWidget);
    await tester.pump(const Duration(seconds: 7)); // toast leaves
    await tester.pumpAndSettle();

    await tester.pumpWidget(
      app(Scaffold(body: HealthTodayCard(controller: c))),
    );
    await tester.pumpAndSettle();
    expect(find.text('From your health data'), findsOneWidget);
    expect(find.text('5,230 steps'), findsOneWidget);
  });
}
