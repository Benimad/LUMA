// Weekly AI report (DESIGN.md 37), a Premium feature. Free users see what
// it is and "See Premium". Premium users write this week's report once
// (AI consent first), see it until the next week, and can update it.

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:cycle_app/data/ai/ask_service.dart';
import 'package:cycle_app/domain/services/ask_context.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/week_summary.dart';
import 'package:cycle_app/features/messages/presentation/ask_screen.dart';
import 'package:cycle_app/features/premium/presentation/premium_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

const _storeKey = 'weeklyReport';

class WeeklyReportCard extends StatefulWidget {
  const WeeklyReportCard({
    super.key,
    required this.state,
    this.service,
    this.premium,
  });

  final AppState state;

  /// Defaults to [AskService.instance] (tests pass a fake).
  final AskService? service;

  /// Defaults to the subscription status (tests set it).
  final bool? premium;

  @override
  State<WeeklyReportCard> createState() => _WeeklyReportCardState();
}

class _WeeklyReportCardState extends State<WeeklyReportCard> {
  String? _text;
  DateTime? _week;
  bool _busy = false;
  AskError? _error;

  AppState get _s => widget.state;
  DateTime get _today => dateOnly(DateTime.now());

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_storeKey);
    if (raw == null || !mounted) return;
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      final week = DateTime.parse(j['week'] as String);
      if (week == weekStart(_today)) {
        setState(() {
          _week = week;
          _text = j['text'] as String;
        });
      }
    } catch (_) {
      // An old or broken report: write a new one.
    }
  }

  int get _loggedThisWeek =>
      buildWeekSummary(_s.logs, _today)['loggedDays'] as int;

  Future<void> _write() async {
    if (_busy) return;
    if (!_s.aiConsent) {
      final ok = await showAskConsent(context);
      if (ok != true || !mounted) return;
      await _s.setAiConsent(true);
      if (!mounted) return;
    }
    final language = Localizations.localeOf(context).languageCode;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final text = await (widget.service ?? AskService.instance).weeklyReport(
        language: language,
        context: {
          ...buildAskContext(
            engine: _s.engine,
            logs: _s.logs,
            goal: _s.goal,
            energyMode: _s.energyMode,
            today: _today,
            dueDate: _s.dueDate,
          ),
          'week': buildWeekSummary(_s.logs, _today),
        },
      );
      final week = weekStart(_today);
      final p = await SharedPreferences.getInstance();
      await p.setString(
        _storeKey,
        jsonEncode({'week': dateKey(week), 'text': text}),
      );
      if (mounted) {
        setState(() {
          _text = text;
          _week = week;
        });
      }
    } on AskException catch (e) {
      if (mounted) setState(() => _error = e.error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final premium = widget.premium ?? _s.isPremium;
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const LumaEmoji('sparkles', size: 30),
              const SizedBox(width: 10),
              Expanded(child: Text(l.wrTitle, style: AppText.titleSmall)),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, settingsRose],
                  ),
                  borderRadius: AppRadii.pillBorder,
                ),
                child: Text(
                  'Premium',
                  style: AppText.labelSmall.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (!premium) ...[
            Text(l.wrLockedBody, style: AppText.body),
            const SizedBox(height: 12),
            LumaButton(
              label: l.svPremiumCta,
              arrow: false,
              icon: PhosphorIconsRegular.lockSimpleOpen,
              onPressed: () => openPremium(context, _s),
            ),
          ] else if (_text != null) ...[
            Text(
              l.wrWeekOf(DateFormat.MMMd().format(_week!)),
              style: AppText.caption.copyWith(color: settingsBodyColor),
            ),
            const SizedBox(height: 6),
            SelectableText(_text!, style: AppText.body.copyWith(height: 1.5)),
            const SizedBox(height: 8),
            Text(l.wrNote, style: AppText.caption),
            if (!_busy)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: LumaButton.text(label: l.wrUpdate, onPressed: _write),
              ),
          ] else if (_loggedThisWeek < 2)
            Text(
              l.wrNotEnough,
              style: AppText.body.copyWith(color: settingsBodyColor),
            )
          else ...[
            Text(l.wrLockedBody, style: AppText.bodySmall),
            const SizedBox(height: 12),
            LumaButton(
              label: _busy ? l.wrWriting : l.wrCreate,
              arrow: false,
              loading: _busy,
              onPressed: _busy ? null : _write,
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 8),
            Semantics(
              liveRegion: true,
              child: Text(
                askErrorText(l, _error!),
                style: AppText.caption.copyWith(color: AppColors.error),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
