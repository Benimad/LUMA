import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/features/day_log/presentation/day_sheet.dart';
import 'package:cycle_app/features/day_log/presentation/log_widgets.dart';
import 'package:cycle_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' show GlassHost;
import 'package:intl/intl.dart' show Intl;
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Opens the day sheet with the app in [locale].
Future<AppState> _open(WidgetTester tester, String locale) async {
  tester.view.physicalSize = const Size(430, 932);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final previous = Intl.defaultLocale;
  addTearDown(() => Intl.defaultLocale = previous);
  SharedPreferences.setMockInitialValues({'onboarded': true});
  final state = await AppState.load(await PreferencesAppRepository.create());
  await tester.pumpWidget(
    MaterialApp(
      theme: buildAppTheme(),
      locale: Locale(locale),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) {
        Intl.defaultLocale = Localizations.localeOf(context).languageCode;
        return GlassHost(child: child!);
      },
      home: Scaffold(
        body: Builder(
          builder: (context) => Center(
            child: TextButton(
              onPressed: () => showDaySheet(context, state, DateTime.now()),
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

Future<void> _tapChip(WidgetTester tester, String label) async {
  await tester.scrollUntilVisible(
    _chip(label),
    250,
    scrollable: find
        .descendant(
          of: find.byType(ListView),
          matching: find.byType(Scrollable),
        )
        .first,
  );
  await tester.pumpAndSettle();
  await tester.tap(_chip(label));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('French: translated chips, search and English storage', (
    tester,
  ) async {
    final state = await _open(tester, 'fr');
    expect(find.text('Aujourd’hui'), findsOneWidget);
    expect(find.text('Enregistrer la journée'), findsOneWidget);
    expect(find.text('Humeur'), findsOneWidget);
    expect(_chip('Calme'), findsOneWidget);
    expect(_chip('Calm'), findsNothing);

    // Search matches the translated label.
    await tester.enterText(find.byType(TextField).first, 'crampe');
    // Unfocus: a focused field under GlassHost never settles.
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump(const Duration(milliseconds: 300));
    expect(_chip('Crampes'), findsOneWidget);
    expect(_chip('Mal de tête'), findsNothing);
    expect(find.text('Eau'), findsNothing);

    await tester.tap(_chip('Crampes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Enregistrer la journée'));
    await tester.pumpAndSettle();
    expect(state.logFor(DateTime.now())!.symptoms, {'Cramps'});
    expect(find.text('Enregistré pour aujourd’hui.'), findsOneWidget);
  });

  testWidgets('French: an empty search explains itself', (tester) async {
    await _open(tester, 'fr');
    await tester.enterText(find.byType(TextField).first, 'zzzz');
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.textContaining('Aucun résultat'), findsOneWidget);
  });

  testWidgets('Arabic: right to left, translated chips, English storage', (
    tester,
  ) async {
    final state = await _open(tester, 'ar');
    expect(find.text('اليوم'), findsOneWidget);
    expect(find.text('حفظ اليوم'), findsOneWidget);

    // Previous day sits on the right. Its icon stays caretLeft: Phosphor icons
    // mirror themselves in RTL (matchTextDirection), so it is drawn pointing
    // right. Swapping it by hand would mirror it twice (LESSONS.md).
    final prev = find.bySemanticsLabel('اليوم السابق');
    final next = find.bySemanticsLabel('اليوم التالي');
    expect(tester.getCenter(prev).dx, greaterThan(tester.getCenter(next).dx));
    final icon = tester.widget<Icon>(
      find.descendant(
        of: find.ancestor(of: prev, matching: find.byType(LumaIconButton)),
        matching: find.byType(Icon),
      ),
    );
    expect(icon.icon, PhosphorIconsRegular.caretLeft);
    expect(icon.icon!.matchTextDirection, isTrue);

    await _tapChip(tester, 'هادئة'); // calm
    // The check badge sits on the trailing (left) side of the chip.
    final chip = tester.getRect(_chip('هادئة'));
    final badge = tester.getRect(
      find.descendant(
        of: _chip('هادئة'),
        matching: find.byIcon(PhosphorIconsBold.check),
      ),
    );
    expect(badge.center.dx, lessThan(chip.center.dx));

    await tester.enterText(find.byType(TextField).first, 'تقلصات');
    // Unfocus: a focused field under GlassHost never settles.
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(_chip('تقلصات'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('حفظ اليوم'));
    await tester.pumpAndSettle();
    final log = state.logFor(DateTime.now())!;
    expect(log.moods, {'calm'});
    expect(log.symptoms, {'Cramps'});
  });
}
