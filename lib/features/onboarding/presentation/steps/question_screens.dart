// Onboarding screens that branch on the answers (the logic of a common
// onboarding studied on Mobbin), drawn in the v5 reference style.
// Bodies only: the flow adds the top bar, the button, the skip link and dots.

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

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

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget fact(String emoji, String text) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          LumaEmoji(emoji, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: RefText.body.copyWith(fontSize: 14, height: 1.3),
            ),
          ),
        ],
      ),
    );
    return QuestionBody(
      children: [
        const RefEmojiArt(
          'shield',
          size: 116,
          pink: true,
          illustration: 'art_privacy',
        ),
        const SizedBox(height: 10),
        RefHeader(title: l.onbPrivacyTitle, subtitle: l.onbPrivacySubtitle),
        const SizedBox(height: 14),
        StaggerIn(
          index: 3,
          child: Container(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
            decoration: refCard(),
            child: Column(
              children: [
                fact('locked', l.onbPrivacyFactPhone),
                fact('eyes', l.onbPrivacyFactShare),
                fact('wastebasket', l.onbPrivacyFactDelete),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        StaggerIn(
          index: 4,
          child: Column(
            children: [
              RefConsentRow(
                compact: true,
                text: l.onbPrivacyData,
                value: data,
                onChanged: onData,
              ),
              RefConsentRow(
                compact: true,
                text: l.onbPrivacyEstimates,
                value: estimates,
                onChanged: onEstimates,
              ),
            ],
          ),
        ),
        if (!(data && estimates))
          LumaPressable(
            semanticLabel: l.onbAcceptAll,
            onPressed: () {
              onData(true);
              onEstimates(true);
            },
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: ExcludeSemantics(
                child: Text(
                  l.onbAcceptAll,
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
    final l = context.l10n;
    return QuestionBody(
      children: [
        const RefEmojiArt('hibiscus', size: 150, illustration: 'art_name'),
        const SizedBox(height: 12),
        RefHeader(title: l.onbNameTitle, subtitle: l.onbNameSubtitle),
        const SizedBox(height: 24),
        StaggerIn(
          index: 3,
          child: RefTextField(
            controller: controller,
            hint: l.onbNameHint,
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
              const LumaMark(size: 70),
              const SizedBox(height: 22),
              StaggerIn(
                index: 1,
                child: Semantics(
                  header: true,
                  liveRegion: true,
                  child: Text(
                    context.l10n.onbGreet(widget.name.trim()),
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

/// [value] is what gets stored (English); [label] is what is shown.
typedef RefChoice = ({
  String value,
  String label,
  String? subtitle,
  String? detail,
  String? emoji,
});

RefChoice refChoice(
  String value, {
  String? label,
  String? subtitle,
  String? detail,
  String? emoji,
}) => (
  value: value,
  label: label ?? value,
  subtitle: subtitle,
  detail: detail,
  emoji: emoji,
);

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
                label: choices[i].label,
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
    final l = context.l10n;
    return QuestionBody(
      children: [
        const RefEmojiArt('baby', size: 160, illustration: 'art_due_date'),
        const SizedBox(height: 12),
        RefHeader(title: l.onbDueTitle, subtitle: l.onbDueSubtitle),
        const SizedBox(height: 24),
        StaggerIn(
          index: 3,
          child: LumaDateField(
            value: value,
            firstDate: addDays(today, -35),
            lastDate: addDays(today, 310),
            placeholder: l.onbDuePlaceholder,
            sheetTitle: l.onbDueSheetTitle,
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
        const RefEmojiArt('drop', size: 160, illustration: 'art_period_length'),
        const SizedBox(height: 12),
        RefHeader(
          title: context.l10n.onbPeriodLengthTitle,
          subtitle: context.l10n.onbPeriodLengthSubtitle,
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
    final l = context.l10n;
    return QuestionBody(
      children: [
        RefHeader(
          title: first.isEmpty ? l.onbFeelTitle : l.onbFeelTitleNamed(first),
          subtitle: l.onbFeelSubtitle,
        ),
        const SizedBox(height: 22),
        StaggerIn(
          index: 3,
          child: LayoutBuilder(
            builder: (context, constraints) {
              const gap = 10.0;
              final scaler = MediaQuery.textScalerOf(context);
              // Three across, unless big text or a long word (German
              // "Rückenschmerzen") would have to shrink a lot to fit.
              double widthFor(int columns) =>
                  (constraints.maxWidth - gap * (columns - 1)) / columns;
              final style = DefaultTextStyle.of(context).style
                  .merge(RefText.label);
              var longest = 0.0;
              for (final s in symptomList) {
                for (final word in symptomLabel(l, s).split(' ')) {
                  final p = TextPainter(
                    text: TextSpan(text: word, style: style),
                    textDirection: Directionality.of(context),
                    textScaler: scaler,
                  )..layout();
                  if (p.width > longest) longest = p.width;
                  p.dispose();
                }
              }
              // Card inner width: 8 px padding on each side.
              final fitsThree = longest * 0.8 <= widthFor(3) - 16;
              final columns = scaler.scale(14) > 20 || !fitsThree ? 2 : 3;
              final width = widthFor(columns);
              return Wrap(
                spacing: gap,
                runSpacing: gap + 2,
                children: [
                  for (final s in symptomList)
                    SizedBox(
                      width: width,
                      child: RefOptionCard(
                        label: symptomLabel(l, s),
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
