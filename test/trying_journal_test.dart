import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Trying to conceive journal saves a test result after reload', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'goal': 'Trying to conceive',
    });
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final state = await AppState.load(await PreferencesAppRepository.create());
    await tester.pumpWidget(CycleApp(state: state));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Log test'));
    await tester.tap(find.text('Log test'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Negative').first); // ovulation row comes first
    await tester.ensureVisible(find.text('Save day'));
    await tester.tap(find.text('Save day'));
    await tester.pumpAndSettle();
    final restored = await AppState.load(
      await PreferencesAppRepository.create(),
    );
    expect(restored.logFor(DateTime.now())?.ovulationTest, 'Negative');
  });
}
