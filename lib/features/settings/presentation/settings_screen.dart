import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:flutter/material.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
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
          // Reminders are a later step: the row is present but not tappable.
          _RowCard(
            children: [
              _SettingsRow(
                icon: PhosphorIconsRegular.bell,
                title: 'Reminders',
                muted: true,
                trailing: Text(
                  'Coming soon',
                  style: AppText.onGlass(AppText.labelSmall),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const _RowCard(
            children: [
              _SettingsRow(
                icon: PhosphorIconsRegular.lock,
                title: 'Your data stays on this phone',
                subtitle: 'Nothing is uploaded or shared.',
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
    this.muted = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  /// Disabled look: title and icon in plumSoft.
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final color = muted ? AppColors.plumSoft : AppColors.plum;
    return ConstrainedBox(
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
            ],
          ],
        ),
      ),
    );
  }
}
