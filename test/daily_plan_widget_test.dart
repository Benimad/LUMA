import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/features/today/presentation/widgets/daily_plan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('energy changes movement and swapping replaces only that item', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'foodStyle': 'Vegan'});
    final state = await AppState.load(await PreferencesAppRepository.create());
    final date = DateTime(2026, 11, 28);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: ListenableBuilder(
              listenable: state,
              builder: (context, _) => DailyPlan(state: state, date: date),
            ),
          ),
        ),
      ),
    );
    List<String> titles() => tester
        .widgetList<ListTile>(find.byType(ListTile))
        .map((tile) => (tile.title as Text).data!)
        .toList();
    final initial = titles();
    await tester.tap(find.text('Low'));
    await tester.pumpAndSettle();
    final low = titles();
    expect(low.first, isNot(initial.first));
    expect(low.skip(1), initial.skip(1));
    await tester.tap(find.text(low.first));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mark done'));
    await tester.pumpAndSettle();
    expect(state.planDone(date, 'move'), isTrue);
    await tester.tap(find.byTooltip('Swap ${low.first}'));
    await tester.pumpAndSettle();
    expect(titles().first, isNot(low.first));
    expect(titles().skip(1), low.skip(1));
    expect(state.planDone(date, 'move'), isFalse);
    expect(titles()[1], isNot(titles()[2]));
  });
}
