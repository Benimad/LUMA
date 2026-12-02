// Phase names and short insight copy. Voice rules: design/DESIGN.md section 7.
// Colors for phases live in AppPhase (app_theme.dart), not here.
// Strings: lib/l10n/parts/today.json (keys `phase…`).

import 'package:flutter/widgets.dart';

import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// The app's strings, or English when a widget is pumped on its own (tests
/// that build a bare MaterialApp without the localization delegates).
AppLocalizations l10nOf(BuildContext context) =>
    Localizations.of<AppLocalizations>(context, AppLocalizations) ??
    lookupAppLocalizations(const Locale('en'));

/// Phase name for badges and the ring centre, in the app language.
String phaseLabelL10n(AppLocalizations l, Phase p) => switch (p) {
  Phase.menstruation => l.phasePeriod,
  Phase.follicular => l.phaseFollicular,
  Phase.fertile => l.phaseFertile,
  Phase.ovulation => l.phaseOvulation,
  Phase.luteal => l.phaseLuteal,
};

/// Phase name without the "(estimate)" note, for tight spots.
String phaseShortLabelL10n(AppLocalizations l, Phase p) => switch (p) {
  Phase.fertile => l.phaseShortFertile,
  Phase.ovulation => l.phaseShortOvulation,
  _ => phaseLabelL10n(l, p),
};

/// Two-line insight for the Today card. Predictions always say "estimate".
String phaseHintL10n(AppLocalizations l, Phase p) => switch (p) {
  Phase.menstruation => l.phaseHintMenstruation,
  Phase.follicular => l.phaseHintFollicular,
  Phase.fertile => l.phaseHintFertile,
  Phase.ovulation => l.phaseHintOvulation,
  Phase.luteal => l.phaseHintLuteal,
};

/// English phase name (kept for callers outside the localized screens).
String phaseLabel(Phase p) =>
    phaseLabelL10n(lookupAppLocalizations(const Locale('en')), p);

/// English insight (kept for callers outside the localized screens).
String phaseHint(Phase p) =>
    phaseHintL10n(lookupAppLocalizations(const Locale('en')), p);
