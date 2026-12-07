// Apple Health / Health Connect (DESIGN.md 38): read only. Settings page to
// connect, and a small Today card with last night's sleep and today's steps.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/health_controller.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// "Apple Health" on iPhone, "Health Connect" on Android (brand names).
String healthName() => defaultTargetPlatform == TargetPlatform.android
    ? 'Health Connect'
    : 'Apple Health';

class HealthScreen extends StatelessWidget {
  const HealthScreen({super.key, required this.controller});

  final HealthController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final l = context.l10n;
        final c = controller;
        return SettingsPage(
          title: healthName(),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.only(bottom: 18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.white, settingsRoseSoft],
                ),
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Column(
                children: [
                  const SettingsIllustration('settings_conceive', size: 60),
                  const SizedBox(height: 10),
                  Text(
                    l.hlIntro,
                    textAlign: TextAlign.center,
                    style: AppText.body.copyWith(color: settingsBodyColor),
                  ),
                ],
              ),
            ),
            if (c.connected) ...[
              SettingsSection(
                children: [
                  SettingsRow(
                    icon: PhosphorIconsRegular.checkCircle,
                    title: l.hlConnected,
                  ),
                  if (c.today != null) ...[
                    SettingsRow(
                      icon: PhosphorIconsRegular.moonStars,
                      title: _sleep(l, c.today!.sleepMinutes) ?? '—',
                    ),
                    SettingsRow(
                      icon: PhosphorIconsRegular.footprints,
                      title: _steps(context, c.today!.steps) ?? '—',
                    ),
                  ],
                  SettingsRow(
                    icon: PhosphorIconsRegular.linkBreak,
                    title: l.hlDisconnect,
                    destructive: true,
                    onTap: c.disconnect,
                  ),
                ],
              ),
              Text(
                l.hlRevokeNote,
                textAlign: TextAlign.center,
                style: AppText.caption.copyWith(color: settingsBodyColor),
              ),
            ] else
              LumaButton(
                label: l.hlConnect,
                arrow: false,
                loading: c.busy,
                onPressed: c.busy
                    ? null
                    : () async {
                        final toaster = LumaToaster.of(context);
                        final added = await c.connect();
                        if (added > 0) toaster.show(l.hlWeightsAdded(added));
                      },
              ),
            if (c.issue != null) ...[
              const SizedBox(height: 12),
              Semantics(
                liveRegion: true,
                child: Text(
                  c.issue == HealthIssue.unavailable
                      ? l.hlUnavailable
                      : l.hlDenied,
                  textAlign: TextAlign.center,
                  style: AppText.body.copyWith(color: AppColors.error),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

String? _sleep(AppLocalizations l, int? minutes) =>
    minutes == null || minutes == 0
    ? null
    : l.hlSleep(minutes ~/ 60, minutes % 60);

String? _steps(BuildContext context, int? steps) => steps == null || steps == 0
    ? null
    : context.l10n
          .hlSteps(steps)
          .replaceFirst(
            '$steps',
            NumberFormat.decimalPattern(
              Localizations.localeOf(context).toLanguageTag(),
            ).format(steps),
          );

/// Today: last night's sleep and today's steps (when connected).
class HealthTodayCard extends StatelessWidget {
  const HealthTodayCard({super.key, required this.controller});

  final HealthController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final l = context.l10n;
        final t = controller.today;
        if (!controller.connected || t == null) return const SizedBox.shrink();
        final sleep = _sleep(l, t.sleepMinutes);
        final steps = _steps(context, t.steps);
        return Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: lumaFrost(radius: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.hlCardTitle,
                style: AppText.caption.copyWith(
                  color: settingsBodyColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              if (sleep == null && steps == null)
                Text(l.hlNoData, style: AppText.bodySmall)
              else
                Wrap(
                  spacing: 16,
                  runSpacing: 6,
                  children: [
                    if (sleep != null)
                      _Metric(icon: PhosphorIconsFill.moonStars, text: sleep),
                    if (steps != null)
                      _Metric(icon: PhosphorIconsFill.footprints, text: steps),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 18, color: AppColors.primary),
      const SizedBox(width: 6),
      Text(text, style: AppText.label.copyWith(color: settingsTitleColor)),
    ],
  );
}
