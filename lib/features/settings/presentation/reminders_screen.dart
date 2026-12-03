import 'package:flutter/cupertino.dart'
    show CupertinoDatePicker, CupertinoDatePickerMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/reminder_sync.dart' show reminderTextsOf;
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/notifications/reminder_scheduler.dart';
import 'package:cycle_app/domain/entities/reminder_settings.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/reminder_planner.dart';
import 'package:cycle_app/l10n/l10n.dart';

const _title = Color(0xFF5A1F3D);
const _body = Color(0xFF654A5A);
const _rose = Color(0xFFE07A98);
const _roseSoft = Color(0xFFF9DCE5);

/// Settings → Reminders (DESIGN.md 20). Everything off until turned on; the
/// phone is asked for permission only when the user turns one on.
class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key, required this.state});

  final AppState state;

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  bool _blocked = false;

  AppState get _s => widget.state;
  ReminderSettings get _r => _s.reminders;
  bool get _pregnant => _s.goal == 'Follow my pregnancy';

  Future<void> _set(ReminderSettings next) async {
    final turningOn = next.anyOn && next != _r && _countOn(next) > _countOn(_r);
    if (turningOn) {
      final ok = await ReminderScheduler.instance.requestPermission();
      if (!ok) {
        HapticFeedback.heavyImpact();
        setState(() => _blocked = true);
        return;
      }
    }
    HapticFeedback.selectionClick();
    await _s.setReminders(next);
    if (mounted) setState(() => _blocked = false);
  }

  int _countOn(ReminderSettings r) => [
    r.periodSoon,
    r.periodStart,
    r.fertile,
    r.dailyLog,
    r.pill,
    r.patterns,
  ].where((v) => v).length;

  String _time(int minutes) =>
      DateFormat.jm().format(DateTime(2000, 1, 1, minutes ~/ 60, minutes % 60));

  Future<void> _pickTime(int current, ValueChanged<int> onPicked) async {
    var picked = current;
    final ok = await g.showGlassSheet<bool>(
      context: context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.remPickTitle,
                textAlign: TextAlign.center,
                style: AppText.hero.copyWith(fontSize: 22),
              ),
              SizedBox(
                height: 190,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.time,
                  minuteInterval: 5,
                  initialDateTime: DateTime(
                    2000,
                    1,
                    1,
                    current ~/ 60,
                    (current % 60) ~/ 5 * 5,
                  ),
                  onDateTimeChanged: (d) {
                    HapticFeedback.selectionClick();
                    picked = d.hour * 60 + d.minute;
                  },
                ),
              ),
              const SizedBox(height: 8),
              LumaButton(
                label: context.l10n.commonDone,
                arrow: false,
                onPressed: () => Navigator.of(context).pop(true),
              ),
            ],
          ),
        ),
      ),
    );
    if (ok == true) onPicked(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final r = _r;
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const BlushBackground(),
          SafeArea(
            bottom: false,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
              children: [
                Row(
                  children: [
                    LumaIconButton(
                      icon: PhosphorIconsRegular.caretLeft,
                      semanticLabel: l.commonBack,
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Semantics(
                  header: true,
                  child: Text(
                    l.remTitle,
                    style: AppText.headline.copyWith(color: _title),
                  ),
                ),
                const SizedBox(height: 4),
                Text(l.remIntro, style: AppText.body.copyWith(color: _body)),
                if (_blocked) ...[
                  const SizedBox(height: 14),
                  _Notice(
                    icon: PhosphorIconsRegular.bellSlash,
                    text: l.remBlocked,
                  ),
                ],
                const SizedBox(height: 20),
                _Section(
                  title: l.remSectionCycle,
                  children: _pregnant
                      ? [
                          _Notice(
                            icon: PhosphorIconsRegular.baby,
                            text: l.remPregnancyPaused,
                          ),
                        ]
                      : [
                          _ToggleRow(
                            icon: PhosphorIconsFill.drop,
                            title: l.remPeriodSoon,
                            subtitle: l.remPeriodSoonHint(r.periodSoonDays),
                            value: r.periodSoon,
                            onChanged: (v) => _set(r.copyWith(periodSoon: v)),
                            extra: r.periodSoon
                                ? _DaysStepper(
                                    value: r.periodSoonDays,
                                    onChanged: (v) =>
                                        _set(r.copyWith(periodSoonDays: v)),
                                  )
                                : null,
                          ),
                          _ToggleRow(
                            icon: PhosphorIconsRegular.calendarCheck,
                            title: l.remPeriodStart,
                            subtitle: l.remPeriodStartHint,
                            value: r.periodStart,
                            onChanged: (v) => _set(r.copyWith(periodStart: v)),
                          ),
                          _ToggleRow(
                            icon: PhosphorIconsRegular.flowerLotus,
                            title: l.remFertile,
                            subtitle: _s.energyMode
                                ? l.remFertileOff
                                : l.remFertileHint,
                            value: r.fertile,
                            onChanged: _s.energyMode
                                ? null
                                : (v) => _set(r.copyWith(fertile: v)),
                          ),
                          _ToggleRow(
                            icon: PhosphorIconsRegular.sparkle,
                            title: l.remPatterns,
                            subtitle: l.remPatternsHint,
                            value: r.patterns,
                            onChanged: (v) => _set(r.copyWith(patterns: v)),
                          ),
                          _TimeRow(
                            label: l.remCycleAt,
                            time: _time(r.cycleMinutes),
                            onTap: () => _pickTime(
                              r.cycleMinutes,
                              (m) => _set(r.copyWith(cycleMinutes: m)),
                            ),
                          ),
                        ],
                ),
                const SizedBox(height: 16),
                _Section(
                  title: l.remSectionDaily,
                  children: [
                    _ToggleRow(
                      icon: PhosphorIconsRegular.notePencil,
                      title: l.remDaily,
                      subtitle: l.remAt(_time(r.dailyLogMinutes)),
                      value: r.dailyLog,
                      onChanged: (v) => _set(r.copyWith(dailyLog: v)),
                      extra: r.dailyLog
                          ? _TimeRow(
                              label: l.remTime,
                              time: _time(r.dailyLogMinutes),
                              onTap: () => _pickTime(
                                r.dailyLogMinutes,
                                (m) => _set(r.copyWith(dailyLogMinutes: m)),
                              ),
                            )
                          : null,
                    ),
                    _ToggleRow(
                      icon: PhosphorIconsRegular.pill,
                      title: l.remPill,
                      subtitle: l.remAt(_time(r.pillMinutes)),
                      value: r.pill,
                      onChanged: (v) => _set(r.copyWith(pill: v)),
                      extra: r.pill
                          ? _TimeRow(
                              label: l.remTime,
                              time: _time(r.pillMinutes),
                              onTap: () => _pickTime(
                                r.pillMinutes,
                                (m) => _set(r.copyWith(pillMinutes: m)),
                              ),
                            )
                          : null,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _Section(
                  title: l.remSectionPrivacy,
                  children: [
                    _ToggleRow(
                      icon: PhosphorIconsRegular.eyeSlash,
                      title: l.remDiscreet,
                      subtitle: l.remDiscreetHint,
                      value: r.discreet,
                      onChanged: (v) => _set(r.copyWith(discreet: v)),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
                      child: _BannerPreview(discreet: r.discreet),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  l.remFooter,
                  textAlign: TextAlign.center,
                  style: AppText.caption.copyWith(color: _body),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 6, bottom: 8),
          child: Text(
            title.toUpperCase(),
            style: AppText.caption.copyWith(
              color: _body,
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
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.extra,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final enabled = onChanged != null;
    return AnimatedSize(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: Opacity(
        opacity: enabled ? 1 : 0.5,
        child: Column(
          children: [
            MergeSemantics(
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 12, 12),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: _roseSoft,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 16, color: AppColors.primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: AppText.label.copyWith(color: _title),
                          ),
                          Text(
                            subtitle,
                            style: AppText.caption.copyWith(color: _body),
                          ),
                        ],
                      ),
                    ),
                    g.GlassSwitch(
                      value: value,
                      activeColor: _rose,
                      semanticLabel: title,
                      onChanged: onChanged,
                    ),
                  ],
                ),
              ),
            ),
            if (extra != null)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(58, 0, 14, 12),
                child: extra,
              ),
          ],
        ),
      ),
    );
  }
}

class _TimeRow extends StatelessWidget {
  const _TimeRow({
    required this.label,
    required this.time,
    required this.onTap,
  });

  final String label;
  final String time;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: AppText.label.copyWith(color: _title)),
          ),
          LumaPressable(
            semanticLabel: context.l10n.remChangeTime(label, time),
            onPressed: onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: _roseSoft,
                borderRadius: AppRadii.pillBorder,
              ),
              child: Text(
                time,
                style: AppText.label.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DaysStepper extends StatelessWidget {
  const _DaysStepper({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget round(IconData icon, String label, VoidCallback? onTap) =>
        LumaPressable(
          semanticLabel: label,
          onPressed: onTap,
          pressedScale: 0.88,
          child: Opacity(
            opacity: onTap == null ? 0.4 : 1,
            child: Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: _roseSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 15, color: _title),
            ),
          ),
        );
    return Row(
      children: [
        Expanded(
          child: Text(
            l.remDaysBefore,
            style: AppText.label.copyWith(color: _title),
          ),
        ),
        round(
          PhosphorIconsBold.minus,
          l.remOneLess,
          value > 1 ? () => onChanged(value - 1) : null,
        ),
        SizedBox(
          width: 34,
          child: Text(
            '$value',
            textAlign: TextAlign.center,
            style: AppText.title.copyWith(color: _title),
          ),
        ),
        round(
          PhosphorIconsBold.plus,
          l.remOneMore,
          value < 5 ? () => onChanged(value + 1) : null,
        ),
      ],
    );
  }
}

/// What the lock screen will show, so "discreet" is easy to understand.
class _BannerPreview extends StatelessWidget {
  const _BannerPreview({required this.discreet});

  final bool discreet;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final sample = planReminders(
      settings: ReminderSettings(periodSoon: true, discreet: discreet),
      engine: _sampleEngine,
      goal: 'Track my cycle',
      energyMode: false,
      now: DateTime(2000, 1, 1),
      texts: reminderTextsOf(l),
    ).first;
    return Semantics(
      label: l.remPreviewLabel(sample.title, sample.body),
      excludeSemantics: true,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        child: Container(
          key: ValueKey(discreet),
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
          decoration: BoxDecoration(
            color: const Color(0xE6FFFFFF),
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 18,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.asset(
                  'assets/illustrations/ref_logo.png',
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                  errorBuilder: (_, _, _) =>
                      Container(width: 30, height: 30, color: _roseSoft),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            sample.title,
                            style: AppText.label.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          l.remNow,
                          style: AppText.caption.copyWith(
                            color: const Color(0xFF8A8A8E),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      sample.body,
                      style: AppText.bodySmall.copyWith(color: Colors.black87),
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

/// A steady sample cycle for the preview (only the wording matters).
final _sampleEngine = CycleEngine(
  starts: [DateTime(2000, 1, 1), DateTime(2000, 1, 29)],
  cycleLength: 28,
  periodLength: 5,
);

class _Notice extends StatelessWidget {
  const _Notice({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _roseSoft.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: AppText.bodySmall.copyWith(color: _title)),
          ),
        ],
      ),
    );
  }
}
