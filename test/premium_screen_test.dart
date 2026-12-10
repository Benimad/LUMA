import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/billing/billing_service.dart';
import 'package:cycle_app/data/billing/fake_billing_service.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/features/premium/presentation/premium_screen.dart';
import 'package:cycle_app/app/app.dart';
import 'package:cycle_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<AppState> state() async {
    SharedPreferences.setMockInitialValues({});
    return AppState.load(await PreferencesAppRepository.create());
  }

  testWidgets(
    'Settings opens Premium on every tap and closing returns to free tracking',
    (tester) async {
      tester.view.physicalSize = const Size(430, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({'onboarded': true});
      final s = await AppState.load(await PreferencesAppRepository.create());
      addTearDown(s.dispose);
      await tester.pumpWidget(CycleApp(state: s));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Petaly Premium'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(PremiumScreen), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Close Premium'));
      await tester.pumpAndSettle();
      expect(find.byType(PremiumScreen), findsNothing);
      expect(find.text('Settings'), findsOneWidget);
      // A second tap opens it again: purchases stay reachable (3.1.1).
      await tester.tap(find.text('Petaly Premium'));
      await tester.pumpAndSettle();
      expect(find.byType(PremiumScreen), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Close Premium'));
      await tester.pumpAndSettle();
      expect(find.byType(PremiumScreen), findsNothing);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Today'), findsOneWidget);
      expect(s.isPremium, isFalse);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'without store plans: no guessed price, a retry, free tracking, disabled purchase',
    (tester) async {
      final s = await state();
      await tester.pumpWidget(
        MaterialApp(
          theme: buildAppTheme(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: PremiumScreen(state: s),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('Your cycle tracking stays free. Always.'),
        findsOneWidget,
      );
      // No store plans: a plain message and a retry, never a guessed price
      // or "coming soon" (App Review 2.1 / 3.1.2).
      expect(find.textContaining('\$39.99'), findsNothing);
      expect(find.textContaining('coming soon'), findsNothing);
      await tester.scrollUntilVisible(
        find.text(
          'Couldn’t load the plans. Check your connection and try again.',
        ),
        200,
      );
      expect(find.widgetWithText(LumaButton, 'Try again'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Continue with Premium'), 200);
      final button = tester.widget<LumaButton>(
        find.widgetWithText(LumaButton, 'Continue with Premium'),
      );
      expect(button.onPressed, isNull);
      expect(find.bySemanticsLabel('Close Premium'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Privacy'), 200);
      expect(find.text('Terms'), findsOneWidget);
      await tester.tap(find.text('Restore purchases'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('Purchases are not available on this device yet.'),
        findsOneWidget,
      );
      expect(s.isPremium, isFalse);
    },
  );

  testWidgets(
    'small screens and large type keep close visible and content scrollable',
    (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final s = await state();
      await tester.pumpWidget(
        MaterialApp(
          theme: buildAppTheme(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2)),
            child: child!,
          ),
          home: PremiumScreen(state: s),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.scrollUntilVisible(
        find.text('Privacy'),
        250,
        maxScrolls: 30,
      );
      expect(find.bySemanticsLabel('Close Premium'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  Future<void> pumpPaywall(WidgetTester tester, List<BillingPlan> plans) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final s = await AppState.load(
      await PreferencesAppRepository.create(),
      billing: FakeBillingService(availablePlans: plans),
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PremiumScreen(state: s),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a confirmed trial shows the timeline and "no payment today"', (
    tester,
  ) async {
    await pumpPaywall(tester, const [
      BillingPlan(
        id: 'a',
        annual: true,
        price: '\$39.99',
        monthlyEquivalent: '\$3.33',
        trialDays: 7,
      ),
      BillingPlan(id: 'm', annual: false, price: '\$7.99', trialDays: 7),
    ]);
    expect(find.text('Try Petaly Premium free for 7 days'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Day 7'), findsOneWidget);
    expect(find.textContaining('Your subscription starts at'), findsOneWidget);
    expect(find.text('No payment due today'), findsOneWidget);
    expect(find.text('Start free trial'), findsOneWidget);
    expect(find.text('BEST VALUE'), findsOneWidget);
  });

  testWidgets('without a confirmed trial no trial is promised', (tester) async {
    await pumpPaywall(tester, const [
      BillingPlan(id: 'a', annual: true, price: '\$39.99'),
      BillingPlan(id: 'm', annual: false, price: '\$7.99'),
    ]);
    expect(find.textContaining('free for'), findsNothing);
    expect(find.text('Day 7'), findsNothing);
    expect(find.text('No payment due today'), findsNothing);
    expect(find.text('Continue with Premium'), findsOneWidget);
  });
}
