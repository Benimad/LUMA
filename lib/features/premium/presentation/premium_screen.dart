import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/config/env.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/billing/billing_service.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// A billing problem in the user's language.
String billingIssueText(AppLocalizations l, BillingIssue issue) =>
    switch (issue) {
      BillingIssue.processing => l.premErrProcessing,
      BillingIssue.notFound => l.premErrNotFound,
      BillingIssue.unreachable => l.premErrUnreachable,
      BillingIssue.purchaseFailed => l.premErrPurchaseFailed,
      BillingIssue.restoreFailed => l.premErrRestoreFailed,
      BillingIssue.unavailable => l.premErrUnavailable,
    };

Future<void> openPremium(BuildContext context, AppState state) async {
  if (!state.claimPaywall()) return;
  await Navigator.of(
    context,
  ).push(CupertinoPageRoute<void>(builder: (_) => PremiumScreen(state: state)));
}

/// Opens only configured HTTPS destinations; missing legal pages are explained.
Future<void> openPremiumLink(BuildContext context, String value) async {
  final uri = Uri.tryParse(value);
  var opened = false;
  if (uri != null && uri.scheme == 'https' && uri.host.isNotEmpty) {
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      /* The user can retry without losing their place. */
    }
  }
  if (!opened && context.mounted) {
    showLumaToast(
      context,
      context.l10n.premLinkUnavailable,
      kind: ToastKind.info,
    );
  }
}

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({super.key, required this.state});
  final AppState state;

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  bool annual = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.state.refreshBilling();
    });
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.state,
    builder: (context, _) {
      final l = context.l10n;
      final state = widget.state;
      final plans = state.billingPlans;
      final matching = plans.where((p) => p.annual == annual);
      final selected = matching.isEmpty ? null : matching.first;
      final trial = selected != null && selected.trialDays > 0;
      // Small screens and large text: the purchase area scrolls with the page
      // instead of pinning, so the content never gets squeezed out.
      final pinned =
          MediaQuery.sizeOf(context).height >= 700 &&
          MediaQuery.textScalerOf(context).scale(16) <= 21;
      final bar = _BottomBar(
        state: state,
        selected: selected,
        annual: annual,
        trial: trial,
        available:
            Env.premiumSalesEnabled &&
            Env.hasLegalUrls &&
            selected != null &&
            !state.isPremium,
        pinned: pinned,
      );
      return Scaffold(
        body: Stack(
          children: [
            const Positioned.fill(child: BlushBackground()),
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: LumaIconButton(
                            icon: PhosphorIconsRegular.x,
                            semanticLabel: l.premClose,
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Center(child: _PremiumEmblem()),
                              const SizedBox(height: 18),
                              Text(
                                state.isPremium
                                    ? l.premHeadlineActive
                                    : trial
                                    ? l.pwHeadlineTrial(selected.trialDays)
                                    : l.premHeadline,
                                style: AppText.headline,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                l.premFree,
                                style: AppText.bodySmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 24),
                              if (trial && !state.isPremium) ...[
                                _TrialTimeline(plan: selected),
                                const SizedBox(height: 26),
                              ],
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Text(
                                  l.pwIncluded,
                                  style: AppText.label.copyWith(
                                    color: AppColors.wine,
                                  ),
                                ),
                              ),
                              DecoratedBox(
                                decoration: lumaFrost(radius: 24),
                                child: Padding(
                                  padding: const EdgeInsets.all(18),
                                  child: Column(
                                    children: [
                                      _Benefit(
                                        icon:
                                            PhosphorIconsRegular.chatCircleDots,
                                        title: l.premBenefitAi,
                                        detail: l.premBenefitAiDetail,
                                      ),
                                      const SizedBox(height: 16),
                                      _Benefit(
                                        icon: PhosphorIconsRegular.chartLineUp,
                                        title: l.premBenefitInsights,
                                        detail: l.premBenefitInsightsDetail,
                                      ),
                                      const SizedBox(height: 16),
                                      _Benefit(
                                        icon: PhosphorIconsRegular.notebook,
                                        title: l.premBenefitReport,
                                        detail: l.premBenefitReportDetail,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 22),
                              if (plans.isEmpty) ...[
                                Text(l.premPlannedUsd, style: AppText.caption),
                                const SizedBox(height: 8),
                              ],
                              for (final yearly in [true, false]) ...[
                                _PlanChoice(
                                  annual: yearly,
                                  selected: annual == yearly,
                                  plan: plans
                                      .where((p) => p.annual == yearly)
                                      .firstOrNull,
                                  onTap: () {
                                    HapticFeedback.selectionClick();
                                    setState(() => annual = yearly);
                                  },
                                ),
                                const SizedBox(height: 12),
                              ],
                              if (!pinned) bar,
                            ],
                          ),
                        ),
                      ),
                      if (pinned) bar,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

/// The pinned purchase area: what happens today, the button, the small print.
class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.state,
    required this.selected,
    required this.annual,
    required this.trial,
    required this.available,
    required this.pinned,
  });

  final AppState state;
  final BillingPlan? selected;
  final bool annual;
  final bool trial;
  final bool available;
  final bool pinned;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final plan = selected;
    final terms = plan != null && plan.trialDays > 0
        ? (annual
              ? l.premTrialYear(plan.trialDays, plan.price)
              : l.premTrialMonth(plan.trialDays, plan.price))
        : plan != null
        ? (annual ? l.premRenewYear(plan.price) : l.premRenewMonth(plan.price))
        : l.premPlannedOffer(_plannedYearly);
    final content = Padding(
      padding: EdgeInsets.fromLTRB(pinned ? 24 : 0, 14, pinned ? 24 : 0, 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (state.billingIssue != null)
            Semantics(
              liveRegion: true,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  billingIssueText(l, state.billingIssue!),
                  style: AppText.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          if (!available && !state.isPremium)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                l.premSoon,
                style: AppText.bodySmall,
                textAlign: TextAlign.center,
              ),
            ),
          if (state.isPremium)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                l.premActiveNote,
                style: AppText.label,
                textAlign: TextAlign.center,
              ),
            ),
          if (trial && !state.isPremium)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    PhosphorIconsFill.checkCircle,
                    size: 16,
                    color: AppColors.success,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l.pwNoPaymentToday,
                    style: AppText.labelSmall.copyWith(
                      color: AppColors.wine,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          LumaButton(
            label: state.isPremium
                ? l.premActiveButton
                : trial
                ? l.premStartTrial
                : l.premContinue,
            loading: state.billingBusy,
            onPressed: available && plan != null && !state.billingBusy
                ? () => state.purchasePremium(plan)
                : null,
          ),
          const SizedBox(height: 8),
          Text(terms, style: AppText.caption, textAlign: TextAlign.center),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 18,
            children: [
              _SmallLink(
                label: l.premRestore,
                onTap: state.billingBusy
                    ? null
                    : () async {
                        await state.restorePurchases();
                        if (context.mounted && state.billingIssue == null) {
                          showLumaToast(
                            context,
                            state.isPremium
                                ? l.premRestored
                                : l.premNoSubscription,
                            kind: state.isPremium
                                ? ToastKind.success
                                : ToastKind.info,
                          );
                        }
                      },
              ),
              _SmallLink(
                label: l.premTerms,
                onTap: () => openPremiumLink(context, Env.termsUrl),
              ),
              _SmallLink(
                label: l.premPrivacy,
                onTap: () => openPremiumLink(context, Env.privacyUrl),
              ),
            ],
          ),
        ],
      ),
    );
    if (!pinned) return content;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xF2FFF8FA),
        border: const Border(top: BorderSide(color: AppColors.hairline)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x147A2E52),
            blurRadius: 24,
            offset: Offset(0, -8),
          ),
        ],
      ),
      child: content,
    );
  }
}

