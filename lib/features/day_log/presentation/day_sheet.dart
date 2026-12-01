import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/core/theme/app_theme.dart';

/// Opens the glass day sheet. [moodFirst] puts the mood chips at the top
/// (used by the Today dock, "Log how today feels").
Future<void> showDaySheet(
  BuildContext context,
  AppState state,
  DateTime day, {
  bool moodFirst = false,
  bool testFirst = false,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _DaySheet(
      state: state,
      day: day,
      moodFirst: moodFirst,
      testFirst: testFirst,
    ),
  );
}

const _flowLabels = ['None', 'Light', 'Medium', 'Heavy'];

class _DaySheet extends StatefulWidget {
  const _DaySheet({
    required this.state,
    required this.day,
    required this.moodFirst,
    required this.testFirst,
  });

  final AppState state;
  final DateTime day;
  final bool moodFirst;
  final bool testFirst;

  @override
  State<_DaySheet> createState() => _DaySheetState();
}

class _DaySheetState extends State<_DaySheet> {
  late bool _periodStart = widget.state.isPeriodStart(widget.day);
  late int _flow;
  String? _mood;
  String? _test;
  late Set<String> _symptoms;
  late TextEditingController _note;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final log = widget.state.logFor(widget.day);
    _flow = log?.flow ?? 0;
    _mood = log?.mood;
    _test = log?.ovulationTest;
    _symptoms = {...?log?.symptoms};
    _note = TextEditingController(text: log?.note ?? '');
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    final isToday = diffDays(widget.day, DateTime.now()) == 0;
    final when = isToday ? 'today' : DateFormat('EEE d MMM').format(widget.day);
    final s = widget.state;
    try {
      final was = s.isPeriodStart(widget.day);
      if (_periodStart && !was) await s.addPeriodStart(widget.day);
      if (!_periodStart && was) await s.removePeriodStart(widget.day);
      await s.saveLog(
        widget.day,
        DayLog(
          ovulationTest: _test,
          flow: _flow,
          mood: _mood,
          symptoms: _symptoms,
          note: _note.text,
        ),
      );
      if (mounted) Navigator.of(context).pop();
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('Saved for $when.')));
    } catch (_) {
      if (mounted) setState(() => _saving = false);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              "Couldn't save. Your phone may be out of storage. "
              'Free some space and try again.',
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isToday = diffDays(widget.day, DateTime.now()) == 0;
    final moodSection = _Section(
      title: 'Mood',
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          for (final m in moods.entries)
            _LogChip(
              label: m.value,
              selected: _mood == m.key,
              onSelected: (v) => setState(() => _mood = v ? m.key : null),
            ),
        ],
      ),
    );
    final testSection = _Section(
      title: 'Ovulation test result',
      child: Wrap(
        spacing: 8,
        children: [
          for (final result in ['Positive', 'Negative', 'Unclear'])
            _LogChip(
              label: result,
              selected: _test == result,
              onSelected: (selected) =>
                  setState(() => _test = selected ? result : null),
            ),
        ],
      ),
    );
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screen,
          AppSpacing.md,
          AppSpacing.screen,
          AppSpacing.lg,
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: AppSpacing.md),
                    decoration: const BoxDecoration(
                      color: AppColors.outline,
                      borderRadius: AppRadii.pillAll,
                    ),
                  ),
                ),
                Text(
                  DateFormat('EEEE, d MMMM').format(widget.day),
                  style: AppText.title,
                ),
                const SizedBox(height: AppSpacing.md),
                if (widget.testFirst) testSection,
                if (widget.moodFirst) moodSection,
                SizedBox(
                  height: AppDims.listRowHeight,
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Period started this day',
                          style: AppText.label,
                        ),
                      ),
                      Switch(
                        value: _periodStart,
                        onChanged: (v) => setState(() => _periodStart = v),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                _Section(
                  title: 'Flow',
                  child: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (var i = 0; i < _flowLabels.length; i++)
                        _LogChip(
                          label: _flowLabels[i],
                          drops: i,
                          selected: _flow == i,
                          onSelected: (_) => setState(() => _flow = i),
                        ),
                    ],
                  ),
                ),
                if (!widget.moodFirst) moodSection,
                if (!widget.testFirst &&
                    (widget.state.goal == 'Trying to conceive' ||
                        _test != null))
                  testSection,
                _Section(
                  title: 'Symptoms',
                  child: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final s in symptomList)
                        _LogChip(
                          label: s,
                          selected: _symptoms.contains(s),
                          onSelected: (v) => setState(
                            () => v ? _symptoms.add(s) : _symptoms.remove(s),
                          ),
                        ),
                    ],
                  ),
                ),
                _Section(
                  title: 'Notes',
                  child: TextField(
                    controller: _note,
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: isToday
                          ? 'Anything else about today?'
                          : 'Anything else about this day?',
                    ),
                  ),
                ),
                FilledButton(
                  onPressed: _save,
                  child: _saving
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.plumInk,
                          ),
                        )
                      : const Text('Save day'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppText.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          child,
        ],
      ),
    );
  }
}

/// Log choice chip (DESIGN.md section 5): pill, 40 high. Selected = lilac
/// fill, 1.5px iris border and a leading check. Flow chips pass [drops] so
/// the levels do not rely on colour.
class _LogChip extends StatelessWidget {
  const _LogChip({
    required this.label,
    required this.selected,
    required this.onSelected,
    this.drops = 0,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;
  final int drops;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppDims.chipHeight,
      child: FilterChip(
        selected: selected,
        onSelected: onSelected,
        showCheckmark: true,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        side: BorderSide(
          color: selected ? AppColors.iris : AppColors.outline,
          width: selected ? 1.5 : 1,
        ),
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (drops > 0) ...[
              ExcludeSemantics(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < drops; i++)
                      const Icon(
                        PhosphorIconsRegular.drop,
                        size: 12,
                        color: AppColors.phaseMenstruation,
                      ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text(label),
          ],
        ),
      ),
    );
  }
}
