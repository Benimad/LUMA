// "Trying to conceive" card on Today (DESIGN.md 29): Flo's "Time for a
// pregnancy test in N days" logic. It follows the cycle: window soon →
// window open → wait for a reliable test → test now; a logged positive
// pregnancy test offers to switch to pregnancy mode.

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/services/ttc.dart';
import 'package:cycle_app/features/day_log/presentation/day_sheet.dart';
import 'package:cycle_app/features/pregnancy/presentation/pregnancy_screens.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

class TtcCard extends StatelessWidget {
  const TtcCard({super.key, required this.state, required this.today});

  final AppState state;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = ttcStatus(engine: state.engine, logs: state.logs, today: today);
    if (s.moment == TtcMoment.unknown) return const SizedBox.shrink();
    void logTest() => showDaySheet(context, state, today, testFirst: true);
    final (art, title, body, cta, action) = switch (s.moment) {
      TtcMoment.positive => (
        'baby',
        l.ttcPositiveTitle,
        l.ttcPositiveBody,
        l.ttcSwitch,
        () async {
          await state.changeGoal('Follow my pregnancy');
          if (context.mounted) await showPregnancyWeekPicker(context, state);
        },
      ),
      TtcMoment.fertile => (
        'blossom',
        l.ttcFertileTitle,
        l.ttcFertileBody,
        l.ttcLogOvu,
        logTest,
      ),
      TtcMoment.beforeWindow => (
        'seedling',
        l.ttcSoonTitle(s.days),
        l.ttcSoonBody,
        l.ttcLogOvu,
        logTest,
      ),
      TtcMoment.waitForTest => (
        'hourglass',
        l.ttcTestIn(s.days),
        l.ttcTestInBody,
        l.ttcLogPreg,
        logTest,
      ),
      _ => ('calendar', l.ttcTestNow, l.ttcTestNowBody, l.ttcLogPreg, logTest),
    };
    final showTests =
        s.moment == TtcMoment.fertile || s.moment == TtcMoment.beforeWindow;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white, Color(0xFFF1E6F6)],
        ),
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A7A2E52),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LumaEmoji(art, size: 44, pink: art == 'calendar'),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        title,
                        style: AppText.title.copyWith(
                          color: settingsTitleColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      body,
                      style: AppText.bodySmall.copyWith(
                        color: settingsBodyColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (showTests) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  PhosphorIconsRegular.testTube,
                  size: 16,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    s.lastPositiveLh == null
                        ? l.ttcTests(s.ovulationTests)
                        : l.ttcLhPositive(
                            DateFormat.MMMd().format(s.lastPositiveLh!),
                          ),
                    style: AppText.labelSmall.copyWith(
                      color: settingsTitleColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          LumaButton(label: cta, arrow: false, onPressed: action),
        ],
      ),
    );
  }
}
