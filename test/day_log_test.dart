import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/day_log/presentation/day_sheet.dart';
import 'package:cycle_app/features/day_log/presentation/log_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' show GlassHost, GlassSwitch;
import 'package:shared_preferences/shared_preferences.dart';

Future<AppState> _open(WidgetTester tester, {DateTime? day}) async {
  tester.view.physicalSize = const Size(430, 932);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({'onboarded': true});
  final state = await AppState.load(await PreferencesAppRepository.create());
  await tester.pumpWidget(
    MaterialApp(
      theme: buildAppTheme(),
      builder: (context, child) => GlassHost(child: child!),
      home: Scaffold(
        body: Builder(
          builder: (context) => Center(
            child: TextButton(
              onPressed: () =>
                  showDaySheet(context, state, day ?? DateTime.now()),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return state;
}

Finder _chip(String label) => find.widgetWithText(LogChip, label);

/// Scrolls the log until [finder] is built and on screen.
Future<void> _reveal(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    250,
    scrollable: find
        .descendant(
          of: find.byType(ListView),
          matching: find.byType(Scrollable),
        )
        .first,
  );
  await tester.pumpAndSettle();
}

Future<void> _tapChip(WidgetTester tester, String label) async {
  await _reveal(tester, _chip(label));
  await tester.tap(_chip(label));
  await tester.pumpAndSettle();
}

bool _selected(WidgetTester tester, String label) =>
    tester.widget<LogChip>(_chip(label)).selected;

Future<void> _save(WidgetTester tester) async {
  await tester.tap(find.text('Save day'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('several moods and symptoms are saved', (tester) async {
    final state = await _open(tester);
    expect(find.text('Today'), findsOneWidget);
    await _tapChip(tester, 'Calm');
    await _tapChip(tester, 'Energetic');
    await _tapChip(tester, 'Cramps');
    await _tapChip(tester, 'Tender breasts');
    await _tapChip(tester, 'Egg white');
    await _save(tester);
    final log = state.logFor(DateTime.now())!;
    expect(log.moods, {'calm', 'energetic'});
    expect(log.symptoms, {'Cramps', 'Tender breasts'});
    expect(log.discharge, 'Egg white');
    expect(find.text('Saved for today.'), findsOneWidget);
  });

  testWidgets(
    '"Everything is fine" and the other symptoms exclude each other',
    (tester) async {
      await _open(tester);
      await _tapChip(tester, 'Cramps');
      await _tapChip(tester, noSymptoms);
      expect(_selected(tester, noSymptoms), isTrue);
      expect(_selected(tester, 'Cramps'), isFalse);
      await _tapChip(tester, 'Headache');
      expect(_selected(tester, noSymptoms), isFalse);
      await _tapChip(tester, 'Gym');
      // Shown with a typographic apostrophe; stored as noActivity.
      await _tapChip(tester, 'Didn’t exercise');
      expect(_selected(tester, 'Gym'), isFalse);
    },
  );

  testWidgets('water counter, weight wheel and clearing', (tester) async {
    final state = await _open(tester);
    final more = find.bySemanticsLabel('One glass more');
    await _reveal(tester, more);
    for (var i = 0; i < 3; i++) {
      await tester.tap(more);
      await tester.pump();
    }
    await tester.tap(find.bySemanticsLabel('One glass less'));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);

    await _reveal(tester, find.text('Log your weight'));
    await tester.tap(find.text('Log your weight'));
    await tester.pumpAndSettle();
    expect(find.text('Your weight'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('60.0'), findsOneWidget); // default start of the wheel
    expect(find.text('132.3 lb'), findsOneWidget);
    await _save(tester);
    final log = state.logFor(DateTime.now())!;
    expect(log.water, 2);
    expect(log.weightKg, 60.0);
  });

  testWidgets('search filters the chips and explains an empty result', (
    tester,
  ) async {
    await _open(tester);
    await tester.enterText(find.byType(TextField).first, 'cra');
    await tester.pump(const Duration(milliseconds: 300));
    expect(_chip('Cramps'), findsOneWidget);
    expect(_chip('Cravings'), findsOneWidget);
    expect(_chip('Headache'), findsNothing);
    expect(find.text('Water'), findsNothing);
    await tester.enterText(find.byType(TextField).first, 'zzzz');
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.textContaining('Nothing matches'), findsOneWidget);
  });

  testWidgets('previous day keeps today and opens yesterday', (tester) async {
    final state = await _open(tester);
    final today = dateOnly(DateTime.now());
    await _tapChip(tester, 'Happy');
    await tester.tap(find.bySemanticsLabel('Previous day'));
    await tester.pumpAndSettle();
    expect(state.logFor(today)?.moods, {'happy'}); // kept on the way
    expect(_selected(tester, 'Happy'), isFalse); // yesterday is empty
    await _tapChip(tester, 'Low');
    await _save(tester);
    expect(state.logFor(addDays(today, -1))?.moods, {'sad'});
  });

  test('older saved logs (one mood) still load', () {
    final log = DayLog.fromJson({
      'flow': 2,
      'mood': 'calm',
      'symptoms': ['Cramps'],
      'note': 'hi',
    });
    expect(log.moods, {'calm'});
    expect(log.mood, 'calm');
    expect(log.flow, 2);
    expect(log.water, 0);
    final again = DayLog.fromJson(log.toJson());
    expect(again.toJson(), log.toJson());
  });

  test('a log with only water is not empty', () {
    expect(DayLog(water: 1).isEmpty, isFalse);
    expect(DayLog().isEmpty, isTrue);
  });

  testWidgets('chips are 40 high (touch target)', (tester) async {
    await _open(tester);
    expect(
      tester.getSize(find.byType(AnimatedContainer).first).height,
      greaterThanOrEqualTo(40),
    );
    expect(find.byType(LumaButton), findsOneWidget);
  });

  testWidgets('Edit categories hides a card and keeps the choice', (
    tester,
  ) async {
    final state = await _open(tester);
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    expect(find.text('Edit categories'), findsOneWidget);
    expect(find.text('Always on'), findsOneWidget); // period can't be hidden
    final row = find
        .ancestor(
          of: find.text('Sex and sex drive').last,
          matching: find.byType(Row),
        )
        .first;
    await tester.tap(
      find.descendant(of: row, matching: find.byType(GlassSwitch)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(state.logHidden, contains('sex'));
    expect(find.text('Sex and sex drive'), findsNothing);
    final restored = await AppState.load(
      await PreferencesAppRepository.create(),
    );
    expect(restored.logHidden, contains('sex'));
  });

  test('log order keeps the user order and appends new categories', () {
    expect(resolveLogOrder(['notes', 'mood', 'gone']).take(2), [
      'notes',
      'mood',
    ]);
    expect(resolveLogOrder(['notes']).length, logCategories.length);
    expect(resolveLogOrder(['notes', 'gone']), isNot(contains('gone')));
  });

  testWidgets('custom pills can be added and ticked', (tester) async {
    final state = await _open(tester);
    await _tapChip(tester, 'Add pill');
    await tester.enterText(find.byType(TextField).last, 'Iron');
    await tester.pump();
    // Keyboard "Done" adds the pill and unfocuses the field (a focused field
    // under GlassHost never lets pumpAndSettle finish, LESSONS.md).
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(state.customPills, ['Iron']);
    expect(find.text('Iron'), findsWidgets);
    await tester.tapAt(const Offset(200, 40)); // close the sheet
    await tester.pumpAndSettle();
    await _tapChip(tester, 'Iron');
    await _save(tester);
    expect(state.logFor(DateTime.now())?.pills, {'Iron'});
  });

  testWidgets('switching to lb is remembered and saved in kg', (tester) async {
    final state = await _open(tester);
    await _reveal(tester, find.text('Log your weight'));
    await tester.tap(find.text('Log your weight'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('lb'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(state.imperialUnits, isTrue);
    expect(find.text('132.3'), findsOneWidget); // shown in lb
    expect(find.text('60.0 kg'), findsOneWidget);
    await _save(tester);
    expect(state.logFor(DateTime.now())?.weightKg, 60.0);
  });
}
