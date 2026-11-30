import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../app_state.dart';
import '../cycle_engine.dart';
import '../theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.state});
  final AppState state;
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const pink = Color(0xffc82a65);
  final name = TextEditingController();
  int step = 0;
  String? goal;
  String? pattern;
  String tryingDuration = '';
  String tryingFeeling = '';
  String tryingTiming = '';
  static const tryingGoal = 'Trying to conceive';
  List<int> get pages => [
    0,
    1,
    2,
    if (goal == tryingGoal) ...[9, 10, 3],
    if (goal == pregnancyGoal)
      8
    else ...[
      4,
      if (pattern != 'No periods right now') 5,
    ],
    if (goal != pregnancyGoal) 6,
    7,
  ];
  static const pregnancyGoal = 'Follow my pregnancy';
  DateTime? dueDate;
  DateTime? start;
  int minutes = 20;
  int cycle = 28;
  int period = 5;
  String diet = 'Everything';
  bool saving = false;
  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  void move(int direction) {
    FocusScope.of(context).unfocus();
    setState(() {
      step = pages[pages.indexOf(step) + direction];
    });
  }

  Future<void> finish() async {
    if (saving) return;
    setState(() => saving = true);
    try {
      final date = goal != pregnancyGoal && pattern != 'No periods right now'
          ? start
          : null;
      await widget.state.completeOnboarding(
        lastPeriod: date,
        dueDate: goal == pregnancyGoal ? dueDate : null,
        cycle: cycle,
        period: period,
        energyMode: date == null || pattern != 'Regular',
        moveMinutes: minutes,
        foodStyle: diet,
        goal: goal!,
        tryingDuration: goal == tryingGoal ? tryingDuration : '',
        tryingFeeling: goal == tryingGoal ? tryingFeeling : '',
        tryingTiming: goal == tryingGoal ? tryingTiming : '',
        displayName: name.text.trim(),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Couldn't save. Try again.")),
      );
    }
  }

  Widget option(
    String label,
    IconData icon,
    bool selected,
    VoidCallback select,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      tileColor: selected ? const Color(0xffffedf3) : const Color(0xfff6f5f6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: selected ? pink : Colors.transparent),
      ),
      leading: Icon(icon, color: pink),
      title: Text(label, style: AppText.label),
      trailing: Icon(
        selected
            ? PhosphorIconsRegular.checkCircle
            : PhosphorIconsRegular.circle,
        color: selected ? pink : Colors.grey,
        size: 20,
      ),
      selected: selected,
      onTap: select,
    ),
  );

  Widget chips(
    List<String> values,
    String selected,
    ValueChanged<String> update,
  ) => Wrap(
    spacing: 8,
    runSpacing: 6,
    children: [
      for (final v in values)
        ChoiceChip(
          label: Text(v),
          selected: v == selected,
          onSelected: (_) => setState(() => update(v)),
        ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final today = dateOnly(DateTime.now());
    final hasDate =
        goal != pregnancyGoal && pattern == 'Regular' && start != null;
    final firstName = name.text.trim();
    final titles = [
      'Your privacy comes first',
      'What should we call you?',
      'What brings you here?',
      'How long have you been trying?',
      'Are your periods regular?',
      'When did your last period start?',
      'What fits your day?',
      firstName.isEmpty
          ? 'Your plan is ready'
          : 'Your plan is ready, $firstName',
      'When is your due date?',
      'How are you feeling about trying?',
      'What is your timeline?',
    ];
    final icons = [
      PhosphorIconsRegular.drop,
      PhosphorIconsRegular.lightning,
      PhosphorIconsRegular.flowerLotus,
      PhosphorIconsRegular.heart,
      PhosphorIconsRegular.baby,
    ];
    final goals = [
      'Track my cycle',
      'Understand my energy',
      'Build a daily routine',
      tryingGoal,
      pregnancyGoal,
    ];
    final current = pages.indexOf(step) + 1;
    final canContinue =
        !(step == 2 && goal == null || step == 4 && pattern == null);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 490),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      if (step > 0)
                        IconButton(
                          tooltip: 'Back',
                          onPressed: saving ? null : () => move(-1),
                          icon: const Icon(
                            PhosphorIconsRegular.caretLeft,
                            size: 20,
                          ),
                        )
                      else
                        Text(
                          'LUMA',
                          style: AppText.label.copyWith(
                            letterSpacing: 3,
                            color: pink,
                          ),
                        ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: current / pages.length,
                          color: pink,
                          backgroundColor: const Color(0xfff2edf0),
                          minHeight: 3,
                        ),
                      ),
                      const SizedBox(width: 14),
                      if ([1, 3, 5, 8, 9, 10].contains(step))
                        TextButton(
                          onPressed: () {
                            if (step == 1) name.clear();
                            if (step == 8) dueDate = null;
                            if (step == 5) start = null;
                            if (step == 3) tryingDuration = '';
                            if (step == 9) tryingFeeling = '';
                            if (step == 10) tryingTiming = '';
                            move(1);
                          },
                          child: const Text('Skip'),
                        )
                      else
                        Text(
                          '$current / ${pages.length}',
                          style: AppText.caption,
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    key: ValueKey(step),
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                    children: [
                      if (step == 0 || step == 7)
                        Container(
                          height: 176,
                          margin: const EdgeInsets.only(bottom: 24),
                          decoration: BoxDecoration(
                            color: step == 0 ? pink : const Color(0xffffe4ed),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Positioned(
                                right: -8,
                                bottom: -14,
                                child: ExcludeSemantics(
                                  child: Image.asset(
                                    'assets/images/onboarding_ready.png',
                                    height: 148,
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 22),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(
                                        step == 0
                                            ? PhosphorIconsRegular.shieldCheck
                                            : PhosphorIconsRegular.checkCircle,
                                        color: step == 0 ? Colors.white : pink,
                                        size: 52,
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'LUMA',
                                        style: AppText.title.copyWith(
                                          letterSpacing: 3,
                                          color: step == 0
                                              ? Colors.white
                                              : pink,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      Text(
                        titles[step],
                        style: AppText.headline,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      if (step == 0) ...[
                        const ListTile(
                          leading: Icon(PhosphorIconsRegular.lock, color: pink),
                          title: Text('Your entries stay on this device.'),
                          subtitle: Text(
                            'LUMA saves your cycle dates and check-ins locally.',
                          ),
                        ),
                        const ListTile(
                          leading: Icon(
                            PhosphorIconsRegular.slidersHorizontal,
                            color: pink,
                          ),
                          title: Text('You decide what to share.'),
                          subtitle: Text(
                            'Skip your name or period dates. Delete your entries anytime in Settings.',
                          ),
                        ),
                      ],
                      if (step == 1)
                        TextField(
                          controller: name,
                          maxLength: 40,
                          textCapitalization: TextCapitalization.words,
                          decoration: const InputDecoration(
                            labelText: 'First name or nickname',
                            filled: true,
                          ),
                        ),
                      if (step == 2)
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final width = constraints.maxWidth;
                            final single =
                                width < 290 ||
                                MediaQuery.textScalerOf(context).scale(14) > 20;
                            return Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: [
                                for (var i = 0; i < goals.length; i++)
                                  SizedBox(
                                    width: single ? width : (width - 10) / 2,
                                    child: Material(
                                      color: goal == goals[i]
                                          ? const Color(0xffffe2ec)
                                          : const Color(0xfff6f5f6),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        side: BorderSide(
                                          color: goal == goals[i]
                                              ? pink
                                              : Colors.transparent,
                                        ),
                                      ),
                                      clipBehavior: Clip.antiAlias,
                                      child: Semantics(
                                        selected: goal == goals[i],
                                        button: true,
                                        child: InkWell(
                                          onTap: () =>
                                              setState(() => goal = goals[i]),
                                          child: Padding(
                                            padding: const EdgeInsets.all(16),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Icon(
                                                  icons[i],
                                                  color: pink,
                                                  size: 32,
                                                ),
                                                const SizedBox(height: 14),
                                                Text(
                                                  goals[i],
                                                  style: AppText.label,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                      if (step == 9)
                        for (final value in [
                          'Excited',
                          'A little unsure',
                          'Worried or stressed',
                          'A mix of feelings',
                        ])
                          option(
                            value,
                            PhosphorIconsRegular.heart,
                            tryingFeeling == value,
                            () => setState(() => tryingFeeling = value),
                          ),
                      if (step == 10)
                        for (final value in [
                          'As soon as possible',
                          'No rush, just learning',
                        ])
                          option(
                            value,
                            PhosphorIconsRegular.clock,
                            tryingTiming == value,
                            () => setState(() => tryingTiming = value),
                          ),
                      if (step == 3)
                        for (final value in [
                          'Just starting',
                          'Under 3 months',
                          '3 to 6 months',
                          '6 to 12 months',
                          'Over a year',
                        ])
                          option(
                            value,
                            PhosphorIconsRegular.clock,
                            tryingDuration == value,
                            () => setState(() => tryingDuration = value),
                          ),
                      if (step == 4)
                        for (final v in [
                          'Regular',
                          'Irregular',
                          'No periods right now',
                        ])
                          option(
                            v,
                            PhosphorIconsRegular.calendarBlank,
                            pattern == v,
                            () => setState(() => pattern = v),
                          ),
                      if (step == 5) ...[
                        CalendarDatePicker(
                          initialDate: start ?? today,
                          firstDate: addDays(today, -365),
                          lastDate: today,
                          onDateChanged: (d) => setState(() => start = d),
                        ),
                        if (start == null)
                          TextButton(
                            onPressed: () => setState(() => start = today),
                            child: const Text('Use today'),
                          ),
                        Text(
                          start == null
                              ? 'Skip if you are unsure.'
                              : DateFormat.yMMMMd().format(start!),
                          textAlign: TextAlign.center,
                        ),
                        Text('Usual cycle · $cycle days'),
                        Slider(
                          value: cycle.toDouble(),
                          min: 21,
                          max: 45,
                          divisions: 24,
                          onChanged: (v) => setState(() => cycle = v.round()),
                        ),
                        Text('Usual period · $period days'),
                        Slider(
                          value: period.toDouble(),
                          min: 2,
                          max: 8,
                          divisions: 6,
                          onChanged: (v) => setState(() => period = v.round()),
                        ),
                      ],
                      if (step == 8) ...[
                        Text(
                          dueDate == null
                              ? 'Choose the due date you were given, or skip this step.'
                              : DateFormat.yMMMMd().format(dueDate!),
                          textAlign: TextAlign.center,
                        ),
                        CalendarDatePicker(
                          initialDate: dueDate ?? today,
                          firstDate: addDays(today, -35),
                          lastDate: addDays(today, 310),
                          onDateChanged: (d) => setState(() => dueDate = d),
                        ),
                      ],
                      if (step == 6) ...[
                        Text('Time to move', style: AppText.titleSmall),
                        chips(
                          ['10 min', '20 min', '30 min'],
                          '$minutes min',
                          (v) => minutes = int.parse(v.split(' ').first),
                        ),
                        const SizedBox(height: 22),
                        Text('Food preferences', style: AppText.titleSmall),
                        chips(
                          ['Everything', 'Vegetarian', 'Vegan'],
                          diet,
                          (v) => diet = v,
                        ),
                      ],
                      if (step == 7) ...[
                        ListTile(
                          leading: const Icon(
                            PhosphorIconsRegular.heart,
                            color: pink,
                          ),
                          title: Text(goal!),
                          subtitle: Text(
                            goal == pregnancyGoal
                                ? (dueDate == null
                                      ? 'Pregnancy journal'
                                      : 'Due ${DateFormat.yMMMMd().format(dueDate!)}')
                                : hasDate
                                ? 'Cycle estimates from your logged start date'
                                : 'Energy mode · start with a check-in',
                          ),
                        ),
                        if (goal != pregnancyGoal)
                          ListTile(
                            leading: const Icon(
                              PhosphorIconsRegular.personSimpleWalk,
                              color: pink,
                            ),
                            title: Text('$minutes minutes to move'),
                          ),
                        if (goal != pregnancyGoal)
                          ListTile(
                            leading: const Icon(
                              PhosphorIconsRegular.forkKnife,
                              color: pink,
                            ),
                            title: const Text('Two meal ideas'),
                            subtitle: Text(diet),
                          ),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 18),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: pink,
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                      ),
                      onPressed: (!canContinue || saving)
                          ? null
                          : step == 7
                          ? finish
                          : () => move(1),
                      child: Text(
                        step == 0
                            ? 'Get started'
                            : step == 7
                            ? 'Open Today'
                            : 'Continue',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
