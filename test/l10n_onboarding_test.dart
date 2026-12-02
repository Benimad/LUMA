import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_screens.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _start(WidgetTester tester, String locale) async {
  tester.view.physicalSize = const Size(430, 932);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({'locale': locale});
  final state = await AppState.load(await PreferencesAppRepository.create());
  await tester.pumpWidget(CycleApp(state: state));
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String label) async {
  final finder = find.text(label).last;
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('onboarding speaks French', (tester) async {
    await _start(tester, 'fr');
    expect(
      find.text('Connaissez votre corps.\nAimez votre parcours.'),
      findsOneWidget,
    );
    await _tap(tester, 'Commencer');
    expect(find.text('Votre corps.\nVos données.'), findsOneWidget);
    expect(find.text('Tout accepter'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('Tout accepter'))),
      TextDirection.ltr,
    );
  });

  testWidgets('onboarding speaks Arabic, right to left', (tester) async {
    await _start(tester, 'ar');
    expect(find.text('لنبدأ'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.byType(WelcomeScreen))),
      TextDirection.rtl,
    );
    await _tap(tester, 'لنبدأ');
    expect(find.text('جسدكِ.\nبياناتكِ.'), findsOneWidget);
    expect(find.text('الموافقة على الكل'), findsOneWidget);
  });
}
