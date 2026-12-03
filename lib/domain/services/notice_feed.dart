import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/entities/reminder_settings.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/heads_up.dart';

/// In-app notices for the notifications centre (the bell on Today): what
/// matters today, in full words (the in-app list is private, unlike the
/// lock screen).
enum NoticeKind { periodSoon, periodStart, fertile, checkIn, pill, headsUp }

class Notice {
  const Notice({
    required this.id,
    required this.kind,
    required this.date,
    this.days = 0,
    this.symptom,
  });

  /// Stable id: the read state is saved per id.
  final String id;
  final NoticeKind kind;
  final DateTime date;

  /// Days until the period (periodSoon).
  final int days;

  /// The symptom that may come back (headsUp), stored English name.
  final String? symptom;
}

/// "Coming up" lines: what and when.
enum UpcomingKind { period, fertile, checkIn, pill }

typedef Upcoming = ({UpcomingKind kind, DateTime? date, int? minutes});

List<Notice> noticesFor({
  required CycleEngine engine,
  required Map<String, DayLog> logs,
  required ReminderSettings reminders,
  required String goal,
  required DateTime now,
}) {
  final today = dateOnly(now);
  final minutes = now.hour * 60 + now.minute;
  final out = <Notice>[];
  final todayLog = logs[dateKey(today)];

  if (goal != 'Follow my pregnancy') {
    final window = engine.nextWindow;
    if (window != null) {
      final until = diffDays(window.likely, today);
      final key = dateKey(window.likely);
      if (until >= 1 && until <= 3) {
        out.add(
          Notice(
            id: 'n-soon-$key',
            kind: NoticeKind.periodSoon,
            date: today,
            days: until,
          ),
        );
      } else if (until <= 0 && engine.typeOf(today) != DayType.period) {
        out.add(
          Notice(id: 'n-start-$key', kind: NoticeKind.periodStart, date: today),
        );
      }
      for (final h in headsUps(engine: engine, logs: logs, today: today)) {
        if (diffDays(h.date, today) != 0) break;
        out.add(
          Notice(
            id: 'n-heads-${h.symptom}-${dateKey(today)}',
            kind: NoticeKind.headsUp,
            date: today,
            symptom: h.symptom,
          ),
        );
      }
      final ovulation = engine.nextOvulation;
      if (ovulation != null && diffDays(addDays(ovulation, -5), today) == 0) {
        out.add(
          Notice(
            id: 'n-fertile-${dateKey(ovulation)}',
            kind: NoticeKind.fertile,
            date: today,
          ),
        );
      }
    }
  }
  if (reminders.dailyLog &&
      minutes >= reminders.dailyLogMinutes &&
      todayLog == null) {
    out.add(
      Notice(
        id: 'n-check-${dateKey(today)}',
        kind: NoticeKind.checkIn,
        date: today,
      ),
    );
  }
  if (reminders.pill &&
      minutes >= reminders.pillMinutes &&
      todayLog?.pill == null) {
    out.add(
      Notice(
        id: 'n-pill-${dateKey(today)}',
        kind: NoticeKind.pill,
        date: today,
      ),
    );
  }
  return out;
}

List<Upcoming> upcomingFor({
  required CycleEngine engine,
  required ReminderSettings reminders,
  required String goal,
  required DateTime now,
}) {
  final today = dateOnly(now);
  final out = <Upcoming>[];
  if (goal != 'Follow my pregnancy') {
    final window = engine.nextWindow;
    if (window != null && window.likely.isAfter(today)) {
      out.add((kind: UpcomingKind.period, date: window.likely, minutes: null));
    }
    final ovulation = engine.nextOvulation;
    if (ovulation != null) {
      final start = addDays(ovulation, -5);
      if (start.isAfter(today)) {
        out.add((kind: UpcomingKind.fertile, date: start, minutes: null));
      }
    }
  }
  if (reminders.dailyLog) {
    out.add((
      kind: UpcomingKind.checkIn,
      date: null,
      minutes: reminders.dailyLogMinutes,
    ));
  }
  if (reminders.pill) {
    out.add((
      kind: UpcomingKind.pill,
      date: null,
      minutes: reminders.pillMinutes,
    ));
  }
  return out;
}
