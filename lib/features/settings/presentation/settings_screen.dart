import 'package:phosphor_icons/phosphor_icons.dart';

import 'dart:convert';

import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:share_plus/share_plus.dart';

import 'package:cycle_app/data/export/data_export.dart';
import 'package:cycle_app/features/settings/presentation/reminders_screen.dart';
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
        title: const Text('Delete everything?'),
        content: const Text(
          "This removes all periods, logs and settings from this phone. It can't be undone.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Delete everything'),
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
    final s = widget.state;
    if (s.logs.isEmpty && s.periodStarts.isEmpty) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Nothing to export yet. Log a day first.'),
        ),
      );
      return;
    }
    try {
      await SharePlus.instance.share(
        ShareParams(
          subject: 'My LUMA data',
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
      messenger.showSnackBar(
        const SnackBar(content: Text("Couldn't open sharing. Try again.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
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
                  title: 'LUMA Premium',
                  subtitle: widget.state.isPremium
                      ? 'Active'
                      : 'Coming soon · Tracking stays free',
                  onTap: () => openPremium(context, widget.state),
                ),
                _SettingsRow(
                  icon: PhosphorIconsRegular.arrowCounterClockwise,
                  title: 'Restore purchases',
                  onTap: () async {
                    if (widget.state.billingBusy) return;
                    await widget.state.restorePurchases();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          widget.state.billingError ??
                              (widget.state.isPremium
                                  ? 'Purchases restored.'
                                  : 'No active subscription found.'),
                        ),
                      ),
                    );
                  },
                ),
                _SettingsRow(
                  icon: PhosphorIconsRegular.creditCard,
                  title: 'Manage subscription',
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
                  title: 'Privacy policy',
                  onTap: () => openPremiumLink(context, Env.privacyUrl),
                ),
                _SettingsRow(
                  icon: PhosphorIconsRegular.fileText,
                  title: 'Terms of use',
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
                _ValueRow(label: 'Default cycle length', value: _cycle.round()),
                Slider(
                  value: _cycle,
                  min: 21,
                  max: 45,
                  divisions: 24,
                  label: '${_cycle.round()}',
                  semanticFormatterCallback: (v) => '${v.round()} days',
                  onChanged: (v) => setState(() => _cycle = v),
                  onChangeEnd: (_) => _saveCycleSettings(),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  child: Divider(),
                ),
                _ValueRow(label: 'Period length', value: _period.round()),
                Slider(
                  value: _period,
                  min: 2,
                  max: 10,
                  divisions: 8,
                  label: '${_period.round()}',
                  semanticFormatterCallback: (v) => '${v.round()} days',
                  onChanged: (v) => setState(() => _period = v),
                  onChangeEnd: (_) => _saveCycleSettings(),
                ),
                const SizedBox(height: AppSpacing.xs),
                const Text(
                  'Used until you have logged 2 or more cycles. Then your '
                  'real average is used.',
                  style: AppText.caption,
                ),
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
                  Text('Daily plan', style: AppText.title),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String>(
                    initialValue: widget.state.goal.isEmpty
                        ? null
                        : widget.state.goal,
                    decoration: const InputDecoration(
                      labelText: 'Tracking goal',
                    ),
                    isExpanded: true,
                    items: [
                      for (final goal in [
                        'Track my cycle',
                        'Understand my energy',
                        'Build a daily routine',
                        'Trying to conceive',
                        'Follow my pregnancy',
                      ])
                        DropdownMenuItem(value: goal, child: Text(goal)),
                    ],
                    onChanged: (goal) {
                      if (goal != null) widget.state.changeGoal(goal);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  const Text('Time to move'),
                  Wrap(
                    spacing: 6,
                    children: [
                      for (final minutes in [10, 20, 30])
                        ChoiceChip(
                          label: Text('$minutes min'),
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
                  const Text('Food preference'),
                  Wrap(
                    spacing: 6,
                    children: [
                      for (final diet in ['Everything', 'Vegetarian', 'Vegan'])
                        ChoiceChip(
                          label: Text(diet),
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
                    title: const Text('Energy mode'),
                    subtitle: const Text(
                      'Plan around your daily check-in and pause cycle estimates.',
                    ),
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
                    title: 'Reminders',
                    subtitle: on == 0 ? 'All off' : '$on on',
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
              _SettingsRow(
                icon: PhosphorIconsRegular.ruler,
                title: 'Units',
                subtitle: widget.state.imperialUnits
                    ? 'lb and °F'
                    : 'kg and °C',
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
              const _SettingsRow(
                icon: PhosphorIconsRegular.lock,
                title: 'Your data stays on this phone',
                subtitle: 'Nothing is uploaded or shared.',
              ),
              Builder(
                builder: (context) => _SettingsRow(
                  icon: PhosphorIconsRegular.export,
                  title: 'Export my data',
                  subtitle: 'A spreadsheet (CSV) and a full copy (JSON).',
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
              child: const Text('Delete all my data'),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const Text(
            'LUMA 1.0.0 · Your entries are stored on this device.',
            style: AppText.caption,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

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
              const TextSpan(text: ' days', style: AppText.body),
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
              Icon(PhosphorIconsRegular.caretRight, color: color, size: 18),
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
