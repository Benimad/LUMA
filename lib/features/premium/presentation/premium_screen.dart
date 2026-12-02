import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/config/env.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/billing/billing_service.dart';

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
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'This page is not available yet. Please try again later.',
        ),
      ),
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
                              child: Text('LUMA Premium', style: AppText.label),
                            ),
                            LumaIconButton(
                              icon: PhosphorIconsRegular.x,
                              semanticLabel: 'Close Premium',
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
                                    ? 'Your space for more insight'
                                    : 'A little more insight,\nwith LUMA Premium',
                                style: AppText.title.copyWith(
                                  fontSize: 28,
                                  color: AppColors.wine,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Your cycle tracking stays free. Always.',
                                style: AppText.bodySmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 24),
                              DecoratedBox(
                                decoration: lumaFrost(radius: 24),
                                child: const Padding(
                                  padding: EdgeInsets.all(18),
                                  child: Column(
                                    children: [
                                      _Benefit(
                                        icon:
                                            PhosphorIconsRegular.chatCircleDots,
                                        title: 'More room for your questions',
                                        detail: 'Expanded AI conversations · Coming soon',
                                      ),
                                      SizedBox(height: 16),
                                      _Benefit(
                                        icon: PhosphorIconsRegular.chartLineUp,
                                        title: 'A closer look at your patterns',
                                        detail:
                                            'Advanced insights · Coming soon',
                                      ),
                                      SizedBox(height: 16),
                                      _Benefit(
                                        icon: PhosphorIconsRegular.notebook,
                                        title: 'Time to reflect on your week',
                                        detail:
                                            'Weekly AI reports · Coming soon',
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 22),
                              if (plans.isEmpty) ...[
                                const Text(
                                  'Planned plans · USD',
                                  style: AppText.caption,
                                ),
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
                                    ? '${selected.trialDays}-day free trial, then ${selected.price}/${annual ? 'year' : 'month'}. Cancel anytime in Settings.'
                                    : selected != null
                                    ? '${selected.price}/${annual ? 'year' : 'month'}. Renews automatically. Cancel anytime in Settings.'
                                    : 'Planned annual offer: 7-day free trial, then \$39.99/year. Cancel anytime in Settings. Eligibility is confirmed by the store.',
                                style: AppText.bodySmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              if (state.billingError != null)
                                Semantics(
                                  liveRegion: true,
                                  child: Text(
                                    state.billingError!,
                                    style: AppText.bodySmall,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              if (!available && !state.isPremium)
                                const Text(
                                  'Premium is coming soon. Purchases are not available yet.',
                                  style: AppText.bodySmall,
                                  textAlign: TextAlign.center,
                                ),
                              if (state.isPremium)
                                const Text(
                                  'Premium is active on your account.',
                                  style: AppText.label,
                                  textAlign: TextAlign.center,
                                ),
                              const SizedBox(height: 12),
                              LumaButton(
                                label: state.isPremium
                                    ? 'Premium active'
                                    : selected != null && selected.trialDays > 0
                                    ? 'Start free trial'
                                    : 'Continue with Premium',
                                loading: state.billingBusy,
                                onPressed: available && !state.billingBusy
                                    ? () => state.purchasePremium(selected)
                                    : null,
                              ),
                              const SizedBox(height: 8),
                              LumaButton.text(
                                label: 'Restore purchases',
                                expand: true,
                                onPressed: state.billingBusy
                                    ? null
                                    : () async {
                                        await state.restorePurchases();
                                        if (context.mounted &&
                                            state.billingError == null) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    state.isPremium
                                                        ? 'Purchases restored.'
                                                        : 'No active subscription found.',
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
                                    label: 'Terms',
                                    onPressed: () =>
                                        openPremiumLink(context, Env.termsUrl),
                                  ),
                                  LumaButton.text(
                                    label: 'Privacy',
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
  Widget build(BuildContext context) => Semantics(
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
                  Text(annual ? 'Yearly' : 'Monthly', style: AppText.label),
                  if (plan == null)
                    const Text('Planned · USD', style: AppText.caption),
                  Text(
                    '${plan?.price ?? (annual ? '\$39.99' : '\$7.99')}/${annual ? 'year' : 'month'}',
                    style: AppText.body,
                  ),
                  if (annual)
                    Text(
                      plan?.monthlyEquivalent == null
                          ? 'about \$3.33/month'
                          : 'about ${plan!.monthlyEquivalent}/month',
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
