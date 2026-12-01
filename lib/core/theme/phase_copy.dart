// Phase names and short insight copy. Voice rules: design/DESIGN.md section 7.
// Colors for phases live in AppPhase (app_theme.dart), not here.

import 'package:cycle_app/domain/services/cycle_engine.dart';

/// Short phase name for badges and the ring centre.
String phaseLabel(Phase p) => switch (p) {
  Phase.menstruation => 'Period',
  Phase.follicular => 'Follicular phase',
  Phase.fertile => 'Fertile window (estimate)',
  Phase.ovulation => 'Ovulation (estimate)',
  Phase.luteal => 'Luteal phase',
};

/// Two-line insight for the Today card. Predictions always say "estimate".
String phaseHint(Phase p) => switch (p) {
  Phase.menstruation =>
    'Energy is often lower during a period. Rest and warmth can ease cramps.',
  Phase.follicular => 'Many people feel more energy now as estrogen rises.',
  Phase.fertile =>
    'This is your estimated fertile window. Not a method of contraception.',
  Phase.ovulation =>
    'Ovulation may happen around today. This is an estimate, not a method '
        'of contraception.',
  Phase.luteal =>
    'Energy often dips in the days before a period. Earlier nights can help.',
};