/// A quiet text link for the small print (restore, terms, privacy).
class _SmallLink extends StatelessWidget {
  const _SmallLink({required this.label, required this.onTap});
  final String label;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Center(
          widthFactor: 1,
          child: Text(
            label,
            style: AppText.labelSmall.copyWith(
              color: onTap == null ? AppColors.outline : AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    ),
  );
}

/// Planned prices shown before the store has plans (never translated).
const _plannedYearly = '\$39.99';
const _plannedMonthly = '\$7.99';
const _plannedMonthlyEquivalent = '\$3.33';

class _PremiumEmblem extends StatelessWidget {
  const _PremiumEmblem();
  @override
  Widget build(BuildContext context) => Container(
    width: 76,
    height: 76,
    decoration: BoxDecoration(
      color: AppColors.primarySoft,
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 3),
      boxShadow: const [
        BoxShadow(
          color: Color(0x337A2E52),
          blurRadius: 28,
          offset: Offset(0, 10),
        ),
      ],
    ),
    child: const Icon(
      PhosphorIconsFill.sparkle,
      color: AppColors.primary,
      size: 34,
    ),
  );
}

/// "How your free trial works", as an honest timeline: today, any time (the
/// user can cancel), and the day the subscription starts. Petaly sends no
/// trial reminder, so none is promised.
class _TrialTimeline extends StatelessWidget {
  const _TrialTimeline({required this.plan});
  final BillingPlan plan;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    // A word joiner keeps "$39.99/year" from breaking at the slash.
    final rate =
        (plan.annual ? l.premPerYear(plan.price) : l.premPerMonth(plan.price))
            .replaceAll('/', '/\u2060');
    final steps = [
      (
        icon: PhosphorIconsFill.lockKeyOpen,
        title: l.pwTodayTitle,
        body: l.pwTodayBody,
      ),
      (
        icon: PhosphorIconsFill.bellSimple,
        title: l.pwAnytimeTitle,
        body: l.pwAnytimeBody,
      ),
      (
        icon: PhosphorIconsFill.star,
        title: l.pwChargeTitle(plan.trialDays),
        body: l.pwChargeBody(rate),
      ),
    ];
    return DecoratedBox(
      decoration: lumaFrost(radius: 24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 20, 18, 6),
        child: Column(
          children: [
            for (var i = 0; i < steps.length; i++)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: 36,
                      child: Column(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: i == 0
                                  ? AppColors.primary
                                  : AppColors.primarySoft,
                            ),
                            child: Icon(
                              steps[i].icon,
                              size: 18,
                              color: i == 0 ? Colors.white : AppColors.primary,
                            ),
                          ),
                          if (i < steps.length - 1)
                            Expanded(
                              child: Container(
                                width: 2,
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.primarySoft,
                                  borderRadius: BorderRadius.circular(1),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          bottom: i < steps.length - 1 ? 18 : 14,
                        ),
                        child: MergeSemantics(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                steps[i].title,
                                style: AppText.label.copyWith(
                                  color: AppColors.wine,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(steps[i].body, style: AppText.bodySmall),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({
    required this.icon,
    required this.title,
    required this.detail,
  });
  final IconData icon;
  final String title;
  final String detail;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, color: AppColors.primary, size: 24),
      const SizedBox(width: 14),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppText.label),
            const SizedBox(height: 3),
            Text(detail, style: AppText.caption),
          ],
        ),
      ),
    ],
  );
}

