import 'dart:ui' show Locale;

import 'package:flutter/widgets.dart' show BuildContext;

import 'package:cycle_app/l10n/generated/app_localizations.dart';

export 'package:cycle_app/l10n/generated/app_localizations.dart';
export 'package:cycle_app/l10n/labels.dart';

/// `context.l10n.someKey` anywhere under the MaterialApp.
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Languages Petaly ships, in the order of the language sheet.
const supportedLanguageCodes = ['en', 'fr', 'es', 'de', 'it', 'nb', 'ar'];

/// Each language in its own name (never translated).
const languageNames = {
  'en': 'English',
  'fr': 'Français',
  'es': 'Español',
  'de': 'Deutsch',
  'it': 'Italiano',
  'nb': 'Norsk',
  'ar': 'العربية',
};

/// The language to use for the phone's [device] locales: the first one we
/// support (Norwegian "no" / "nn" map to "nb"), else English.
Locale resolveAppLocale(Iterable<Locale>? device) {
  for (final l in device ?? const <Locale>[]) {
    final code = switch (l.languageCode) {
      'no' || 'nn' => 'nb',
      final c => c,
    };
    if (supportedLanguageCodes.contains(code)) return Locale(code);
  }
  return const Locale('en');
}
