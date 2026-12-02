import 'package:phosphor_icons/phosphor_icons.dart';

import 'dart:convert';

import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:share_plus/share_plus.dart';

import 'package:cycle_app/data/export/data_export.dart';
import 'package:cycle_app/features/settings/presentation/language_sheet.dart';
import 'package:cycle_app/features/settings/presentation/reminders_screen.dart';
import 'package:cycle_app/l10n/l10n.dart';
import 'package:cycle_app/features/premium/presentation/premium_screen.dart';
import 'package:cycle_app/core/config/env.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';

/// Pushed from the Today header. Grouped flat cards: design/DESIGN.md 8.7a.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, required this.state});

  final AppState state;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late double _cycle = widget.state.cycleLength.toDouble();
  late double _period = widget.state.periodLength.toDouble();

  Future<void> _reset() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(c.l10n.setDeleteTitle),
        content: Text(c.l10n.setDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(c.l10n.commonCancel),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            onPressed: () => Navigator.pop(c, true),
            child: Text(c.l10n.setDeleteConfirm),
          ),
        ],
      ),
    );
    if (ok == true) {
      await widget.state.resetAll();
      if (mounted) Navigator.of(context).popUntil((r) => r.isFirst);
    }
  }

  void _saveCycleSettings() => widget.state.updateSettings(
    cycle: _cycle.round(),
    period: _period.round(),
  );

  Future<void> _export(BuildContext rowContext) async {
    final box = rowContext.findRenderObject() as RenderBox?;
    final messenger = ScaffoldMessenger.of(context);
    final l = context.l10n;
    final s = widget.state;
    if (s.logs.isEmpty && s.periodStarts.isEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(l.setExportEmpty)));
      return;
    }
    try {
      await SharePlus.instance.share(
        ShareParams(
          subject: l.setExportSubject,
          files: [
            XFile.fromData(utf8.encode(buildLogsCsv(s)), mimeType: 'text/csv'),
            XFile.fromData(
              utf8.encode(buildFullJson(s)),
              mimeType: 'application/json',
            ),
          ],
          fileNameOverrides: const ['luma-logs.csv', 'luma-backup.json'],
          // iPad needs an anchor for the share popover.
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l.setExportFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.setTitle)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screen,
          AppSpacing.sm,
          AppSpacing.screen,
          AppSpacing.xl + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          ListenableBuilder(
            listenable: widget.state,
            builder: (context, _) => _RowCard(
              children: [
                _SettingsRow(
                  icon: PhosphorIconsRegular.sparkle,
                  title: l.premTitle,
                  subtitle: widget.state.isPremium
                      ? l.setPremiumActive
                      : l.setPremiumSoon,
                  onTap: () => openPremium(context, widget.state),
                ),
                _SettingsRow(
                  icon: PhosphorIconsRegular.arrowCounterClockwise,
                  title: l.premRestore,
                  onTap: () async {
                    if (widget.state.billingBusy) return;
                    await widget.state.restorePurchases();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          widget.state.billingIssue != null
                              ? billingIssueText(
                                  context.l10n,
                                  widget.state.billingIssue!,
                                )
                              : widget.state.isPremium
                              ? context.l10n.premRestored
                              : context.l10n.premNoSubscription,
                        ),
                      ),
                    );
                  },
                ),
                _SettingsRow(
                  icon: PhosphorIconsRegular.creditCard,
                  title: l.setManageSubscription,
                  onTap: () => openPremiumLink(
                    context,
                    widget.state.billingStatus.managementUrl ??
                        (defaultTargetPlatform == TargetPlatform.android
                            ? 'https://play.google.com/store/account/subscriptions'
                            : 'https://apps.apple.com/account/subscriptions'),
                  ),
                ),
                _SettingsRow(
                  icon: PhosphorIconsRegular.shieldCheck,
                  title: l.setPrivacyPolicy,
                  onTap: () => openPremiumLink(context, Env.privacyUrl),
                ),
                _SettingsRow(
                  icon: PhosphorIconsRegular.fileText,
                  title: l.setTerms,
                  onTap: () => openPremiumLink(context, Env.termsUrl),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          LumaCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _ValueRow(label: l.setDefaultCycle, value: _cycle.round()),
                Slider(
                  value: _cycle,
                  min: 21,
                  max: 45,
                  divisions: 24,
                  label: '${_cycle.round()}',
                  semanticFormatterCallback: (v) => l.coreDaysCount(v.round()),
                  onChanged: (v) => setState(() => _cycle = v),
                  onChangeEnd: (_) => _saveCycleSettings(),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  child: Divider(),
                ),
                _ValueRow(label: l.setPeriodLength, value: _period.round()),
                Slider(
                  value: _period,
                  min: 2,
                  max: 10,
                  divisions: 8,
                  label: '${_period.round()}',
                  semanticFormatterCallback: (v) => l.coreDaysCount(v.round()),
                  onChanged: (v) => setState(() => _period = v),
                  onChangeEnd: (_) => _saveCycleSettings(),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(l.setLengthsHint, style: AppText.caption),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          ListenableBuilder(
            listenable: widget.state,
            builder: (context, _) => LumaCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.setDailyPlan, style: AppText.title),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String>(
                    initialValue: widget.state.goal.isEmpty
                        ? null
                        : widget.state.goal,
                    decoration: InputDecoration(labelText: l.setTrackingGoal),
                    isExpanded: true,
                    items: [
                      for (final goal in [
                        'Track my cycle',
                        'Understand my energy',
                        'Build a daily routine',
                        'Trying to conceive',
                        'Follow my pregnancy',
                      ])
                        DropdownMenuItem(
                          value: goal,
                          child: Text(_goalText(l, goal)),
                        ),
                    ],
                    onChanged: (goal) {
                      if (goal != null) widget.state.changeGoal(goal);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(l.setTimeToMove),
                  Wrap(
                    spacing: 6,
                    children: [
                      for (final minutes in [10, 20, 30])
                        ChoiceChip(
                          label: Text(l.setMinutes(minutes)),
                          selected: widget.state.moveMinutes == minutes,
                          onSelected: (selected) {
                            if (selected) {
                              widget.state.updatePlanPreferences(
                                minutes: minutes,
                              );
                            }
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(l.setFoodPreference),
                  Wrap(
                    spacing: 6,
                    children: [
                      for (final diet in ['Everything', 'Vegetarian', 'Vegan'])
                        ChoiceChip(
                          label: Text(_foodText(l, diet)),
                          selected: widget.state.foodStyle == diet,
                          onSelected: (selected) {
                            if (selected) {
                              widget.state.updatePlanPreferences(diet: diet);
                            }
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l.setEnergyMode),
                    subtitle: Text(l.setEnergyModeHint),
                    value: widget.state.energyMode,
                    onChanged: (value) =>
                        widget.state.updatePlanPreferences(useEnergy: value),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _RowCard(
            children: [
              Builder(
                builder: (context) {
                  final on = [
                    widget.state.reminders.periodSoon,
                    widget.state.reminders.periodStart,
                    widget.state.reminders.fertile,
                    widget.state.reminders.dailyLog,
                    widget.state.reminders.pill,
                  ].where((v) => v).length;
                  return _SettingsRow(
                    icon: PhosphorIconsRegular.bell,
                    title: l.remTitle,
                    subtitle: on == 0
                        ? l.setRemindersAllOff
                        : l.setRemindersOn(on),
                    onTap: () async {
                      await Navigator.of(context).push(
                        CupertinoPageRoute<void>(
                          builder: (_) => RemindersScreen(state: widget.state),
                        ),
                      );
                      if (mounted) setState(() {});
                    },
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          _RowCard(
            children: [
              Builder(
                builder: (context) => _SettingsRow(
                  icon: PhosphorIconsRegular.translate,
                  title: context.l10n.settingsLanguage,
                  subtitle: languageChoiceLabel(context, widget.state),
                  onTap: () async {
                    await showLanguageSheet(context, widget.state);
                    if (mounted) setState(() {});
                  },
                ),
              ),
              _SettingsRow(
                icon: PhosphorIconsRegular.ruler,
                title: l.setUnits,
                subtitle: widget.state.imperialUnits
                    ? l.setUnitsImperial
                    : l.setUnitsMetric,
                trailing: Switch(
                  value: widget.state.imperialUnits,
                  onChanged: (v) async {
                    await widget.state.setImperialUnits(v);
                    if (mounted) setState(() {});
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          _RowCard(
            children: [
              _SettingsRow(
                icon: PhosphorIconsRegular.lock,
                title: l.setDataLocal,
                subtitle: l.setDataLocalHint,
              ),
              Builder(
                builder: (context) => _SettingsRow(
                  icon: PhosphorIconsRegular.export,
                  title: l.setExport,
                  subtitle: l.setExportHint,
                  onTap: () => _export(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          LumaCard(
            child: OutlinedButton(
              style: AppButtonStyles.destructive,
              onPressed: _reset,
              child: Text(l.setDeleteAll),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            l.setFooter('1.0.0'),
            style: AppText.caption,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// A goal stored in English, shown in the app language.
String _goalText(AppLocalizations l, String goal) =>
    goal == 'Build a daily routine' ? l.setGoalRoutine : goalLabel(l, goal);

/// A food style stored in English, shown in the app language.
String _foodText(AppLocalizations l, String diet) => switch (diet) {
  'Everything' => l.setFoodEverything,
  'Vegetarian' => l.setFoodVegetarian,
  'Vegan' => l.setFoodVegan,
  _ => diet,
};

/// "Default cycle length ........ 28 days": the number in stat type.
class _ValueRow extends StatelessWidget {
  const _ValueRow({required this.label, required this.value});

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: Text(label, style: AppText.label)),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: '$value', style: AppText.stat),
              TextSpan(
                text: ' ${context.l10n.coreDaysUnit(value)}',
                style: AppText.body,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// A flat card of list rows with hairline dividers between them.
class _RowCard extends StatelessWidget {
  const _RowCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LumaCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const Divider(),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  /// Makes the row a button with a chevron.
  final VoidCallback? onTap;

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    const color = AppColors.plum;
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppDims.listRowHeight),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.card,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppText.label.copyWith(color: color)),
                  if (subtitle != null)
                    Text(subtitle!, style: AppText.bodySmall),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: AppSpacing.md),
              trailing!,
            ] else if (onTap != null) ...[
              const SizedBox(width: AppSpacing.md),
              Icon(
                // Phosphor mirrors it in RTL by itself.
                PhosphorIconsRegular.caretRight,
                color: color,
                size: 18,
              ),
            ],
          ],
        ),
      ),
    );
    if (onTap == null) return row;
    return Semantics(
      button: true,
      child: LumaPressable(onPressed: onTap, pressedScale: 0.98, child: row),
    );
  }
}
