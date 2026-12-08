import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:cycle_app/core/config/env.dart';

import 'billing_service.dart';

class RevenueCatBillingService implements BillingService {
  RevenueCatBillingService._() {
    _listener = (info) => _changes.add(fromCustomerInfo(info));
    Purchases.addCustomerInfoUpdateListener(_listener);
  }
  final _changes = StreamController<BillingStatus>.broadcast(sync: true);
  late final CustomerInfoUpdateListener _listener;
  final Map<String, Package> _packages = {};

  static Future<BillingService> create() async {
    if (kIsWeb) return const UnavailableBillingService();
    final key = switch (defaultTargetPlatform) {
      TargetPlatform.iOS => Env.revenueCatIosKey,
      TargetPlatform.android => Env.revenueCatAndroidKey,
      _ => '',
    };
    if (key.isEmpty) return const UnavailableBillingService();
    // Debug builds print the store's own error text (not shown to users).
    await Purchases.setLogLevel(kDebugMode ? LogLevel.debug : LogLevel.warn);
    await Purchases.configure(PurchasesConfiguration(key));
    return RevenueCatBillingService._();
  }

  /// Only the named entitlement grants Premium; unrelated products do not.
  static BillingStatus fromCustomerInfo(CustomerInfo info) {
    final entitlement = info.entitlements.all['premium'];
    return BillingStatus(
      active: entitlement?.isActive ?? false,
      expiresAt: DateTime.tryParse(entitlement?.expirationDate ?? ''),
      trialEndsAt:
          entitlement?.isActive == true &&
              entitlement?.periodType == PeriodType.trial
          ? DateTime.tryParse(entitlement?.expirationDate ?? '')
          : null,
      managementUrl: info.managementURL,
    );
  }

  @override
  Stream<BillingStatus> get changes => _changes.stream;
  @override
  Future<BillingStatus> status() async =>
      fromCustomerInfo(await Purchases.getCustomerInfo());

  @override
  Future<List<BillingPlan>> plans() async {
    final offering = (await Purchases.getOfferings()).current;
    final packages =
        offering?.availablePackages
            .where(
              (p) =>
                  p.packageType == PackageType.annual ||
                  p.packageType == PackageType.monthly,
            )
            .toList() ??
        <Package>[];
    _packages.clear();
    Map<String, IntroEligibility> eligibility = {};
    if (defaultTargetPlatform == TargetPlatform.iOS && packages.isNotEmpty) {
      eligibility = await Purchases.checkTrialOrIntroductoryPriceEligibility(
        packages.map((p) => p.storeProduct.identifier).toList(),
      );
    }
    return packages.map((p) {
      _packages[p.identifier] = p;
      final product = p.storeProduct;
      final intro = product.introductoryPrice;
      final eligible =
          eligibility[product.identifier]?.status ==
          IntroEligibilityStatus.introEligibilityStatusEligible;
      // Android's eligibility API returns unknown. Do not advertise a trial
      // until a selected eligible offer can be confirmed on that platform.
      final days = eligible && intro?.price == 0
          ? switch (intro!.periodUnit) {
              PeriodUnit.day => intro.periodNumberOfUnits * intro.cycles,
              PeriodUnit.week => intro.periodNumberOfUnits * intro.cycles * 7,
              _ => 0,
            }
          : 0;
      final annual = p.packageType == PackageType.annual;
      return BillingPlan(
        id: p.identifier,
        annual: annual,
        price: product.priceString,
        monthlyEquivalent: annual
            ? NumberFormat.simpleCurrency(
                name: product.currencyCode,
              ).format(product.price / 12)
            : null,
        trialDays: days,
      );
    }).toList();
  }

  @override
  Future<BillingStatus> purchase(BillingPlan plan) async {
    if (!Env.premiumSalesEnabled || !Env.hasLegalUrls) {
      throw const BillingException(
        'Premium is not available to buy yet. Your tracking stays free.',
      );
    }
    final package = _packages[plan.id];
    if (package == null) {
      throw const BillingException(
        'This plan is no longer available. Refresh and try again.',
      );
    }
    try {
      return fromCustomerInfo(
        (await Purchases.purchase(
          PurchaseParams.package(package),
        )).customerInfo,
      );
    } on PlatformException catch (e) {
      if (PurchasesErrorHelper.getErrorCode(e) ==
          PurchasesErrorCode.purchaseCancelledError) {
        throw const BillingException('', cancelled: true);
      }
      throw const BillingException(
        "Couldn't complete the purchase. Try again.",
      );
    }
  }

  @override
  Future<BillingStatus> restore() async {
    try {
      return fromCustomerInfo(await Purchases.restorePurchases());
    } on PlatformException {
      throw const BillingException(
        "Couldn't restore purchases. Check your connection and try again.",
      );
    }
  }

  @override
  void dispose() {
    Purchases.removeCustomerInfoUpdateListener(_listener);
    _changes.close();
  }
}
