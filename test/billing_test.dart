import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/billing/billing_service.dart';
import 'package:cycle_app/data/billing/fake_billing_service.dart';
import 'package:cycle_app/data/billing/revenuecat_billing_service.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

const annual = BillingPlan(
  id: 'annual',
  annual: true,
  price: '\$39.99',
  monthlyEquivalent: '\$3.33',
  trialDays: 7,
);

Future<AppState> stateWith(FakeBillingService billing) async {
  SharedPreferences.setMockInitialValues({});
  final state = await AppState.load(
    await PreferencesAppRepository.create(),
    billing: billing,
  );
  addTearDown(state.dispose);
  return state;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('expired entitlement never grants Premium; lifetime does', () {
    expect(
      BillingStatus(active: true, expiresAt: DateTime(2000)).isPremium,
      isFalse,
    );
    expect(const BillingStatus(active: true).isPremium, isTrue);
    expect(BillingStatus(expiresAt: DateTime(2100)).isPremium, isFalse);
  });

  test(
    'launch refresh, restore and listener reflect store entitlements',
    () async {
      final fake = FakeBillingService(
        current: const BillingStatus(active: true),
        availablePlans: [annual],
      );
      final state = await stateWith(fake);
      expect(state.isPremium, isFalse);
      await state.refreshBilling();
      expect(state.isPremium, isTrue);
      expect(state.billingPlans.single.price, '\$39.99');
      fake.emit(const BillingStatus());
      expect(state.isPremium, isFalse);
      fake.restoreResult = const BillingStatus(active: true);
      await state.restorePurchases();
      expect(state.isPremium, isTrue);
      expect(state.billingError, isNull);
    },
  );

  test(
    'purchase cancellation stays free and does not report an error',
    () async {
      final fake = FakeBillingService()
        ..failure = const BillingException('', cancelled: true);
      final state = await stateWith(fake);
      await state.purchasePremium(annual);
      expect(state.isPremium, isFalse);
      expect(state.billingBusy, isFalse);
      expect(state.billingError, isNull);
    },
  );

  test('confirmed purchase grants Premium and carries trial expiry', () async {
    final end = DateTime.now().add(const Duration(days: 7));
    final state = await stateWith(
      FakeBillingService(
        purchaseResult: BillingStatus(
          active: true,
          expiresAt: end,
          trialEndsAt: end,
        ),
      ),
    );
    await state.purchasePremium(annual);
    expect(state.isPremium, isTrue);
    expect(state.billingStatus.trialEndsAt, end);
    expect(state.billingError, isNull);
    expect(state.claimPaywall(), isFalse);
  });

  test(
    'purchase failure and restore without entitlement remain free',
    () async {
      final fake = FakeBillingService()
        ..failure = const BillingException('Store unavailable');
      final state = await stateWith(fake);
      await state.purchasePremium(annual);
      expect(state.billingError, 'Store unavailable');
      expect(state.isPremium, isFalse);
      fake.failure = null;
      await state.restorePurchases();
      expect(state.billingError, contains('No active Premium'));
      expect(state.isPremium, isFalse);
    },
  );

  test('paywall opens once at a time, again after closing, and never blocks logging', () async {
    final state = await stateWith(FakeBillingService());
    expect(state.claimPaywall(), isTrue);
    expect(state.claimPaywall(), isFalse);
    // Closed: the next tap opens it again (App Review 3.1.1).
    state.releasePaywall();
    expect(state.claimPaywall(), isTrue);
    final day = DateTime(2026, 12, 1);
    await state.saveLog(day, DayLog()..note = 'A calm day');
    expect(state.logFor(day)?.note, 'A calm day');
    expect(state.isPremium, isFalse);
  });

  test('unconfigured production service cannot fake a purchase', () async {
    const service = UnavailableBillingService();
    expect((await service.status()).isPremium, isFalse);
    expect(await service.plans(), isEmpty);
    await expectLater(
      service.purchase(annual),
      throwsA(isA<BillingException>()),
    );
    await expectLater(service.restore(), throwsA(isA<BillingException>()));
  });

  test('unrelated store entitlement cannot grant premium', () {
    final info = CustomerInfo.fromJson({
      'entitlements': {'all': {}, 'active': {}},
      'allPurchaseDates': <String, String>{},
      'activeSubscriptions': <String>['other-product'],
      'allPurchasedProductIdentifiers': <String>['other-product'],
      'nonSubscriptionTransactions': <dynamic>[],
      'firstSeen': '2026-12-01T00:00:00Z',
      'originalAppUserId': 'anonymous',
      'allExpirationDates': <String, String>{},
      'requestDate': '2026-12-01T00:00:00Z',
    });
    expect(RevenueCatBillingService.fromCustomerInfo(info).isPremium, isFalse);
  });
}