class _PlanChoice extends StatelessWidget {
  const _PlanChoice({
    required this.annual,
    required this.selected,
    required this.plan,
    required this.onTap,
  });
  final bool annual;
  final bool selected;
  final BillingPlan? plan;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final price = plan?.price ?? (annual ? _plannedYearly : _plannedMonthly);
    return Semantics(
      selected: selected,
      button: true,
      child: LumaPressable(
        onPressed: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: ShapeDecoration(
            color: lumaFrost().color,
            shadows: lumaFrost().shadows,
            shape: RoundedSuperellipseBorder(
              borderRadius: BorderRadius.circular(22),
              side: BorderSide(
                color: selected ? AppColors.primary : AppColors.hairline,
                width: selected ? 2 : 1,
              ),
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected
                    ? PhosphorIconsFill.checkCircle
                    : PhosphorIconsRegular.circle,
                color: selected ? AppColors.primary : AppColors.outline,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        Text(
                          annual ? l.premYearly : l.premMonthly,
                          style: AppText.label,
                        ),
                        if (annual)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              l.pwBestValue.toUpperCase(),
                              style: AppText.labelSmall.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                                fontSize: 10,
                              ),
                            ),
                          ),
                      ],
                    ),
                    if (plan == null)
                      Text(l.premPlannedTag, style: AppText.caption),
                    Text(
                      annual ? l.premPerYear(price) : l.premPerMonth(price),
                      style: AppText.body,
                    ),
                    // A store plan without a monthly figure shows none.
                    if (annual &&
                        (plan == null || plan!.monthlyEquivalent != null))
                      Text(
                        l.premAboutMonthly(
                          plan?.monthlyEquivalent ?? _plannedMonthlyEquivalent,
                        ),
                        style: AppText.caption,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
