// The Today entry to "Ask Petaly" (DESIGN.md 24): a speech bubble that
// reacts to the day (a logged symptom, the period day, or the default
// "why do I feel like this today?") and opens the chat with that question.

import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/features/messages/presentation/ask_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// What the bubble says and what it asks, for [today].
({String text, String question}) askPromptFor(
  AppLocalizations l,
  AppState state, {
  required DateTime today,
  required int? periodDay,
}) {
  final symptom = state
      .logFor(today)
      ?.symptoms
      .where((s) => s != noSymptoms)
      .firstOrNull;
  if (symptom != null) {
    final name = symptomLabel(l, symptom);
    return (text: l.tdAskSymptom(name), question: l.tdAskSymptomQ(name));
  }
  if (periodDay != null) {
    return (text: l.tdAskPeriod(periodDay), question: l.tdAskPeriodQ);
  }
  return (text: l.tdAskDefault, question: l.askSuggestToday);
}

void openAsk(BuildContext context, AppState state, [String? question]) {
  Navigator.of(context).push(
    CupertinoPageRoute<void>(
      builder: (_) => AskScreen(state: state, initialQuestion: question),
    ),
  );
}

class TodayAskBubble extends StatelessWidget {
  const TodayAskBubble({
    super.key,
    required this.state,
    required this.today,
    this.periodDay,
  });

  final AppState state;
  final DateTime today;

  /// The day of the period, when she is on it.
  final int? periodDay;

  @override
  Widget build(BuildContext context) {
    final p = askPromptFor(
      context.l10n,
      state,
      today: today,
      periodDay: periodDay,
    );
    return Semantics(
      button: true,
      label: p.text,
      excludeSemantics: true,
      child: LumaPressable(
        pressedScale: 0.97,
        onPressed: () => openAsk(context, state, p.question),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: settingsRoseSoft,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: const LumaEmoji('sparkles', size: 24),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Container(
                padding: const EdgeInsetsDirectional.fromSTEB(14, 11, 10, 11),
                decoration: const ShapeDecoration(
                  color: Color(0xEBFFFFFF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusDirectional.only(
                      topStart: Radius.circular(20),
                      topEnd: Radius.circular(20),
                      bottomEnd: Radius.circular(20),
                      bottomStart: Radius.circular(6),
                    ),
                  ),
                  shadows: [
                    BoxShadow(
                      color: Color(0x1A7A2E52),
                      blurRadius: 16,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        p.text,
                        style: AppText.label.copyWith(
                          color: settingsTitleColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      PhosphorIconsRegular.caretRight,
                      size: 14,
                      color: settingsRose,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
