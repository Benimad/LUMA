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
import 'package:cycle_app/l10n/l10n.dart';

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
    OnboardingStep.lastPeriod => context.l10n.onbSkipDontRemember,
    OnboardingStep.cycleLength => context.l10n.onbSkipNotSure,
    OnboardingStep.feel => context.l10n.onbSkipFeelGood,
    _ => context.l10n.commonSkipForNow,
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
    OnboardingStep.welcome => context.l10n.onbGetStarted,
    OnboardingStep.privacy => context.l10n.onbIAgree,
    OnboardingStep.ready => context.l10n.onbGoToDashboard,
    _ => context.l10n.commonContinue,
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
      showLumaToast(context, context.l10n.onbSaveError, kind: ToastKind.error);
    }
  }

  Widget _body() {
    final d = _draft;
    final l = context.l10n;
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
        title: l.onbFeelingTitle,
        subtitle: l.onbFeelingSubtitle,
        selected: d.tryingFeeling,
        onSelect: (v) => _update(() => d.tryingFeeling = v),
        choices: [
          refChoice(
            'Excited',
            label: l.onbFeelingExcited,
            emoji: 'smiling',
            detail: l.onbFeelingExcitedDetail,
          ),
          refChoice(
            'A little unsure',
            label: l.onbFeelingUnsure,
            emoji: 'thinking',
            detail: l.onbFeelingUnsureDetail,
          ),
          refChoice(
            'Worried or stressed',
            label: l.onbFeelingWorried,
            emoji: 'worried',
            detail: l.onbFeelingWorriedDetail,
          ),
          refChoice(
            'A mix of feelings',
            label: l.onbFeelingMixed,
            emoji: 'mixed',
            detail: l.onbFeelingMixedDetail,
          ),
        ],
      ),
      OnboardingStep.tryingTiming => ChoiceScreen(
        art: const RefEmojiArt(
          'hourglass',
          size: 130,
          illustration: 'art_trying',
        ),
        title: l.onbTimingTitle,
        selected: d.tryingTiming,
        onSelect: (v) => _update(() => d.tryingTiming = v),
        choices: [
          refChoice(
            'As soon as possible',
            label: l.onbTimingAsap,
            emoji: 'hourglass',
          ),
          refChoice(
            'No rush, just learning',
            label: l.onbTimingNoRush,
            emoji: 'herb',
          ),
        ],
      ),
      OnboardingStep.tryingDuration => ChoiceScreen(
        title: l.onbDurationTitle,
        selected: d.tryingDuration,
        onSelect: (v) => _update(() => d.tryingDuration = v),
        choices: [
          // Stored in English; shown translated.
          refChoice('Just starting', label: l.onbDurationStarting),
          refChoice('Under 3 months', label: l.onbDurationUnder3),
          refChoice('3 to 6 months', label: l.onbDuration3to6),
          refChoice('6 to 12 months', label: l.onbDuration6to12),
          refChoice('Over a year', label: l.onbDurationOverYear),
        ],
      ),
      OnboardingStep.dueDate => DueDateScreen(
        value: d.dueDate,
        onChanged: (v) => _update(() => d.dueDate = v),
      ),
      OnboardingStep.regularity => ChoiceScreen(
        title: l.onbRegularTitle,
        subtitle: l.onbRegularSubtitle,
        selected: d.pattern,
        onSelect: (v) => _update(() => d.pattern = v),
        choices: [
          for (final (value, emoji, hint, detail) in [
            (
              Patterns.regular,
              'regular',
              l.onbRegularRegularHint,
              l.onbRegularRegularDetail,
            ),
            (
              Patterns.irregular,
              'irregular',
              l.onbRegularIrregularHint,
              l.onbRegularIrregularDetail,
            ),
            (
              Patterns.none,
              'moon',
              l.onbRegularNoneHint,
              l.onbRegularNoneDetail,
            ),
          ])
            refChoice(
              value,
              label: patternLabel(l, value),
              emoji: emoji,
              subtitle: hint,
              detail: detail,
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
