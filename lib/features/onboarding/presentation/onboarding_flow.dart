import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/greet_step.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/question_steps.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/ready_step.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/welcome_step.dart';

/// First-run setup (design/DESIGN.md 8.1). One question per page, a
/// progress bar, back and skip. Nothing is saved until "Open Today".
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
  int get _index => _steps.indexOf(_step);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _go(int delta) {
    FocusScope.of(context).unfocus();
    var target = _index + delta;
    // The greeting plays once, going forward only.
    if (delta < 0 && target >= 0 && _steps[target] == OnboardingStep.greet) {
      target--;
    }
    if (target < 0 || target >= _steps.length) return;
    setState(() {
      _direction = delta;
      _step = _steps[target];
    });
  }

  void _next() => _go(1);
  void _back() => _go(-1);

  void _update(VoidCallback change) => setState(change);

  void _skip() {
    switch (_step) {
      case OnboardingStep.name:
        _name.clear();
      case OnboardingStep.tryingFeeling:
        _draft.tryingFeeling = '';
      case OnboardingStep.tryingTiming:
        _draft.tryingTiming = '';
      case OnboardingStep.tryingDuration:
        _draft.tryingDuration = '';
      case OnboardingStep.dueDate:
        _draft.dueDate = null;
      case OnboardingStep.feel:
        _draft.symptoms.clear();
      default:
    }
    _next();
  }

  bool get _canSkip => const {
    OnboardingStep.name,
    OnboardingStep.tryingFeeling,
    OnboardingStep.tryingTiming,
    OnboardingStep.tryingDuration,
    OnboardingStep.dueDate,
    OnboardingStep.feel,
  }.contains(_step);

  bool get _canContinue => switch (_step) {
    OnboardingStep.privacy => _draft.agreed,
    OnboardingStep.goal => _draft.goal != null,
    OnboardingStep.regularity => _draft.pattern != null,
    OnboardingStep.lastPeriod => _draft.lastPeriod != null,
    _ => true,
  };

  String get _primaryLabel => switch (_step) {
    OnboardingStep.privacy => 'I agree',
    OnboardingStep.ready => 'Open Today',
    _ => 'Next',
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
        goal: d.goal!,
        tryingFeeling: d.isTrying ? d.tryingFeeling : '',
        tryingTiming: d.isTrying ? d.tryingTiming : '',
        tryingDuration: d.isTrying ? d.tryingDuration : '',
        dueDate: d.isPregnancy ? d.dueDate : null,
        energyMode: d.energyMode,
        cycle: d.cycleLength,
        period: d.periodLength,
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Couldn't save your answers. Try again.")),
      );
    }
  }

  // -------------------------------------------------------------------------

  Widget _body() {
    final d = _draft;
    return switch (_step) {
      OnboardingStep.welcome || OnboardingStep.greet => const SizedBox.shrink(),
      OnboardingStep.privacy => PrivacyStep(
        agreed: d.agreed,
        onAgree: (v) => _update(() => d.agreed = v),
      ),
      OnboardingStep.name => NameStep(controller: _name, onSubmitted: _next),
      OnboardingStep.goal => GoalStep(
        goal: d.goal,
        onSelect: (v) => _update(() => d.goal = v),
      ),
      OnboardingStep.tryingFeeling => ChoiceStep(
        title: 'How do you feel about trying?',
        hint: 'Any answer is okay. It helps us choose the right tone.',
        selected: d.tryingFeeling,
        onSelect: (v) => _update(() => d.tryingFeeling = v),
        choices: [
          choice(
            'Excited',
            detail:
                'Lovely. We will show your fertile window estimates and '
                'explain each phase as you go.',
            icon: PhosphorIconsDuotone.smiley,
            tint: AppColors.phaseFollicular,
          ),
          choice(
            'A little unsure',
            detail:
                'That is very common. We will keep things simple and '
                'explain what each day of your cycle means.',
            icon: PhosphorIconsDuotone.smileyMeh,
            tint: AppColors.phaseFertile,
          ),
          choice(
            'Worried or stressed',
            detail:
                'You are not alone. Stress is common when trying. LUMA '
                'keeps the focus on calm, clear information.',
            icon: PhosphorIconsDuotone.cloudRain,
            tint: AppColors.peach,
          ),
          choice(
            'A mix of feelings',
            detail:
                'All of it is valid. You can log how you feel each day '
                'and see how it changes with your cycle.',
            icon: PhosphorIconsDuotone.waveform,
            tint: AppColors.phaseLuteal,
          ),
        ],
      ),
      OnboardingStep.tryingTiming => ChoiceStep(
        title: 'When would you like to conceive?',
        selected: d.tryingTiming,
        onSelect: (v) => _update(() => d.tryingTiming = v),
        choices: [
          choice(
            'As soon as possible',
            icon: PhosphorIconsDuotone.hourglassMedium,
            tint: AppColors.peach,
          ),
          choice(
            'No rush, just learning',
            icon: PhosphorIconsDuotone.leaf,
            tint: AppColors.phaseLuteal,
          ),
        ],
      ),
      OnboardingStep.tryingDuration => ChoiceStep(
        title: 'How long have you been trying?',
        selected: d.tryingDuration,
        onSelect: (v) => _update(() => d.tryingDuration = v),
        choices: [
          for (final v in [
            'Just starting',
            'Under 3 months',
            '3 to 6 months',
            '6 to 12 months',
            'Over a year',
          ])
            choice(v),
        ],
      ),
      OnboardingStep.dueDate => DueDateStep(
        dueDate: d.dueDate,
        onSelect: (v) => _update(() => d.dueDate = v),
      ),
      OnboardingStep.regularity => ChoiceStep(
        title: 'Is your cycle regular?',
        hint: 'This changes how much we trust the estimates.',
        selected: d.pattern,
        onSelect: (v) => _update(() => d.pattern = v),
        choices: [
          choice(
            Patterns.regular,
            subtitle: 'About the same length each time',
            detail:
                'Great. We can estimate your next period from your '
                'cycle length, and the estimate improves as you log.',
            icon: PhosphorIconsDuotone.calendarCheck,
            tint: AppColors.phaseLuteal,
          ),
          choice(
            Patterns.irregular,
            subtitle: 'The length changes by more than a few days',
            detail:
                'We will hold back on predictions at first and learn '
                'your rhythm from the periods you log.',
            icon: PhosphorIconsDuotone.waveform,
            tint: AppColors.phaseFollicular,
          ),
          choice(
            Patterns.none,
            subtitle: 'For example after giving birth, or on some medicines',
            detail:
                'No problem. You can still log how you feel, and add a '
                'period whenever one comes.',
            icon: PhosphorIconsDuotone.moon,
            tint: AppColors.phaseFertile,
          ),
        ],
      ),
      OnboardingStep.lastPeriod => LastPeriodStep(
        start: d.lastPeriod,
        periodLength: d.periodLength,
        onSelect: (v) => _update(() => d.lastPeriod = v),
      ),
      OnboardingStep.periodLength => LengthStep(
        label: 'PERIOD LENGTH',
        title: 'How many days does your period last?',
        hint: 'Count the days with any bleeding.',
        min: 2,
        max: 10,
        value: d.periodLength,
        onChanged: (v) => _update(() => d.periodLength = v),
      ),
      OnboardingStep.cycleLength => LengthStep(
        label: 'CYCLE LENGTH',
        title: 'How long is your cycle, usually?',
        hint:
            'From the first day of one period to the first day of the next. '
            'Many people are between 24 and 35 days.',
        min: 21,
        max: 45,
        value: d.cycleLength,
        onChanged: (v) => _update(() => d.cycleLength = v),
      ),
      OnboardingStep.feel => FeelStep(
        name: d.name,
        symptoms: d.symptoms,
        onToggle: (s) => _update(
          () =>
              d.symptoms.contains(s) ? d.symptoms.remove(s) : d.symptoms.add(s),
        ),
        onFeelGood: () {
          d.symptoms.clear();
          _next();
        },
      ),
      OnboardingStep.ready => ReadyStep(draft: d),
    };
  }

  Widget? _secondary() => switch (_step) {
    OnboardingStep.lastPeriod => LumaButton.text(
      label: "I don't remember",
      expand: true,
      onPressed: () {
        _draft.lastPeriod = null;
        _next();
      },
    ),
    OnboardingStep.cycleLength => LumaButton.text(
      label: "I'm not sure",
      expand: true,
      onPressed: () {
        _draft.cycleLength = 28;
        _next();
      },
    ),
    _ => null,
  };

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _index <= 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_saving) _back();
      },
      child: Scaffold(
        backgroundColor: AppColors.cream,
        body: AnimatedSwitcher(
          duration: LumaMotion.page,
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeIn,
          // Same wrapper shape for incoming and outgoing pages, so a page
          // is never rebuilt from scratch mid-transition. Only the incoming
          // page slides; the outgoing one just fades.
          transitionBuilder: (child, animation) {
            final incoming = child.key == ValueKey(_step);
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween(
                  begin: incoming ? Offset(0.08 * _direction, 0) : Offset.zero,
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: KeyedSubtree(
            key: ValueKey(_step),
            child: switch (_step) {
              OnboardingStep.welcome => WelcomeStep(onStart: _next),
              OnboardingStep.greet => GreetStep(
                name: _draft.name,
                onDone: _next,
              ),
              _ => _page(),
            },
          ),
        ),
      ),
    );
  }

  Widget _page() {
    final secondary = _secondary();
    final isReady = _step == OnboardingStep.ready;
    final section = OnboardingDraft.sectionOf(_step) ?? 0;
    return Stack(
      fit: StackFit.expand,
      children: [
        AuroraBackground(
          strength: isReady ? AuroraStrength.full : AuroraStrength.top,
        ),
        _content(secondary, isReady, section),
      ],
    );
  }

  Widget _content(Widget? secondary, bool isReady, int section) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screen,
                  AppSpacing.sm,
                  AppSpacing.screen,
                  0,
                ),
                child: Row(
                  children: [
                    LumaIconButton(
                      icon: PhosphorIconsRegular.caretLeft,
                      semanticLabel: 'Back',
                      onPressed: _saving ? null : _back,
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: LumaSegmentedProgress(
                        segments: OnboardingDraft.sections.length,
                        current: section,
                        fraction: _draft.fractionInSection(_step),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    SizedBox(
                      width: 72,
                      child: _canSkip
                          ? LumaButton.text(label: 'Skip', onPressed: _skip)
                          : null,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screen,
                    AppSpacing.xl,
                    AppSpacing.screen,
                    AppSpacing.xl,
                  ),
                  children: [
                    if (!isReady) ...[
                      Text(
                        OnboardingDraft.sections[section].toUpperCase(),
                        style: AppText.eyebrow,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                    _body(),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screen,
                  AppSpacing.sm,
                  AppSpacing.screen,
                  AppSpacing.lg,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    LumaButton(
                      label: _primaryLabel,
                      loading: _saving,
                      onPressed: _canContinue
                          ? (isReady ? _finish : _next)
                          : null,
                    ),
                    if (secondary != null) ...[
                      const SizedBox(height: AppSpacing.xs),
                      secondary,
                    ],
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
