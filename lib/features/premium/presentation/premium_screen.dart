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
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.premLinkUnavailable)));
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
      final available =
          Env.premiumSalesEnabled &&
          Env.hasLegalUrls &&
          selected != null &&
          !state.isPremium;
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
                          horizontal: 20,
                          vertical: 8,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(l.premTitle, style: AppText.label),
                            ),
                            LumaIconButton(
                              icon: PhosphorIconsRegular.x,
                              semanticLabel: l.premClose,
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Center(child: _PremiumEmblem()),
                              const SizedBox(height: 20),
                              Text(
                                state.isPremium
                                    ? l.premHeadlineActive
                                    : l.premHeadline,
                                style: AppText.title.copyWith(
                                  fontSize: 28,
                                  color: AppColors.wine,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                l.premFree,
                                style: AppText.bodySmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 24),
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
                              Text(
                                selected != null && selected.trialDays > 0
                                    ? (annual
                                          ? l.premTrialYear(
                                              selected.trialDays,
                                              selected.price,
                                            )
                                          : l.premTrialMonth(
                                              selected.trialDays,
                                              selected.price,
                                            ))
                                    : selected != null
                                    ? (annual
                                          ? l.premRenewYear(selected.price)
                                          : l.premRenewMonth(selected.price))
                                    : l.premPlannedOffer(_plannedYearly),
                                style: AppText.bodySmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              if (state.billingIssue != null)
                                Semantics(
                                  liveRegion: true,
                                  child: Text(
                                    billingIssueText(l, state.billingIssue!),
                                    style: AppText.bodySmall,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              if (!available && !state.isPremium)
                                Text(
                                  l.premSoon,
                                  style: AppText.bodySmall,
                                  textAlign: TextAlign.center,
                                ),
                              if (state.isPremium)
                                Text(
                                  l.premActiveNote,
                                  style: AppText.label,
                                  textAlign: TextAlign.center,
                                ),
                              const SizedBox(height: 12),
                              LumaButton(
                                label: state.isPremium
                                    ? l.premActiveButton
                                    : selected != null && selected.trialDays > 0
                                    ? l.premStartTrial
                                    : l.premContinue,
                                loading: state.billingBusy,
                                onPressed: available && !state.billingBusy
                                    ? () => state.purchasePremium(selected)
                                    : null,
                              ),
                              const SizedBox(height: 8),
                              LumaButton.text(
                                label: l.premRestore,
                                expand: true,
                                onPressed: state.billingBusy
                                    ? null
                                    : () async {
                                        await state.restorePurchases();
                                        if (context.mounted &&
                                            state.billingIssue == null) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    state.isPremium
                                                        ? l.premRestored
                                                        : l.premNoSubscription,
                                                  ),
                                                ),
                                              );
                                        }
                                      },
                              ),
                              Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 12,
                                children: [
                                  LumaButton.text(
                                    label: l.premTerms,
                                    onPressed: () =>
                                        openPremiumLink(context, Env.termsUrl),
                                  ),
                                  LumaButton.text(
                                    label: l.premPrivacy,
                                    onPressed: () => openPremiumLink(
                                      context,
                                      Env.privacyUrl,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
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

/// Planned prices shown before the store has plans (never translated).
const _plannedYearly = '\$39.99';
const _plannedMonthly = '\$7.99';
const _plannedMonthlyEquivalent = '\$3.33';

class _PremiumEmblem extends StatelessWidget {
  const _PremiumEmblem();
  @override
  Widget build(BuildContext context) => Container(
    width: 64,
    height: 64,
    decoration: const BoxDecoration(
      color: AppColors.primarySoft,
      shape: BoxShape.circle,
    ),
    child: const Icon(
      PhosphorIconsRegular.sparkle,
      color: AppColors.primary,
      size: 32,
    ),
  );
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
                    Text(
                      annual ? l.premYearly : l.premMonthly,
                      style: AppText.label,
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
