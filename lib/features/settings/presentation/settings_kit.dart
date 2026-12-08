// Shared pieces of the Settings pages (DESIGN.md 22): a blush page with a
// glass back disc and a large title, grouped frosted sections with hairline
// dividers, rows with a rose icon disc, and the profile avatar.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/l10n/l10n.dart';

const settingsTitleColor = Color(0xFF5A1F3D);
const settingsBodyColor = Color(0xFF654A5A);
const settingsRose = Color(0xFFE07A98);
const settingsRoseSoft = Color(0xFFF9DCE5);

/// Portraits and botanical illustrations; stored legacy keys remain valid.
const profileAvatars = [
  'avatar_1',
  'avatar_2',
  'avatar_3',
  'avatar_4',
  'avatar_5',
  'avatar_6',
  'blossom',
  'hibiscus',
  'tulip',
  'lotus',
  'rose',
  'seedling',
  'sparkles',
  'heart',
];

/// Illustration for a stored profile choice, including legacy flower keys.
String? profileAvatarAsset(String key) {
  if (key.startsWith('avatar_')) {
    return 'assets/illustrations/avatars/$key.png';
  }
  final art = switch (key) {
    'blossom' => 'settings_blossom',
    'hibiscus' => 'settings_hibiscus',
    'tulip' => 'ref_flower',
    'lotus' => 'settings_energy',
    'rose' => 'settings_rose',
    'seedling' => 'settings_seedling',
    'sparkles' => 'settings_premium',
    'heart' => 'settings_conceive',
    _ => null,
  };
  return art == null ? null : 'assets/illustrations/$art.png';
}

/// Decorative artwork used consistently across Settings and its subpages.
class SettingsIllustration extends StatelessWidget {
  const SettingsIllustration(this.art, {super.key, required this.size});

  final String art;
  final double size;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/illustrations/$art.png',
    width: size,
    height: size,
    fit: BoxFit.contain,
    filterQuality: FilterQuality.high,
    excludeFromSemantics: true,
  );
}

/// A Settings page: blush background, glass back disc, large title, list.
class SettingsPage extends StatelessWidget {
  const SettingsPage({
    super.key,
    required this.title,
    required this.children,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const BlushBackground(),
          SafeArea(
            bottom: false,
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                20,
                8,
                20,
                32 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                Row(
                  children: [
                    // Standard back tooltip: VoiceOver and tester.pageBack().
                    Tooltip(
                      message: MaterialLocalizations.of(
                        context,
                      ).backButtonTooltip,
                      child: LumaIconButton(
                        icon: PhosphorIconsRegular.caretLeft,
                        semanticLabel: context.l10n.commonBack,
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: AppText.headline.copyWith(color: settingsTitleColor),
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: AppText.body.copyWith(color: settingsBodyColor),
                  ),
                ],
                const SizedBox(height: 20),
                ...children,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A titled frosted card of rows with hairline dividers.
class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key, this.title, required this.children});

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 6, bottom: 8),
              child: Text(
                title!.toUpperCase(),
                style: AppText.caption.copyWith(
                  color: settingsBodyColor,
                  letterSpacing: 0.8,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          Container(
            decoration: lumaFrost(radius: 22),
            child: Column(
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  if (i > 0)
                    Container(
                      height: 1,
                      margin: const EdgeInsetsDirectional.only(start: 58),
                      color: const Color(0x12000000),
                    ),
                  children[i],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A row: rose icon disc, title, optional subtitle, then a trailing widget
/// or a chevron when it opens something.
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.destructive = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final tint = destructive ? AppColors.error : AppColors.primary;
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 58),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 12, 10),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: destructive
                    ? AppColors.error.withValues(alpha: 0.1)
                    : settingsRoseSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 16, color: tint),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppText.label.copyWith(
                      color: destructive ? AppColors.error : settingsTitleColor,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: AppText.caption.copyWith(color: settingsBodyColor),
                    ),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 8),
              trailing!,
            ] else if (onTap != null) ...[
              const SizedBox(width: 8),
              // Phosphor mirrors it in RTL by itself.
              const Icon(
                PhosphorIconsRegular.caretRight,
                size: 16,
                color: settingsBodyColor,
              ),
            ],
          ],
        ),
      ),
    );
    if (onTap == null) return MergeSemantics(child: row);
    return Semantics(
      button: true,
      child: LumaPressable(
        pressedScale: 0.98,
        onPressed: () {
          HapticFeedback.selectionClick();
          onTap!();
        },
        child: row,
      ),
    );
  }
}

/// The profile picture: the chosen 3D art on a rose disc, or the initial.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.state,
    this.size = 84,
    this.avatarOverride,
    this.useOverride = false,
  });

  final AppState state;
  final double size;

  /// Shows this choice instead of the saved one (avatar picker previews).
  final String? avatarOverride;
  final bool useOverride;

  @override
  Widget build(BuildContext context) {
    final key = useOverride ? avatarOverride : state.avatar;
    final name = state.displayName.trim();
    final asset = key == null ? null : profileAvatarAsset(key);
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFFFFF), settingsRoseSoft],
          ),
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: const [
            BoxShadow(
              color: Color(0x267A2E52),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: asset != null
            ? Image.asset(
                asset,
                width: key!.startsWith('avatar_') ? size : size * 0.72,
                height: key.startsWith('avatar_') ? size : size * 0.72,
                fit: key.startsWith('avatar_') ? BoxFit.cover : BoxFit.contain,
                filterQuality: FilterQuality.high,
                excludeFromSemantics: true,
              )
            : name.isEmpty
            ? Icon(
                PhosphorIconsRegular.user,
                size: size * 0.4,
                color: AppColors.primary,
              )
            : Text(
                name.characters.first.toUpperCase(),
                style: AppText.display.copyWith(
                  fontSize: size * 0.42,
                  color: AppColors.primary,
                ),
              ),
      ),
    );
  }
}
