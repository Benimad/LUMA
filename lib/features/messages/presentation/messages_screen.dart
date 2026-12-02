import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/messages/presentation/ask_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// Messages tab (DESIGN.md 23): "Ask LUMA" first, then the daily shortcuts.
class MessagesScreen extends StatelessWidget {
  const MessagesScreen({
    super.key,
    required this.state,
    required this.onLog,
    required this.onCalendar,
    required this.onAdvice,
  });
  final AppState state;
  final VoidCallback onLog;
  final VoidCallback onCalendar;
  final VoidCallback onAdvice;

  void _ask(BuildContext context, [String? question]) {
    Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => AskScreen(state: state, initialQuestion: question),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final today = DateTime.now();
    final hasEntry = state.logFor(today) != null;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      children: [
        Semantics(
          header: true,
          child: Text(
            l.shellMessages,
            style: AppText.headline.copyWith(color: settingsTitleColor),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          DateFormat.MMMMEEEEd(locale).format(today),
          style: AppText.caption.copyWith(color: settingsBodyColor),
        ),
        const SizedBox(height: 18),
        _AskCard(
          onOpen: () => _ask(context),
          onSuggestion: (q) => _ask(context, q),
        ),
        const SizedBox(height: 20),
        SettingsSection(
          children: [
            SettingsRow(
              icon: PhosphorIconsRegular.notePencil,
              title: hasEntry ? l.msgReview : l.msgCheckin,
              subtitle: hasEntry ? l.msgReviewSub : l.msgCheckinSub,
              onTap: onLog,
            ),
            SettingsRow(
              icon: PhosphorIconsRegular.calendarBlank,
              title: l.msgCalendar,
              subtitle: l.msgCalendarSub,
              onTap: onCalendar,
            ),
            SettingsRow(
              icon: PhosphorIconsRegular.bookOpenText,
              title: l.msgGuides,
              subtitle: l.msgGuidesSub,
              onTap: onAdvice,
            ),
          ],
        ),
      ],
    );
  }
}

class _AskCard extends StatelessWidget {
  const _AskCard({required this.onOpen, required this.onSuggestion});

  final VoidCallback onOpen;
  final ValueChanged<String> onSuggestion;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFFFFF), settingsRoseSoft],
        ),
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F7A2E52),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            button: true,
            child: LumaPressable(
              pressedScale: 0.98,
              onPressed: onOpen,
              child: Row(
                children: [
                  const LumaEmoji('sparkles', size: 46),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.askTitle,
                          style: AppText.title.copyWith(
                            color: settingsTitleColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l.askIntro,
                          style: AppText.bodySmall.copyWith(
                            color: settingsBodyColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    PhosphorIconsRegular.caretRight,
                    size: 16,
                    color: settingsBodyColor,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          AskSuggestion(
            text: l.askSuggestToday,
            onTap: () => onSuggestion(l.askSuggestToday),
          ),
          const SizedBox(height: 8),
          AskSuggestion(
            text: l.askSuggestTired,
            onTap: () => onSuggestion(l.askSuggestTired),
          ),
          const SizedBox(height: 10),
          Text(
            l.askEducation,
            style: AppText.caption.copyWith(color: settingsBodyColor),
          ),
        ],
      ),
    );
  }
}
