import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/theme/phase_copy.dart' show l10nOf;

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

  @override
  Widget build(BuildContext context) {
    final l = l10nOf(context);
    final today = DateTime.now();
    final hasEntry = state.logFor(today) != null;
    final entries = [
      (
        PhosphorIconsRegular.notePencil,
        hasEntry ? l.msgReview : l.msgCheckin,
        hasEntry ? l.msgReviewSub : l.msgCheckinSub,
        const Color(0xffffe4ed),
        onLog,
      ),
      (
        PhosphorIconsRegular.calendarBlank,
        l.msgCalendar,
        l.msgCalendarSub,
        const Color(0xffe9edf9),
        onCalendar,
      ),
      (
        PhosphorIconsRegular.bookOpenText,
        l.msgGuides,
        l.msgGuidesSub,
        const Color(0xffffebe0),
        onAdvice,
      ),
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      children: [
        Text(l.shellMessages, style: AppText.headline),
        const SizedBox(height: 16),
        Text(DateFormat.MMMMEEEEd().format(today), style: AppText.caption),
        const SizedBox(height: 8),
        for (final entry in entries)
          ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
            leading: CircleAvatar(
              backgroundColor: entry.$4,
              child: Icon(entry.$1, color: AppColors.plum),
            ),
            title: Text(entry.$2, style: AppText.titleSmall),
            subtitle: Text(entry.$3, style: AppText.bodySmall),
            trailing: const Icon(PhosphorIconsRegular.caretRight),
            onTap: entry.$5,
          ),
      ],
    );
  }
}
