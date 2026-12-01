import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/notifications/reminder_scheduler.dart';
import 'package:cycle_app/domain/entities/reminder_settings.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/question_screens.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_kit.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_screens.dart';

/// First-run setup. Look: design/reference_onboarding_v5.png. Logic: the
/// questions branch on the answers (see [OnboardingDraft.steps]).
/// Nothing is saved until "Go to My Dashboard".
class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key, required this.state});

  final AppState state;

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final _draft = OnboardingDraft();
  late final TextEditingController _name = TextEditingController()
    ..addListener(() => _draft.name = _name.text);
  OnboardingStep _step = OnboardingStep.welcome;
  int _direction = 1;
  bool _saving = false;

  List<OnboardingStep> get _steps => _draft.steps;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _go(int delta) {
    final steps = _steps;
    var target = steps.indexOf(_step) + delta;
    // The greeting only plays forwards.
    if (delta < 0 && target >= 0 && steps[target] == OnboardingStep.greet) {
      target--;
    }
    if (target < 0 || target >= steps.length) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _direction = delta;
      _step = steps[target];
    });
  }

  void _next() => _go(1);
  void _back() => _go(-1);
  void _update(VoidCallback change) => setState(change);

  /// What the quiet link under the button says on each step (null: none).
  String? get _skipLabel => switch (_step) {
    OnboardingStep.welcome ||
    OnboardingStep.privacy ||
    OnboardingStep.greet ||
    OnboardingStep.regularity ||
    OnboardingStep.ready => null,
    OnboardingStep.lastPeriod => "I don't remember",
    OnboardingStep.cycleLength => "I'm not sure",
    OnboardingStep.feel => 'I feel good today',
    _ => 'Skip for now',
  };

  void _skip() {
    final d = _draft;
    switch (_step) {
      case OnboardingStep.name:
        _name.clear();
      case OnboardingStep.tryingFeeling:
        d.tryingFeeling = '';
      case OnboardingStep.tryingTiming:
        d.tryingTiming = '';
      case OnboardingStep.tryingDuration:
        d.tryingDuration = '';
      case OnboardingStep.dueDate:
        d.dueDate = null;
      case OnboardingStep.lastPeriod:
        d.lastPeriod = null;
      case OnboardingStep.periodLength:
        d.periodLength = 5;
      case OnboardingStep.cycleLength:
        d.cycleLength = 28;
      case OnboardingStep.feel:
        d.symptoms.clear();
      case OnboardingStep.reminders:
        d.remindersOptIn = false;
      default:
    }
    _next();
  }

  bool get _canContinue => switch (_step) {
    OnboardingStep.privacy => _draft.agreed,
    OnboardingStep.regularity => _draft.pattern != null,
    OnboardingStep.lastPeriod => _draft.lastPeriod != null,
    _ => true,
  };

  String get _label => switch (_step) {
    OnboardingStep.welcome => 'Get Started',
    OnboardingStep.privacy => 'I agree',
    OnboardingStep.ready => 'Go to My Dashboard',
    _ => 'Continue',
  };

  /// Page dots: 3 on the welcome and the end, else one per section.
  (int, int) get _dots => switch (_step) {
    OnboardingStep.welcome => (3, 0),
    OnboardingStep.ready => (3, 2),
    _ => (4, OnboardingDraft.sectionOf(_step)),
  };

  Future<void> _finish() async {
    if (_saving) return;
    setState(() => _saving = true);
    final d = _draft;
    try {
      if (d.symptoms.isNotEmpty) {
        await widget.state.saveLog(
          dateOnly(DateTime.now()),
          DayLog(symptoms: {...d.symptoms}),
        );
      }
      await widget.state.completeOnboarding(
        lastPeriod: d.savedStart,
        displayName: d.name,
        goal: d.goal,
        tryingFeeling: d.isTrying ? d.tryingFeeling : '',
        tryingTiming: d.isTrying ? d.tryingTiming : '',
        tryingDuration: d.isTrying ? d.tryingDuration : '',
        dueDate: d.isPregnancy ? d.dueDate : null,
        energyMode: d.energyMode,
        cycle: d.cycleLength,
        period: d.periodLength,
        remindersOptIn: d.remindersOptIn,
        healthGoals: d.isPregnancy
            ? const []
            : [
                for (final g in HealthGoals.all)
                  if (d.goals.contains(g)) g,
              ],
      );
      HapticFeedback.mediumImpact();
      // She turned "Enable Notifications" on: only now ask the phone.
      if (d.remindersOptIn) {
        final allowed = await ReminderScheduler.instance.requestPermission();
        if (!allowed) {
          await widget.state.setReminders(const ReminderSettings());
        }
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Couldn't save your answers. Try again.")),
      );
    }
  }

  Widget _body() {
    final d = _draft;
    return switch (_step) {
      OnboardingStep.welcome => const WelcomeScreen(),
      OnboardingStep.privacy => PrivacyScreen(
        data: d.consentData,
        estimates: d.consentEstimates,
        onData: (v) => _update(() => d.consentData = v),
        onEstimates: (v) => _update(() => d.consentEstimates = v),
      ),
      OnboardingStep.name => NameScreen(controller: _name, onSubmitted: _next),
      OnboardingStep.greet => GreetScreen(name: d.name, onDone: _next),
      OnboardingStep.focus => FocusScreen(
        value: d.focus,
        onChanged: (v) => _update(() => d.focus = v),
      ),
      OnboardingStep.goals => GoalsScreen(
        selected: d.goals,
        onToggle: (g) => _update(
          () => d.goals.contains(g) ? d.goals.remove(g) : d.goals.add(g),
        ),
      ),
      OnboardingStep.tryingFeeling => ChoiceScreen(
        title: 'How do you feel\nabout trying?',
        subtitle: 'Any answer is okay. It helps us\nchoose the right tone.',
        selected: d.tryingFeeling,
        onSelect: (v) => _update(() => d.tryingFeeling = v),
        choices: [
          refChoice(
            'Excited',
            emoji: 'smiling',
            detail:
                'Lovely. We will show your fertile window estimates and '
                'explain each phase as you go.',
          ),
          refChoice(
            'A little unsure',
            emoji: 'thinking',
            detail:
                'That is very common. We will keep things simple and '
                'explain what each day of your cycle means.',
          ),
          refChoice(
            'Worried or stressed',
            emoji: 'worried',
            detail:
                'You are not alone. Stress is common when trying. LUMA '
                'keeps the focus on calm, clear information.',
          ),
          refChoice(
            'A mix of feelings',
            emoji: 'mixed',
            detail:
                'All of it is valid. You can log how you feel each day '
                'and see how it changes with your cycle.',
          ),
        ],
      ),
      OnboardingStep.tryingTiming => ChoiceScreen(
        art: const RefEmojiArt('hourglass', size: 130),
        title: 'When would you\nlike to conceive?',
        selected: d.tryingTiming,
        onSelect: (v) => _update(() => d.tryingTiming = v),
        choices: [
          refChoice('As soon as possible', emoji: 'hourglass'),
          refChoice('No rush, just learning', emoji: 'herb'),
        ],
      ),
      OnboardingStep.tryingDuration => ChoiceScreen(
        title: 'How long have\nyou been trying?',
        selected: d.tryingDuration,
        onSelect: (v) => _update(() => d.tryingDuration = v),
        choices: [
          for (final v in const [
            'Just starting',
            'Under 3 months',
            '3 to 6 months',
            '6 to 12 months',
            'Over a year',
          ])
            refChoice(v),
        ],
      ),
      OnboardingStep.dueDate => DueDateScreen(
        value: d.dueDate,
        onChanged: (v) => _update(() => d.dueDate = v),
      ),
      OnboardingStep.regularity => ChoiceScreen(
        title: 'Is your cycle\nregular?',
        subtitle: 'This changes how much we\ntrust the estimates.',
        selected: d.pattern,
        onSelect: (v) => _update(() => d.pattern = v),
        choices: [
          refChoice(
            Patterns.regular,
            emoji: 'regular',
            subtitle: 'About the same length each time',
            detail:
                'Great. We can estimate your next period from your cycle '
                'length, and the estimate improves as you log.',
          ),
          refChoice(
            Patterns.irregular,
            emoji: 'irregular',
            subtitle: 'The length changes by more than a few days',
            detail:
                'We will hold back on predictions at first and learn your '
                'rhythm from the periods you log.',
          ),
          refChoice(
            Patterns.none,
            emoji: 'moon',
            subtitle: 'For example after giving birth, or on some medicines',
            detail:
                'No problem. You can still log how you feel, and add a '
                'period whenever one comes.',
          ),
        ],
      ),
      OnboardingStep.lastPeriod => LastPeriodScreen(
        value: d.lastPeriod,
        periodLength: d.periodLength,
        onChanged: (v) => _update(() => d.lastPeriod = v),
      ),
      OnboardingStep.periodLength => PeriodLengthScreen(
        value: d.periodLength,
        onChanged: (v) => _update(() => d.periodLength = v),
      ),
      OnboardingStep.cycleLength => CycleLengthScreen(
        value: d.cycleLength,
        onChanged: (v) => _update(() => d.cycleLength = v),
      ),
      OnboardingStep.feel => FeelScreen(
        name: d.name,
        selected: d.symptoms,
        onToggle: (s) => _update(
          () =>
              d.symptoms.contains(s) ? d.symptoms.remove(s) : d.symptoms.add(s),
        ),
      ),
      OnboardingStep.reminders => RemindersScreen(
        value: d.remindersOptIn,
        onChanged: (v) => _update(() => d.remindersOptIn = v),
      ),
      OnboardingStep.assistant => const AssistantScreen(),
      OnboardingStep.ready => const AllSetScreen(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final moment = OnboardingDraft.isMoment(_step);
    final (count, total) = _draft.counterOf(_step);
    final (dotCount, dotIndex) = _dots;
    final skip = _skipLabel;
    return PopScope(
      canPop: _step == OnboardingStep.welcome,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_saving) _back();
      },
      child: Scaffold(
        backgroundColor: AppColors.cream,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const BlushBackground(),
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    children: [
                      if (!moment)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 6, 20, 4),
                          child: RefTopBar(
                            step: count,
                            total: total,
                            onBack: _back,
                          ),
                        ),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: LumaMotion.page,
                          switchInCurve: Curves.easeOutCubic,
                          switchOutCurve: Curves.easeIn,
                          transitionBuilder: (child, animation) {
                            final incoming = child.key == ValueKey(_step);
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween(
                                  begin: incoming
                                      ? Offset(0.08 * _direction, 0)
                                      : Offset.zero,
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: KeyedSubtree(
                            key: ValueKey(_step),
                            child: _body(),
                          ),
                        ),
                      ),
                      if (_step != OnboardingStep.greet)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(28, 10, 28, 8),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              LumaButton(
                                label: _label,
                                loading: _saving,
                                onPressed: !_canContinue
                                    ? null
                                    : _step == OnboardingStep.ready
                                    ? _finish
                                    : _next,
                              ),
                              if (skip != null)
                                RefSkipLink(label: skip, onPressed: _skip)
                              else
                                const SizedBox(height: 20),
                              const SizedBox(height: 6),
                              RefDots(count: dotCount, index: dotIndex),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
