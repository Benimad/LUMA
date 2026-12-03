import 'package:flutter_test/flutter_test.dart';
import 'package:cycle_app/domain/services/trial_reminder.dart';

void main() {
  final now = DateTime(2026, 12, 1, 12);
  final end = now.add(const Duration(days: 7));
  test(
    'warns two days before trial expiry, with explicit cancellation copy',
    () {
      final plan = planTrialReminder(
        trialEndsAt: end,
        allowed: true,
        discreet: false,
        now: now,
      )!;
      expect(plan.at, end.subtract(const Duration(days: 2)));
      expect(plan.body, contains("You won't be charged if you cancel before."));
    },
  );
  test('respects opt-out, past warnings and missing trial', () {
    expect(
      planTrialReminder(
        trialEndsAt: end,
        allowed: false,
        discreet: false,
        now: now,
      ),
      isNull,
    );
    expect(
      planTrialReminder(
        trialEndsAt: null,
        allowed: true,
        discreet: false,
        now: now,
      ),
      isNull,
    );
    expect(
      planTrialReminder(
        trialEndsAt: now.add(const Duration(days: 1)),
        allowed: true,
        discreet: false,
        now: now,
      ),
      isNull,
    );
  });
  test('discreet lock screen copy hides subscription details', () {
    final plan = planTrialReminder(
      trialEndsAt: end,
      allowed: true,
      discreet: true,
      now: now,
    )!;
    expect(plan.title, 'Petaly');
    expect(plan.body.toLowerCase(), isNot(contains('trial')));
    expect(plan.body, isNot(contains('charged')));
  });
}
