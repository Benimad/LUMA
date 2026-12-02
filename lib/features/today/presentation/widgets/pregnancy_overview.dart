import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/theme/phase_copy.dart' show l10nOf;

class PregnancyOverview extends StatelessWidget {
  const PregnancyOverview({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final l = l10nOf(context);
    final today = dateOnly(DateTime.now());
    final due = state.dueDate;
    final remaining = due == null ? null : diffDays(due, today);
    final title = switch (remaining) {
      null => l.todayPregJournal,
      0 => l.todayPregDueToday,
      < 0 => l.todayPregTimeline,
      _ => l.todayPregDaysLeft(remaining),
    };
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffffe9ef),
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Image.asset('assets/images/onboarding_ready.png', height: 100),
          Text(title, textAlign: TextAlign.center, style: AppText.title),
          if (due != null)
            Text(
              l.todayPregDueDate(DateFormat.yMMMd().format(due)),
              textAlign: TextAlign.center,
            ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              TextButton(
                onPressed: () async {
                  final initial = due != null && !due.isBefore(today)
                      ? due
                      : today;
                  final last = addDays(today, 300);
                  final chosen = await showDatePicker(
                    context: context,
                    firstDate: today,
                    lastDate: last,
                    initialDate: initial.isAfter(last) ? last : initial,
                    helpText: l.todayPregDueHelp,
                  );
                  if (chosen != null) await state.updateDueDate(chosen);
                },
                child: Text(
                  due == null ? l.todayPregAddDue : l.todayPregEditDue,
                ),
              ),
              if (due != null)
                TextButton(
                  onPressed: () => state.updateDueDate(null),
                  child: Text(l.todayPregClear),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
