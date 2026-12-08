// Notifications centre (DESIGN.md 31): the bell on Today. Everything Petaly
// has to say, newest first: its conversations and today's notices (period
// soon, has it started, fertile window, check-in, pill), then what's coming
// up, then a link to the reminder settings. Items marked new stay marked
// for this visit and are saved as read.

import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/luma_threads.dart';
import 'package:cycle_app/domain/services/notice_feed.dart';
import 'package:cycle_app/features/day_log/presentation/day_sheet.dart';
import 'package:cycle_app/features/messages/presentation/thread_screen.dart';
import 'package:cycle_app/features/settings/presentation/reminders_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// What the bell counts: unread notices and conversations.
int unreadNotifications(AppState s, DateTime now) {
  final notices = noticesFor(
    engine: s.engine,
    logs: s.logs,
    reminders: s.reminders,
    goal: s.goal,
    now: now,
  );
  final threads = lumaThreads(
    engine: s.engine,
    logs: s.logs,
    goal: s.goal,
    energyMode: s.energyMode,
    today: now,
    dueDate: s.dueDate,
  );
  return [
    ...notices.map((n) => n.id),
    ...threads.map((t) => t.id),
  ].where((id) => !s.isThreadRead(id)).length;
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({
    super.key,
    required this.state,
    required this.onOpenCalendar,
  });

  final AppState state;

  /// Closes this page and shows the Calendar tab.
  final VoidCallback onOpenCalendar;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

typedef _Item = ({
  String id,
  String art,
  String title,
  String body,
  DateTime date,
  VoidCallback onTap,
});

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final DateTime _now = DateTime.now();

  /// Unread when the page opened: they stay "new" during this visit.
  late final Set<String> _newOnOpen;
  late final List<Notice> _notices;

  AppState get _s => widget.state;

  @override
  void initState() {
    super.initState();
    _notices = noticesFor(
      engine: _s.engine,
      logs: _s.logs,
      reminders: _s.reminders,
      goal: _s.goal,
      now: _now,
    );
    final threads = _threads();
    _newOnOpen = {
      for (final n in _notices)
        if (!_s.isThreadRead(n.id)) n.id,
      for (final t in threads)
        if (!_s.isThreadRead(t.id)) t.id,
    };
    // Notices are read once seen; conversations when opened.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _s.markAllRead(_notices.map((n) => n.id)),
    );
  }

  List<LumaThread> _threads() => lumaThreads(
    engine: _s.engine,
    logs: _s.logs,
    goal: _s.goal,
    energyMode: _s.energyMode,
    today: _now,
    dueDate: _s.dueDate,
  );

  List<_Item> _items(AppLocalizations l) {
    final today = dateOnly(_now);
    final items = <_Item>[
      for (final t in _threads())
        () {
          final script = scriptFor(l, t);
          return (
            id: t.id,
            art: script.art,
            title: script.title,
            body: script.preview,
            date: t.date,
            onTap: () => Navigator.of(context).push(
              CupertinoPageRoute<void>(
                builder: (_) => ThreadScreen(state: _s, thread: t),
              ),
            ),
          );
        }(),
      for (final n in _notices)
        switch (n.kind) {
          NoticeKind.periodSoon => (
            id: n.id,
            art: 'drop',
            title: l.notifPeriodSoonTitle,
            body: l.notifPeriodSoonBody(n.days),
            date: n.date,
            onTap: widget.onOpenCalendar,
          ),
          NoticeKind.periodStart => (
            id: n.id,
            art: 'calendar',
            title: l.notifPeriodStartTitle,
            body: l.notifPeriodStartBody,
            date: n.date,
            onTap: () => pickPeriodStart(context, _s),
          ),
          NoticeKind.fertile => (
            id: n.id,
            art: 'blossom',
            title: l.notifFertileTitle,
            body: l.notifFertileBody,
            date: n.date,
            onTap: widget.onOpenCalendar,
          ),
          NoticeKind.checkIn => (
            id: n.id,
            art: 'smiling',
            title: l.notifDailyTitle,
            body: l.notifDailyBody,
            date: n.date,
            onTap: () => showDaySheet(context, _s, today, moodFirst: true),
          ),
          NoticeKind.headsUp => (
            id: n.id,
            art: 'sparkles',
            title: l.notifPatternTitle(symptomLabel(l, n.symptom!)),
            body: l.notifPatternBody,
            date: n.date,
            onTap: () => showDaySheet(context, _s, today),
          ),
          NoticeKind.pill => (
            id: n.id,
            art: 'bell',
            title: l.notifPillTitle,
            body: l.notifPillBody,
            date: n.date,
            onTap: () => showDaySheet(context, _s, today),
          ),
        },
    ];
    items.sort((a, b) => b.date.compareTo(a.date));
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ListenableBuilder(
      listenable: _s,
      builder: (context, _) {
        final items = _items(l);
        final fresh = [
          for (final i in items)
            if (_newOnOpen.contains(i.id) || !_s.isThreadRead(i.id)) i,
        ];
        final earlier = [
          for (final i in items)
            if (!fresh.contains(i)) i,
        ];
        final upcoming = upcomingFor(
          engine: _s.engine,
          reminders: _s.reminders,
          goal: _s.goal,
          now: _now,
        );
        final today = dateOnly(_now);
        String when(DateTime d) => switch (diffDays(today, d)) {
          0 => l.msgToday,
          1 => l.msgYesterday,
          _ => DateFormat.MMMd().format(d),
        };
        String time(int minutes) => TimeOfDay(
          hour: minutes ~/ 60,
          minute: minutes % 60,
        ).format(context);
        Widget row(_Item i, {required bool unread}) => _NoticeRow(
          art: i.art,
          title: i.title,
          body: i.body,
          date: when(i.date),
          unread: unread,
          onTap: i.onTap,
        );
        return SettingsPage(
          title: l.ncTitle,
          children: [
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Column(
                  children: [
                    const LumaScene('empty', height: 150, width: 180),
                    const SizedBox(height: 4),
                    Text(
                      l.ncEmpty,
                      textAlign: TextAlign.center,
                      style: AppText.body.copyWith(color: settingsBodyColor),
                    ),
                  ],
                ),
              ),
            if (fresh.isNotEmpty)
              SettingsSection(
                title: l.ncNew,
                children: [for (final i in fresh) row(i, unread: true)],
              ),
            if (earlier.isNotEmpty)
              SettingsSection(
                title: l.ncEarlier,
                children: [for (final i in earlier) row(i, unread: false)],
              ),
            SettingsSection(
              title: l.ncUpcoming,
              children: [
                if (upcoming.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      l.ncNoUpcoming,
                      style: AppText.bodySmall.copyWith(
                        color: settingsBodyColor,
                      ),
                    ),
                  ),
                for (final u in upcoming)
                  SettingsRow(
                    icon: switch (u.kind) {
                      UpcomingKind.period => PhosphorIconsRegular.drop,
                      UpcomingKind.fertile => PhosphorIconsRegular.flowerLotus,
                      UpcomingKind.checkIn => PhosphorIconsRegular.notePencil,
                      UpcomingKind.pill => PhosphorIconsRegular.pill,
                    },
                    title: switch (u.kind) {
                      UpcomingKind.period => l.ncNextPeriod(
                        DateFormat.MMMEd().format(u.date!),
                      ),
                      UpcomingKind.fertile => l.ncNextFertile(
                        DateFormat.MMMEd().format(u.date!),
                      ),
                      UpcomingKind.checkIn => l.ncDailyAt(time(u.minutes!)),
                      UpcomingKind.pill => l.ncPillAt(time(u.minutes!)),
                    },
                  ),
                SettingsRow(
                  icon: PhosphorIconsRegular.bellSimple,
                  title: l.ncReminderSettings,
                  onTap: () => Navigator.of(context).push(
                    CupertinoPageRoute<void>(
                      builder: (_) => RemindersScreen(state: _s),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _NoticeRow extends StatelessWidget {
  const _NoticeRow({
    required this.art,
    required this.title,
    required this.body,
    required this.date,
    required this.unread,
    required this.onTap,
  });

  final String art;
  final String title;
  final String body;
  final String date;
  final bool unread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Semantics(
      button: true,
      label: [title, if (unread) l.msgUnread, date, body].join('. '),
      excludeSemantics: true,
      child: LumaPressable(
        pressedScale: 0.98,
        onPressed: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: settingsRoseSoft,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: LumaEmoji(
                  art,
                  size: 26,
                  pink: art == 'calendar' || art == 'bell',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.label.copyWith(
                              color: settingsTitleColor,
                              fontWeight: unread
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          date,
                          style: AppText.caption.copyWith(
                            color: settingsBodyColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            body,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.bodySmall.copyWith(
                              color: settingsBodyColor,
                            ),
                          ),
                        ),
                        if (unread)
                          Container(
                            margin: const EdgeInsetsDirectional.only(
                              start: 8,
                              top: 6,
                            ),
                            width: 9,
                            height: 9,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: settingsRose,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
