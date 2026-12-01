import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_kit.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_screens.dart';

/// First-run setup: the 8 screens of design/reference_onboarding_v5.png.
/// Nothing is saved until "Go to My Dashboard".
class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key, required this.state});

  final AppState state;

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final _draft = OnboardingDraft();
  int _index = 0;
  int _direction = 1;
  bool _saving = false;

  OnboardingStep get _step => OnboardingDraft.steps[_index];

  void _go(int delta) {
    final target = _index + delta;
    if (target < 0 || target >= OnboardingDraft.steps.length) return;
    setState(() {
      _direction = delta;
      _index = target;
    });
  }

  void _next() => _go(1);
  void _back() => _go(-1);
  void _update(VoidCallback change) => setState(change);

  void _skip() {
    switch (_step) {
      case OnboardingStep.lastPeriod:
        _draft.lastPeriod = null;
      case OnboardingStep.reminders:
        _draft.remindersOptIn = false;
      default:
    }
    _next();
  }

  bool get _canContinue => switch (_step) {
    OnboardingStep.lastPeriod => _draft.lastPeriod != null,
    _ => true,
  };

  String get _label => switch (_step) {
    OnboardingStep.welcome => 'Get Started',
    OnboardingStep.ready => 'Go to My Dashboard',
    _ => 'Continue',
  };

  /// Page dots as drawn in the reference.
  (int, int) get _dots => switch (_step) {
    OnboardingStep.welcome => (3, 0),
    OnboardingStep.ready => (3, 2),
    OnboardingStep.lastPeriod => (4, 0),
    OnboardingStep.cycleLength ||
    OnboardingStep.goals ||
    OnboardingStep.reminders => (4, 1),
    _ => (4, 2),
  };

  Future<void> _finish() async {
    if (_saving) return;
    setState(() => _saving = true);
    final d = _draft;
    try {
      await widget.state.completeOnboarding(
        lastPeriod: d.savedStart,
        goal: d.goal,
        energyMode: d.energyMode,
        cycle: d.cycleLength,
        period: d.periodLength,
        remindersOptIn: d.remindersOptIn,
        healthGoals: [
          for (final g in HealthGoals.all)
            if (d.goals.contains(g)) g,
        ],
      );
      HapticFeedback.mediumImpact();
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
      OnboardingStep.lastPeriod => LastPeriodScreen(
        value: d.lastPeriod,
        periodLength: d.periodLength,
        onChanged: (v) => _update(() => d.lastPeriod = v),
      ),
      OnboardingStep.cycleLength => CycleLengthScreen(
        value: d.cycleLength,
        onChanged: (v) => _update(() => d.cycleLength = v),
      ),
      OnboardingStep.goals => GoalsScreen(
        selected: d.goals,
        onToggle: (g) => _update(
          () => d.goals.contains(g) ? d.goals.remove(g) : d.goals.add(g),
        ),
      ),
      OnboardingStep.reminders => RemindersScreen(
        value: d.remindersOptIn,
        onChanged: (v) => _update(() => d.remindersOptIn = v),
      ),
      OnboardingStep.focus => FocusScreen(
        value: d.focus,
        onChanged: (v) => _update(() => d.focus = v),
      ),
      OnboardingStep.assistant => const AssistantScreen(),
      OnboardingStep.ready => const AllSetScreen(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final counter = OnboardingDraft.counterOf(_step);
    final optional = counter != null;
    final (dotCount, dotIndex) = _dots;
    return PopScope(
      canPop: _index == 0,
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
                      if (counter != null)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 6, 20, 4),
                          child: RefTopBar(step: counter, onBack: _back),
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
                            if (optional)
                              RefSkipLink(
                                label: 'Skip for now',
                                onPressed: _skip,
                              )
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
