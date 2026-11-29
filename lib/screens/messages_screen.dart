import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../app_state.dart';
import '../theme/app_theme.dart';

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
    final today = DateTime.now();
    final hasEntry = state.logFor(today) != null;
    final entries = [
      (
        Icons.edit_note_rounded,
        hasEntry ? 'Review your entry' : 'Your daily check-in',
        hasEntry
            ? 'Open the mood and symptoms you recorded today.'
            : 'Record how you feel today.',
        const Color(0xffffe4ed),
        onLog,
      ),
      (
        Icons.calendar_month_outlined,
        'Your cycle calendar',
        'Browse previous days and edit an entry.',
        const Color(0xffe9edf9),
        onCalendar,
      ),
      (
        Icons.auto_stories_outlined,
        'Guides for your day',
        'Read about your calendar, movement and meals.',
        const Color(0xffffebe0),
        onAdvice,
      ),
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      children: [
        Text('Messages', style: AppText.headline),
        const SizedBox(height: 16),
        Text(DateFormat('EEEE, MMMM d').format(today), style: AppText.caption),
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
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: entry.$5,
          ),
      ],
    );
  }
}
