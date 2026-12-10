// Settings sub-pages (DESIGN.md 22), logic from Flo's settings on Mobbin:
// Cycle and ovulation, Privacy & data, About, Profile (with Lifestyle).

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/config/env.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/day_log/presentation/log_widgets.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_kit.dart';
import 'package:cycle_app/features/premium/presentation/premium_screen.dart';
import 'package:cycle_app/features/settings/presentation/data_actions.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

const appVersion = '1.0.0';

// Cycle and ovulation ---------------------------------------------------------

class CycleSettingsScreen extends StatefulWidget {
  const CycleSettingsScreen({super.key, required this.state});

  final AppState state;

  @override
  State<CycleSettingsScreen> createState() => _CycleSettingsScreenState();
}

class _CycleSettingsScreenState extends State<CycleSettingsScreen> {
  late int _cycle = widget.state.cycleLength;
  late int _period = widget.state.periodLength;

  void _save() => widget.state.updateSettings(cycle: _cycle, period: _period);

  Widget _lengthCard(
    String label,
    int value,
    int min,
    int max,
    ValueChanged<int> onChanged,
  ) => Padding(
    // RefStepper is already a card: no second frame around it.
    padding: const EdgeInsets.only(bottom: 18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 6, bottom: 8),
          child: Text(
            label.toUpperCase(),
            style: AppText.caption.copyWith(
              color: settingsBodyColor,
              letterSpacing: 0.8,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        RefStepper(value: value, min: min, max: max, onChanged: onChanged),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = widget.state;
    return SettingsPage(
      title: l.svCycleOvulation,
      children: [
        _lengthCard(l.setDefaultCycle, _cycle, 21, 45, (v) {
          setState(() => _cycle = v);
          _save();
        }),
        _lengthCard(l.setPeriodLength, _period, 2, 10, (v) {
          setState(() => _period = v);
          _save();
        }),
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 0, 6, 18),
          child: Text(
            l.setLengthsHint,
            style: AppText.caption.copyWith(color: settingsBodyColor),
          ),
        ),
        ListenableBuilder(
          listenable: s,
          builder: (context, _) => SettingsSection(
            children: [
              SettingsRow(
                icon: Ix.batteryFull,
                title: l.setEnergyMode,
                subtitle: l.setEnergyModeHint,
                trailing: g.GlassSwitch(
                  value: s.energyMode,
                  activeColor: settingsRose,
                  semanticLabel: l.setEnergyMode,
                  onChanged: (v) => s.updatePlanPreferences(useEnergy: v),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Privacy & data --------------------------------------------------------------

class PrivacySettingsScreen extends StatelessWidget {
  const PrivacySettingsScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget fact(Ix icon, String text) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          LumaIcon(icon, size: 24, color: settingsRose),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: AppText.bodySmall.copyWith(color: settingsTitleColor),
            ),
          ),
        ],
      ),
    );
    return SettingsPage(
      title: l.svPrivacyTitle,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 18),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          decoration: lumaFrost(radius: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const SettingsIllustration('art_privacy', size: 40),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.setDataLocal,
                          style: AppText.title.copyWith(
                            color: settingsTitleColor,
                          ),
                        ),
                        Text(
                          l.setDataLocalHint,
                          style: AppText.caption.copyWith(
                            color: settingsBodyColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              fact(Ix.lock, l.svFactPhone),
              fact(Ix.eye, l.svFactConsent),
              fact(Ix.sparkle, l.svFactNoAds),
              fact(Ix.trash, l.svFactDelete),
            ],
          ),
        ),
        SettingsSection(
          children: [
            Builder(
              builder: (rowContext) => SettingsRow(
                icon: Ix.export,
                title: l.setExport,
                subtitle: l.setExportHint,
                onTap: () => exportMyData(rowContext, state),
              ),
            ),
            ListenableBuilder(
              listenable: state,
              builder: (context, _) => SettingsRow(
                icon: Ix.sparkle,
                title: l.svAiConsent,
                subtitle: state.aiConsent ? l.svAiConsentOn : l.svAiConsentOff,
                trailing: g.GlassSwitch(
                  value: state.aiConsent,
                  activeColor: settingsRose,
                  semanticLabel: l.svAiConsent,
                  onChanged: state.setAiConsent,
                ),
              ),
            ),
            SettingsRow(
              icon: Ix.trash,
              title: l.setDeleteAll,
              destructive: true,
              onTap: () => confirmDeleteAll(context, state),
            ),
          ],
        ),
        SettingsSection(
          title: l.svLegal,
          children: [
            SettingsRow(
              icon: Ix.shieldCheck,
              title: l.setPrivacyPolicy,
              onTap: () => openPremiumLink(context, Env.privacyUrl),
            ),
            SettingsRow(
              icon: Ix.document,
              title: l.setTerms,
              onTap: () => openPremiumLink(context, Env.termsUrl),
            ),
          ],
        ),
      ],
    );
  }
}

