import 'dart:ui' show ImageFilter;

import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  try {
    await Navigator.of(context).push(
      CupertinoPageRoute<void>(builder: (_) => PremiumScreen(state: state)),
    );
  } finally {
    state.releasePaywall();
  }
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
            // DESIGN.md 49: a few loose petals over the wash.
            const Positioned(
              top: 40,
              left: 0,
              right: 0,
              child: FlowerDecor('petals_scatter', opacity: 0.35),
            ),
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
                            icon: Ix.close,
                            semanticLabel: l.premClose,
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(22, 0, 22, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              StaggerIn(
                                child: Column(
                                  children: [
                                    const _PremiumBadge(),
                                    const SizedBox(height: 14),
                                    Text(
                                      state.isPremium
                                          ? l.premHeadlineActive
                                          : trial
                                          ? l.pwHeadlineTrial(
                                              selected.trialDays,
                                            )
                                          : l.premHeadline,
                                      style: AppText.hero.copyWith(
                                        fontSize: 31,
                                        height: 1.12,
                                        color: AppColors.wine,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      l.premFree,
                                      style: AppText.bodySmall,
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),
                              // No store plans (offline, sandbox hiccup): say
                              // so plainly with a retry, never a guessed price
                              // (App Review 2.1 / 3.1.2).
                              if (plans.isEmpty && !widget.state.isPremium) ...[
                                Text(
                                  l.premSoon,
                                  style: AppText.bodySmall,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 12),
                                LumaButton.secondary(
                                  label: l.onbSplashTryAgain,
                                  icon: Ix.refresh,
                                  loading: widget.state.billingBusy,
                                  onPressed: widget.state.refreshBilling,
                                ),
                                const SizedBox(height: 20),
                              ],
                              if (plans.isNotEmpty) ...[
                                StaggerIn(
                                  index: 1,
                                  child: Column(
                                    children: [
                                      if (plans.any((p) => p.annual) &&
                                          plans.any((p) => !p.annual))
                                        _PlanToggle(
                                          annual: annual,
                                          onChanged: (v) {
                                            HapticFeedback.selectionClick();
                                            setState(() => annual = v);
                                          },
                                        ),
                                      if (selected != null) ...[
                                        const SizedBox(height: 14),
                                        _PriceLine(plan: selected),
                                      ],
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 20),
                              ],
                              if (trial && !state.isPremium) ...[
                                StaggerIn(
                                  index: 2,
                                  child: _TrialTimeline(plan: selected),
                                ),
                                const SizedBox(height: 24),
                              ],
                              StaggerIn(
                                index: 3,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 4,
                                        bottom: 10,
                                      ),
                                      child: Text(
                                        l.pwIncluded,
                                        style: AppText.titleSmall.copyWith(
                                          fontSize: 20,
                                          color: AppColors.wine,
                                        ),
                                      ),
                                    ),
                                    DecoratedBox(
                                      decoration: lumaFrost(radius: 24),
                                      child: Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Column(
                                          children: [
                                            _Benefit(
                                              icon: Ix.message,
                                              title: l.premBenefitAi,
                                              detail: l.premBenefitAiDetail,
                                            ),
                                            const SizedBox(height: 14),
                                            _Benefit(
                                              icon: Ix.trendUp,
                                              title: l.premBenefitInsights,
                                              detail:
                                                  l.premBenefitInsightsDetail,
                                            ),
                                            const SizedBox(height: 14),
                                            _Benefit(
                                              icon: Ix.journal,
                                              title: l.premBenefitReport,
                                              detail: l.premBenefitReportDetail,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 12),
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
        : '';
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
                  LumaIcon(
                    Ix.bold('check_circle'),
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
          if (terms.isNotEmpty)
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
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Color(0xD9FFF8FA),
            border: Border(top: BorderSide(color: Color(0x145A1F3D))),
          ),
          child: content,
        ),
      ),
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
      (icon: Ix.bold('unlock'), title: l.pwTodayTitle, body: l.pwTodayBody),
      (
        icon: Ix.bold('notification'),
        title: l.pwAnytimeTitle,
        body: l.pwAnytimeBody,
      ),
      (
        icon: Ix.bold('star'),
        title: l.pwChargeTitle(plan.trialDays),
        body: l.pwChargeBody(rate),
      ),
    ];
    // One continuous rose track: deep at "today", fading by the last step.
    const track = [Color(0xFFE07A98), Color(0xFFF5AFC5), Color(0xFFF8E3EA)];
    return DecoratedBox(
      decoration: lumaFrost(radius: 26),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 18, 8),
        child: Column(
          children: [
            for (var i = 0; i < steps.length; i++)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 34,
                      alignment: Alignment.topCenter,
                      padding: const EdgeInsets.only(top: 6),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            track[i],
                            i < steps.length - 1
                                ? track[i + 1]
                                : track[i].withValues(alpha: 0),
                          ],
                        ),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(i == 0 ? 17 : 0),
                        ),
                      ),
                      child: LumaIcon(
                        steps[i].icon,
                        size: 18,
                        color: i == steps.length - 1
                            ? AppColors.wine
                            : Colors.white,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: 4,
                          bottom: i < steps.length - 1 ? 18 : 12,
                        ),
                        child: MergeSemantics(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                steps[i].title,
                                style: AppText.titleSmall.copyWith(
                                  fontSize: 18,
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
  final Ix icon;
  final String title;
  final String detail;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: ShapeDecoration(
          color: const Color(0xFFF8E3EA),
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: LumaIcon(icon, color: AppColors.wine, size: 21),
      ),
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

/// "Petaly Premium" in a small pill with the mark, above the headline.
class _PremiumBadge extends StatelessWidget {
  const _PremiumBadge();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsetsDirectional.fromSTEB(10, 6, 14, 6),
    decoration: ShapeDecoration(
      color: Colors.white.withValues(alpha: 0.8),
      shape: const StadiumBorder(
        side: BorderSide(color: Color(0x1F5A1F3D), width: 0.5),
      ),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const LumaMark(size: 20),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            context.l10n.premTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.labelSmall.copyWith(
              color: AppColors.wine,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}

/// Yearly / Monthly as one segmented pill; a rose thumb slides to the choice.
class _PlanToggle extends StatelessWidget {
  const _PlanToggle({required this.annual, required this.onChanged});
  final bool annual;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget side(bool yearly) {
      final on = annual == yearly;
      return Expanded(
        child: Semantics(
          button: true,
          selected: on,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onChanged(yearly),
            child: SizedBox(
              height: 46,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      yearly ? l.premYearly : l.premMonthly,
                      maxLines: 1,
                      style: AppText.chip.copyWith(color: AppColors.wine),
                    ),
                    if (yearly) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: on ? Colors.white : AppColors.wine,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          l.pwBestValue.toUpperCase(),
                          style: AppText.labelSmall.copyWith(
                            color: on ? AppColors.wine : Colors.white,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.4,
                            fontSize: 9.5,
                            height: 1.1,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: ShapeDecoration(
        color: Colors.white.withValues(alpha: 0.75),
        shape: const StadiumBorder(
          side: BorderSide(color: Color(0x1A5A1F3D), width: 0.5),
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedAlign(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              alignment: annual
                  ? AlignmentDirectional.centerStart
                  : AlignmentDirectional.centerEnd,
              child: const FractionallySizedBox(
                widthFactor: 0.5,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    color: Color(0xFFF5AFC5),
                    shape: StadiumBorder(),
                  ),
                ),
              ),
            ),
          ),
          Row(children: [side(true), side(false)]),
        ],
      ),
    );
  }
}

/// The billed price, large, and the monthly figure under it, smaller
/// (App Review 3.1.2: the billed amount is the most prominent).
class _PriceLine extends StatelessWidget {
  const _PriceLine({required this.plan});
  final BillingPlan plan;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final billed = plan.annual
        ? l.premPerYear(plan.price)
        : l.premPerMonth(plan.price);
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, 0.15),
            end: Offset.zero,
          ).animate(a),
          child: child,
        ),
      ),
      child: Column(
        key: ValueKey(plan.id),
        children: [
          Text(
            billed,
            style: AppText.titleSmall.copyWith(
              fontSize: 24,
              color: AppColors.wine,
            ),
            textAlign: TextAlign.center,
          ),
          if (plan.annual && plan.monthlyEquivalent != null)
            Text(
              l.premAboutMonthly(plan.monthlyEquivalent!),
              style: AppText.caption,
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }
}
