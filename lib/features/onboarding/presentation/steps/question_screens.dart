// Onboarding screens that branch on the answers (the logic of the Flo
// onboarding studied on Mobbin), drawn in the v5 reference style.
// Bodies only: the flow adds the top bar, the button, the skip link and dots.

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_kit.dart';

/// Scrolls when the screen is short.
class QuestionBody extends StatelessWidget {
  const QuestionBody({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 4, 28, 12),
      child: Column(children: children),
    );
  }
}

// Privacy ------------------------------------------------------------------

/// "Your body. Your data": two required agreements before anything else.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({
    super.key,
    required this.data,
    required this.estimates,
    required this.onData,
    required this.onEstimates,
  });

  final bool data;
  final bool estimates;
  final ValueChanged<bool> onData;
  final ValueChanged<bool> onEstimates;

  static const dataText =
      'I agree that LUMA processes my health data (periods, symptoms and '
      'notes) to run the app for me.';
  static const estimatesText =
      'I understand that predictions are estimates, not medical advice or '
      'a method of contraception.';

  @override
  Widget build(BuildContext context) {
    Widget fact(String emoji, String text) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          LumaEmoji(emoji, size: 26),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: RefText.body.copyWith(fontSize: 14.5)),
          ),
        ],
      ),
    );
    return QuestionBody(
      children: [
        const RefEmojiArt('shield', size: 140, pink: true),
        const SizedBox(height: 8),
        const RefHeader(
          title: 'Your body.\nYour data.',
          subtitle: 'LUMA is private by design.',
        ),
        const SizedBox(height: 18),
        StaggerIn(
          index: 3,
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            decoration: refCard(),
            child: Column(
              children: [
                fact('locked', 'Your entries are saved on this phone.'),
                fact(
                  'eyes',
                  'Nothing is shared unless you ask the assistant, and we '
                      'ask you first.',
                ),
                fact('wastebasket', 'Delete everything anytime in Settings.'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        StaggerIn(
          index: 4,
          child: Column(
            children: [
              RefConsentRow(text: dataText, value: data, onChanged: onData),
              RefConsentRow(
                text: estimatesText,
                value: estimates,
                onChanged: onEstimates,
              ),
            ],
          ),
        ),
        if (!(data && estimates))
          LumaPressable(
            semanticLabel: 'Accept all',
            onPressed: () {
              onData(true);
              onEstimates(true);
            },
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: ExcludeSemantics(
                child: Text(
                  'Accept all',
                  style: RefText.label.copyWith(
                    color: RefColors.rose,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// Name ---------------------------------------------------------------------

class NameScreen extends StatelessWidget {
  const NameScreen({
    super.key,
    required this.controller,
    required this.onSubmitted,
  });

  final TextEditingController controller;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    return QuestionBody(
      children: [
        const RefEmojiArt('hibiscus', size: 150),
        const SizedBox(height: 12),
        const RefHeader(
          title: 'What should we\ncall you?',
          subtitle: 'Optional. Your name stays inside the app.',
        ),
        const SizedBox(height: 24),
        StaggerIn(
          index: 3,
          child: RefTextField(
            controller: controller,
            hint: 'First name or nickname',
            onSubmitted: onSubmitted,
          ),
        ),
      ],
    );
  }
}

/// "Nice to meet you, Sam!": moves on by itself, or at once on a tap.
class GreetScreen extends StatefulWidget {
  const GreetScreen({super.key, required this.name, required this.onDone});

  final String name;
  final VoidCallback onDone;

  static const hold = Duration(milliseconds: 1600);

  @override
  State<GreetScreen> createState() => _GreetScreenState();
}

class _GreetScreenState extends State<GreetScreen> {
  Timer? _timer;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(GreetScreen.hold, _finish);
  }

  void _finish() {
    if (_done || !mounted) return;
    _done = true;
    _timer?.cancel();
    widget.onDone();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _finish,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const RefArt('ref_logo', height: 70, motion: ArtMotion.pulse),
              const SizedBox(height: 22),
              StaggerIn(
                index: 1,
                child: Semantics(
                  header: true,
                  liveRegion: true,
                  child: Text(
                    'Nice to meet you,\n${widget.name.trim()}!',
                    textAlign: TextAlign.center,
                    style: RefText.title.copyWith(fontSize: 32),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Single choice list ---------------------------------------------------------

typedef RefChoice = ({
  String value,
  String? subtitle,
  String? detail,
  String? emoji,
});

RefChoice refChoice(
  String value, {
  String? subtitle,
  String? detail,
  String? emoji,
}) => (value: value, subtitle: subtitle, detail: detail, emoji: emoji);

/// A question with one answer from a list (trying, regularity).
class ChoiceScreen extends StatelessWidget {
  const ChoiceScreen({
    super.key,
    required this.title,
    required this.choices,
    required this.selected,
    required this.onSelect,
    this.subtitle,
    this.art,
  });

  final String title;
  final String? subtitle;
  final Widget? art;
  final List<RefChoice> choices;
  final String? selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return QuestionBody(
      children: [
        if (art != null) ...[art!, const SizedBox(height: 8)],
        RefHeader(title: title, subtitle: subtitle),
        const SizedBox(height: 20),
        for (var i = 0; i < choices.length; i++)
          StaggerIn(
            index: 3 + i,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: RefChoiceTile(
                label: choices[i].value,
                subtitle: choices[i].subtitle,
                detail: choices[i].detail,
                emoji: choices[i].emoji,
                selected: selected == choices[i].value,
                onTap: () => onSelect(choices[i].value),
              ),
            ),
          ),
      ],
    );
  }
}

// Due date -----------------------------------------------------------------

class DueDateScreen extends StatelessWidget {
  const DueDateScreen({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final DateTime? value;
  final ValueChanged<DateTime> onChanged;

  @override
  Widget build(BuildContext context) {
    final today = dateOnly(DateTime.now());
    return QuestionBody(
      children: [
        const RefEmojiArt('baby', size: 160),
        const SizedBox(height: 12),
        const RefHeader(
          title: 'When is your\ndue date?',
          subtitle: 'The date your doctor or midwife\ngave you.',
        ),
        const SizedBox(height: 24),
        StaggerIn(
          index: 3,
          child: LumaDateField(
            value: value,
            firstDate: addDays(today, -35),
            lastDate: addDays(today, 310),
            placeholder: 'Choose your due date',
            sheetTitle: 'Your due date',
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

// Period length --------------------------------------------------------------

class PeriodLengthScreen extends StatelessWidget {
  const PeriodLengthScreen({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return QuestionBody(
      children: [
        const RefEmojiArt('drop', size: 160),
        const SizedBox(height: 12),
        const RefHeader(
          title: 'How long does\nyour period last?',
          subtitle: 'Count the days with any bleeding.',
        ),
        const SizedBox(height: 20),
        StaggerIn(
          index: 3,
          child: RefStepper(
            value: value,
            min: 2,
            max: 10,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

// How do you feel ------------------------------------------------------------

/// The first log: today's symptoms (optional).
class FeelScreen extends StatelessWidget {
  const FeelScreen({
    super.key,
    required this.name,
    required this.selected,
    required this.onToggle,
  });

  final String name;
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  static const _emoji = {
    'Cramps': 'cramps',
    'Headache': 'headache',
    'Bloating': 'bloating',
    'Fatigue': 'fatigue',
    'Acne': 'acne',
    'Back pain': 'backpain',
    'Nausea': 'nausea',
    'Cravings': 'cravings',
  };

  @override
  Widget build(BuildContext context) {
    final first = name.trim();
    return QuestionBody(
      children: [
        RefHeader(
          title: first.isEmpty
              ? 'How do you\nfeel today?'
              : '$first, how do\nyou feel today?',
          subtitle: 'Pick any. This becomes your first log.',
        ),
        const SizedBox(height: 22),
        StaggerIn(
          index: 3,
          child: LayoutBuilder(
            builder: (context, constraints) {
              const gap = 10.0;
              final columns = MediaQuery.textScalerOf(context).scale(14) > 20
                  ? 2
                  : 3;
              final width =
                  (constraints.maxWidth - gap * (columns - 1)) / columns;
              return Wrap(
                spacing: gap,
                runSpacing: gap + 2,
                children: [
                  for (final s in symptomList)
                    SizedBox(
                      width: width,
                      child: RefOptionCard(
                        label: s,
                        icon: LumaEmoji(_emoji[s] ?? 'sparkles', size: 40),
                        selected: selected.contains(s),
                        height: 104,
                        onTap: () => onToggle(s),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