// About -----------------------------------------------------------------------

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SettingsPage(
      title: l.svAbout,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 18),
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
          decoration: lumaFrost(radius: 24),
          child: Column(
            children: [
              const RefArt('ref_logo', height: 54, motion: ArtMotion.pulse),
              const SizedBox(height: 6),
              Text(
                l.appName,
                style: AppText.display.copyWith(
                  fontSize: 30,
                  letterSpacing: 3,
                  color: settingsTitleColor,
                ),
              ),
              Text(
                l.svAboutHint(appVersion),
                style: AppText.caption.copyWith(color: settingsBodyColor),
              ),
              const SizedBox(height: 14),
              Text(
                l.svAboutBody,
                textAlign: TextAlign.center,
                style: AppText.bodySmall.copyWith(color: settingsTitleColor),
              ),
            ],
          ),
        ),
        SettingsSection(
          children: [
            SettingsRow(
              icon: Ix.code,
              title: l.svLicenses,
              subtitle: l.svCredits,
              onTap: () => showLicensePage(
                context: context,
                applicationName: l.appName,
                applicationVersion: appVersion,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Profile ---------------------------------------------------------------------

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.state});

  final AppState state;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final _name = TextEditingController(text: widget.state.displayName);
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() {
      if (!_focus.hasFocus) _saveName();
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _saveName() async {
    if (_name.text.trim() == widget.state.displayName) return;
    await widget.state.setDisplayName(_name.text);
    if (!mounted) return;
    showLumaToast(context, context.l10n.svNameSaved);
  }

  String _food(AppLocalizations l, String diet) => switch (diet) {
    'Everything' => l.setFoodEverything,
    'Vegetarian' => l.setFoodVegetarian,
    'Vegan' => l.setFoodVegan,
    _ => diet,
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = widget.state;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) => SettingsPage(
        title: l.svProfileTitle,
        children: [
          Center(child: ProfileAvatar(state: s, size: 104)),
          const SizedBox(height: 16),
          Text(
            l.svChooseAvatar,
            textAlign: TextAlign.center,
            style: AppText.label.copyWith(color: settingsBodyColor),
          ),
          const SizedBox(height: 10),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final key in <String?>[null, ...profileAvatars])
                _AvatarChoice(
                  state: s,
                  avatar: key,
                  label: key == null
                      ? l.svAvatarInitial
                      : key.startsWith('avatar_')
                      ? l.svAvatarPortrait(int.parse(key.substring(7)))
                      : key,
                  selected: s.avatar == key,
                ),
            ],
          ),
          const SizedBox(height: 22),
          SettingsSection(
            title: l.svNameLabel,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 12, 4),
                child: TextField(
                  controller: _name,
                  focusNode: _focus,
                  maxLength: 40,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _saveName(),
                  style: AppText.title.copyWith(color: settingsTitleColor),
                  cursorColor: settingsRose,
                  decoration: InputDecoration(
                    hintText: l.svNameHint,
                    counterText: '',
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
          SettingsSection(
            title: l.svLifestyle,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.setTimeToMove,
                      style: AppText.label.copyWith(color: settingsTitleColor),
                    ),
                    const SizedBox(height: 8),
                    LogChips(
                      children: [
                        for (final minutes in const [10, 20, 30])
                          LogChip(
                            label: l.setMinutes(minutes),
                            icon: Ix.walk,
                            selected: s.moveMinutes == minutes,
                            onTap: () =>
                                s.updatePlanPreferences(minutes: minutes),
                          ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      l.setFoodPreference,
                      style: AppText.label.copyWith(color: settingsTitleColor),
                    ),
                    const SizedBox(height: 8),
                    LogChips(
                      children: [
                        for (final diet in const [
                          'Everything',
                          'Vegetarian',
                          'Vegan',
                        ])
                          LogChip(
                            label: _food(l, diet),
                            icon: Ix.forkKnife,
                            selected: s.foodStyle == diet,
                            onTap: () => s.updatePlanPreferences(diet: diet),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      l.svLifestyleHint,
                      style: AppText.caption.copyWith(color: settingsBodyColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AvatarChoice extends StatelessWidget {
  const _AvatarChoice({
    required this.state,
    required this.avatar,
    required this.label,
    required this.selected,
  });

  final AppState state;
  final String? avatar;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: LumaPressable(
        pressedScale: 0.9,
        onPressed: () {
          HapticFeedback.selectionClick();
          state.setAvatar(avatar);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? settingsRose : const Color(0x00FFFFFF),
              width: 2.5,
            ),
          ),
          child: ProfileAvatar(
            state: state,
            size: 50,
            avatarOverride: avatar,
            useOverride: true,
          ),
        ),
      ),
    );
  }
}
