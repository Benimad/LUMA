/// Store-independent purchase models. Health logs never cross this boundary.
class BillingStatus {
  const BillingStatus({
    this.active = false,
    this.expiresAt,
    this.trialEndsAt,
    this.managementUrl,
  });

  final bool active;
  final DateTime? expiresAt;
  final DateTime? trialEndsAt;
  final String? managementUrl;

  bool get isPremium =>
      active && (expiresAt == null || expiresAt!.isAfter(DateTime.now()));
}

class BillingPlan {
  const BillingPlan({
    required this.id,
    required this.annual,
    required this.price,
    this.monthlyEquivalent,
    this.trialDays = 0,
  });

  final String id;
  final bool annual;
  final String price;
  final String? monthlyEquivalent;

  /// Zero unless the store confirms this customer has an eligible free trial.
  final int trialDays;
}

class BillingException implements Exception {
  const BillingException(this.message, {this.cancelled = false});
  final String message;
  final bool cancelled;
}

abstract interface class BillingService {
  Stream<BillingStatus> get changes;
  Future<BillingStatus> status();
  Future<List<BillingPlan>> plans();
  Future<BillingStatus> purchase(BillingPlan plan);
  Future<BillingStatus> restore();
  void dispose();
}

/// Production fallback: unavailable purchases never grant an entitlement.
class UnavailableBillingService implements BillingService {
  const UnavailableBillingService();
  @override
  Stream<BillingStatus> get changes => const Stream.empty();
  @override
  Future<BillingStatus> status() async => const BillingStatus();
  @override
  Future<List<BillingPlan>> plans() async => const [];
  @override
  Future<BillingStatus> purchase(BillingPlan plan) async =>
      throw const BillingException(
        'Purchases are not available yet. Your tracking stays free.',
      );
  @override
  Future<BillingStatus> restore() async => throw const BillingException(
    'Purchases are not available on this device yet. Try again later.',
  );
  @override
  void dispose() {}
}
