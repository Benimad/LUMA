import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/backup_controller.dart';
import 'package:cycle_app/application/health_controller.dart';
import 'package:cycle_app/features/health/presentation/health_screen.dart';
import 'package:cycle_app/features/account/presentation/account_screen.dart';
import 'package:cycle_app/core/config/env.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart'
    show Goals;
import 'package:cycle_app/features/onboarding/presentation/steps/reference_kit.dart';
import 'package:cycle_app/features/premium/presentation/premium_screen.dart';
import 'package:cycle_app/features/settings/presentation/data_actions.dart';
import 'package:cycle_app/features/settings/presentation/language_sheet.dart';
import 'package:cycle_app/features/settings/presentation/reminders_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/features/settings/presentation/settings_pages.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// Settings, opened from the avatar on Today (DESIGN.md 22). Logic from
/// Flo's settings on Mobbin: profile header, "Your experience" mode cards,
/// Premium card, grouped sections, "Your data is protected", legal links.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.state});

  final AppState state;

  void _push(BuildContext context, Widget page) =>
      Navigator.of(context)
          .push(CupertinoPageRoute<void>(builder: (_) => page));

  static const _modes = [
    (Goals.track, 'settings_cycle'),
    (Goals.trying, 'settings_conceive'),
    (Goals.pregnancy, 'settings_pregnancy'),
    (Goals.body, 'settings_energy'),
  ];

  Future<void> _changeMode(BuildContext context, String goal) async {
    if (goal == state.goal) return;
    HapticFeedback.selectionClick();
    await state.changeGoal(goal);
    if (!context.mounted) return;
    if (goal == Goals.pregnancy && state.dueDate == null) {
      await _askDueDate(context);
    }
    if (!context.mounted) return;
    showLumaToast(
      context,
      context.l10n.svModeChanged(goalLabel(context.l10n, goal)),
    );
  }

  /// Optional due date when switching to pregnancy (like onboarding).
  Future<void> _askDueDate(BuildContext context) async {
    final today = dateOnly(DateTime.now());
    DateTime? picked;
    final ok = await g.showGlassSheet<bool>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, setSheet) => Material(
          type: MaterialType.transparency,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    c.l10n.svPregnancyDueTitle,
                    textAlign: TextAlign.center,
                    style: AppText.hero.copyWith(fontSize: 22),
                  ),
                  const SizedBox(height: 14),
                  LumaMonthCalendar(
                    firstDate: addDays(today, -35),
                    lastDate: addDays(today, 310),
                    selected: picked,
                    onSelected: (d) => setSheet(() => picked = d),
                  ),
                  const SizedBox(height: 14),
                  LumaButton(
                    label: c.l10n.commonSave,
                    arrow: false,
                    onPressed: picked == null
                        ? null
                        : () => Navigator.of(c).pop(true),
                  ),
                  LumaButton.text(
                    label: c.l10n.commonSkipForNow,
                    onPressed: () => Navigator.of(c).pop(false),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    if (ok == true && picked != null) await state.updateDueDate(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final s = state;
        final remindersOn = [
          s.reminders.periodSoon,
          s.reminders.periodStart,
          s.reminders.fertile,
          s.reminders.dailyLog,
          s.reminders.pill,
        ].where((v) => v).length;
        return SettingsPage(
          title: l.setTitle,
          children: [
            // Profile header.
            Center(
              child: Semantics(
                button: true,
                label: l.svViewProfile,
                child: LumaPressable(
                  pressedScale: 0.96,
                  onPressed: () => _push(context, ProfileScreen(state: s)),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      ProfileAvatar(state: s, size: 92),
                      PositionedDirectional(
                        end: -2,
                        bottom: 2,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            PhosphorIconsBold.pencilSimple,
                            size: 13,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              s.displayName.trim().isEmpty ? l.svAddName : s.displayName,
              textAlign: TextAlign.center,
              style: AppText.title.copyWith(color: settingsTitleColor),
            ),
            if (s.isPremium) ...[
              const SizedBox(height: 6),
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF8B3A5E), Color(0xFFE07A98)],
                    ),
                    borderRadius: AppRadii.pillBorder,
                  ),
                  child: Text(
                    l.premTitle,
                    style: AppText.caption.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 10),
            Center(
              child: LumaPressable(
                semanticLabel: l.svViewProfile,
                onPressed: () => _push(context, ProfileScreen(state: s)),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: lumaFrost(radius: 20),
                  child: ExcludeSemantics(
                    child: Text(
                      l.svViewProfile,
                      style: AppText.label.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Your Petaly experience: the app mode.
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 4, bottom: 10),
              child: Text(
                l.svExperienceTitle,
                style: AppText.title.copyWith(color: settingsTitleColor),
              ),
            ),
            LayoutBuilder(
              builder: (context, c) {
                final w = (c.maxWidth - 12) / 2;
                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    for (final (goal, art) in _modes)
                      SizedBox(
                        width: w,
                        child: RefOptionCard(
                          label: goalLabel(l, goal),
                          art: art,
                          artSize: 48,
                          selected: s.goal == goal,
                          height: 112,
                          onTap: () => _changeMode(context, goal),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 22),

            // Premium card.
            _PremiumCard(state: s),
            const SizedBox(height: 22),

            SettingsSection(
              title: l.svSecCycle,
              children: [
                SettingsRow(
                  icon: PhosphorIconsRegular.arrowsClockwise,
                  title: l.svCycleOvulation,
                  subtitle: l.svCycleSummary(s.cycleLength, s.periodLength),
                  onTap: () => _push(context, CycleSettingsScreen(state: s)),
                ),
                SettingsRow(
                  icon: PhosphorIconsRegular.bell,
                  title: l.remTitle,
                  subtitle: remindersOn == 0
                      ? l.setRemindersAllOff
                      : l.setRemindersOn(remindersOn),
                  onTap: () => _push(context, RemindersScreen(state: s)),
                ),
              ],
            ),
            SettingsSection(
              title: l.svSecApp,
              children: [
                SettingsRow(
                  icon: PhosphorIconsRegular.translate,
                  title: l.settingsLanguage,
                  subtitle: languageChoiceLabel(context, s),
                  onTap: () => showLanguageSheet(context, s),
                ),
                SettingsRow(
                  icon: PhosphorIconsRegular.ruler,
                  title: l.setUnits,
                  subtitle: s.imperialUnits
                      ? l.setUnitsImperial
                      : l.setUnitsMetric,
                  trailing: g.GlassSwitch(
                    value: s.imperialUnits,
                    activeColor: settingsRose,
                    semanticLabel: l.setUnits,
                    onChanged: s.setImperialUnits,
                  ),
                ),
              ],
            ),
            SettingsSection(
              title: l.svSecPrivacy,
              children: [
                ListenableBuilder(
                  listenable:
                      BackupController.instance ?? const _NoListenable(),
                  builder: (context, _) {
                    final user = BackupController.instance?.user;
                    return SettingsRow(
                      icon: PhosphorIconsRegular.cloudArrowUp,
                      title: l.accTitle,
                      subtitle: user == null
                          ? l.accRowSignedOut
                          : l.accSignedInAs(user.email ?? ''),
                      onTap: () => _push(
                        context,
                        AccountScreen(controller: BackupController.instance),
                      ),
                    );
                  },
                ),
                if (HealthController.instance?.supported ?? false)
                  ListenableBuilder(
                    listenable: HealthController.instance!,
                    builder: (context, _) => SettingsRow(
                      icon: PhosphorIconsRegular.heartbeat,
                      title: healthName(),
                      subtitle: HealthController.instance!.connected
                          ? l.hlConnected
                          : l.hlRowHint,
                      onTap: () => _push(
                        context,
                        HealthScreen(controller: HealthController.instance!),
                      ),
                    ),
                  ),
                SettingsRow(
                  icon: PhosphorIconsRegular.lockKey,
                  title: l.svPrivacyTitle,
                  subtitle: l.svPrivacyHint,
                  onTap: () => _push(context, PrivacySettingsScreen(state: s)),
                ),
                Builder(
                  builder: (rowContext) => SettingsRow(
                    icon: PhosphorIconsRegular.export,
                    title: l.setExport,
                    subtitle: l.setExportHint,
                    onTap: () => exportMyData(rowContext, s),
                  ),
                ),
              ],
            ),
            SettingsSection(
              title: l.svSecSubscription,
              children: [
                SettingsRow(
                  icon: PhosphorIconsRegular.arrowCounterClockwise,
                  title: l.premRestore,
                  onTap: () async {
                    if (s.billingBusy) return;
                    await s.restorePurchases();
                    if (!context.mounted) return;
                    showLumaToast(
                      context,
                      s.billingIssue != null
                          ? billingIssueText(context.l10n, s.billingIssue!)
                          : s.isPremium
                          ? context.l10n.premRestored
                          : context.l10n.premNoSubscription,
                      kind: s.billingIssue != null
                          ? ToastKind.error
                          : s.isPremium
                          ? ToastKind.success
                          : ToastKind.info,
                    );
                  },
                ),
                SettingsRow(
                  icon: PhosphorIconsRegular.creditCard,
                  title: l.setManageSubscription,
                  onTap: () => openPremiumLink(
                    context,
                    s.billingStatus.managementUrl ??
                        (defaultTargetPlatform == TargetPlatform.android
                            ? 'https://play.google.com/store/account/subscriptions'
                            : 'https://apps.apple.com/account/subscriptions'),
                  ),
                ),
              ],
            ),
            SettingsSection(
              title: l.svSecAbout,
              children: [
                SettingsRow(
                  icon: PhosphorIconsRegular.info,
                  title: l.svAbout,
                  subtitle: l.svAboutHint(appVersion),
                  onTap: () => _push(context, const AboutScreen()),
                ),
              ],
            ),

            // Your data is protected.
            _ProtectedCard(
              onLearnMore: () =>
                  _push(context, PrivacySettingsScreen(state: s)),
            ),
            const SizedBox(height: 18),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _LegalLink(
                  label: l.setPrivacyPolicy,
                  onTap: () => openPremiumLink(context, Env.privacyUrl),
                ),
                Text(
                  '·',
                  style: AppText.caption.copyWith(color: settingsBodyColor),
                ),
                _LegalLink(
                  label: l.setTerms,
                  onTap: () => openPremiumLink(context, Env.termsUrl),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              l.setFooter(appVersion),
              textAlign: TextAlign.center,
              style: AppText.caption.copyWith(color: settingsBodyColor),
            ),
          ],
        );
      },
    );
  }
}

class _PremiumCard extends StatelessWidget {
  const _PremiumCard({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    // The whole card opens Premium (like Flo); the white pill is a cue.
    return LumaPressable(
      pressedScale: 0.98,
      onPressed: () => openPremium(context, state),
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 14, 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: [Color(0xFF6A2045), Color(0xFF9B4370), Color(0xFFE07A98)],
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x337A2E52),
              blurRadius: 22,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        PhosphorIconsFill.sparkle,
                        size: 16,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          l.premTitle,
                          style: AppText.title.copyWith(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    state.isPremium ? l.setPremiumActive : l.svPremiumBody,
                    style: AppText.bodySmall.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: AppRadii.pillBorder,
                    ),
                    child: Text(
                      l.svPremiumCta,
                      style: AppText.label.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Image.asset(
              'assets/illustrations/settings_premium.png',
              width: 64,
              height: 64,
              excludeFromSemantics: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProtectedCard extends StatelessWidget {
  const _ProtectedCard({required this.onLearnMore});

  final VoidCallback onLearnMore;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: lumaFrost(radius: 22),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/illustrations/art_privacy.png',
                width: 52,
                height: 52,
                excludeFromSemantics: true,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.svProtectedTitle,
                      style: AppText.label.copyWith(
                        color: settingsTitleColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l.svProtectedBody,
                      style: AppText.caption.copyWith(color: settingsBodyColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LumaPressable(
            semanticLabel: l.svLearnMore,
            onPressed: onLearnMore,
            child: Container(
              width: double.infinity,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: settingsRoseSoft,
                borderRadius: AppRadii.pillBorder,
              ),
              child: ExcludeSemantics(
                child: Text(
                  l.svLearnMore,
                  style: AppText.label.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LegalLink extends StatelessWidget {
  const _LegalLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return LumaPressable(
      semanticLabel: label,
      onPressed: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: ExcludeSemantics(
          child: Text(
            label,
            style: AppText.caption.copyWith(
              color: settingsRose,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

/// Stands in for the backup controller when there is none (tests, offline).
class _NoListenable implements Listenable {
  const _NoListenable();
  @override
  void addListener(VoidCallback listener) {}
  @override
  void removeListener(VoidCallback listener) {}
}
