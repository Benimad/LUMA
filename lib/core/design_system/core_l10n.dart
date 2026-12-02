import 'package:flutter/widgets.dart';

import 'package:cycle_app/l10n/l10n.dart';

/// Strings for shared components. Falls back to English when a widget is
/// shown without the app's localizations (isolated widget tests).
AppLocalizations coreL10n(BuildContext context) =>
    Localizations.of<AppLocalizations>(context, AppLocalizations) ??
    lookupAppLocalizations(const Locale('en'));

/// True when the layout runs right to left (Arabic).
bool isRtl(BuildContext context) =>
    Directionality.maybeOf(context) == TextDirection.rtl;
