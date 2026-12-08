import 'dart:convert';
import 'dart:ui' as ui;

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/insights_stats.dart';
import 'package:cycle_app/features/insights/presentation/report_screen.dart';
import 'package:cycle_app/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:shared_preferences/shared_preferences.dart';

final today = dateOnly(DateTime.now());

CycleEngine engine(List<int> lengths) {
  final starts = <DateTime>[addDays(today, -5)];
  for (final d in lengths.reversed) {
    starts.insert(0, addDays(starts.first, -d));
  }
  return CycleEngine(starts: starts, cycleLength: 28, periodLength: 5);
}

void main() {
  group('stats', () {
    test('variation needs 3 cycles and uses the last 6', () {
      expect(cycleVariation(engine([28, 30])), isNull);
      expect(cycleVariation(engine([28, 30, 27])), 3);
      expect(cycleVariation(engine([60, 28, 29, 28, 30, 27, 31])), 4);
    });

    test('history is newest first with day types', () {
      final h = cycleHistory(engine([28, 30]), today);
      expect(h.map((c) => c.length), [6, 30, 28]);
      expect(h.first.current, isTrue);
      expect(h.last.types.first, DayType.period);
      expect(h.last.periodDays, 5);
      expect(h.last.types, contains(DayType.ovulation));
    });

    test('completed cycles skip gaps the engine ignores', () {
      expect(completedCycles(engine([28, 90, 30])).map((c) => c.days), [
        28,
        30,
      ]);
    });

    test('logged stats count and give the usual cycle days', () {
      final e = engine([28]);
      final s = e.starts.first;
      final logs = {
        for (final d in [0, 1, 2])
          dateKey(addDays(s, d)): DayLog(symptoms: {'Cramps'}),
        dateKey(addDays(s, 20)): DayLog(symptoms: {'Acne'}),
      };
      final stats = loggedStats(e.starts, logs, (d) => d.symptoms);
      expect(stats.first.value, 'Cramps');
      expect(stats.first.count, 3);
      expect((stats.first.fromDay, stats.first.toDay), (1, 3));
    });
  });

  test('the PDF holds one A4 page per rendered page', () async {
    final rec = ui.PictureRecorder();
    Canvas(
      rec,
    ).drawRect(const Rect.fromLTWH(0, 0, 4, 4), Paint()..color = Colors.pink);
    final img = await rec.endRecording().toImage(4, 4);
    final png = (await img.toByteData(
      format: ui.ImageByteFormat.png,
    ))!.buffer.asUint8List();
    final bytes = await buildReportPdf([png, png]);
    final text = latin1.decode(bytes);
    expect(text.startsWith('%PDF'), isTrue);
    expect(RegExp(r'/Type\s*/Page\b').allMatches(text).length, 2);
  });

  testWidgets('report preview shows two pages and a share button', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final starts = [-61, -33, -5].map((d) => addDays(today, d)).toList();
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'displayName': 'Sara',
      'starts': starts.map(dateKey).toList(),
      'logs': jsonEncode({
        dateKey(starts[1]): DayLog(
          flow: 2,
          symptoms: {'Cramps'},
          moods: {'calm'},
        ).toJson(),
      }),
    });
    final state = await AppState.load(await PreferencesAppRepository.create());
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
        home: ReportScreen(state: state),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Cycle report'), findsNWidgets(2));
    expect(find.textContaining('For Sara'), findsNWidgets(2));
    expect(find.text('Share PDF'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Most logged symptoms'), 300);
    expect(find.text('Cramps'), findsOneWidget);
  });
}
