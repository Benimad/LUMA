import 'dart:async';

import 'billing_service.dart';

/// Explicit test dependency; never selected automatically by the app.
class FakeBillingService implements BillingService {
  FakeBillingService({
    this.current = const BillingStatus(),
    this.availablePlans = const [],
    this.purchaseResult = const BillingStatus(active: true),
    this.restoreResult = const BillingStatus(),
  });
  BillingStatus current;
  List<BillingPlan> availablePlans;
  BillingStatus purchaseResult;
  BillingStatus restoreResult;
  BillingException? failure;
  int purchaseCalls = 0;
  final _changes = StreamController<BillingStatus>.broadcast(sync: true);
  @override
  Stream<BillingStatus> get changes => _changes.stream;
  void emit(BillingStatus value) {
    current = value;
    _changes.add(value);
  }

  @override
  Future<BillingStatus> status() async {
    if (failure != null) throw failure!;
    return current;
  }

  @override
  Future<List<BillingPlan>> plans() async => availablePlans;
  @override
  Future<BillingStatus> purchase(BillingPlan plan) async {
    purchaseCalls++;
    if (failure != null) throw failure!;
    emit(purchaseResult);
    return current;
  }

  @override
  Future<BillingStatus> restore() async {
    if (failure != null) throw failure!;
    emit(restoreResult);
    return current;
  }

  @override
  void dispose() {
    _changes.close();
  }
}
