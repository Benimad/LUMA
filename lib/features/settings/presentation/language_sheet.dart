import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/l10n/l10n.dart';

const _title = Color(0xFF5A1F3D);
const _body = Color(0xFF654A5A);
const _rose = Color(0xFFE07A98);

/// The current choice as shown in Settings: a language name, or
/// "Phone language".
String languageChoiceLabel(BuildContext context, AppState state) =>
    state.localeCode == null
    ? context.l10n.settingsLanguageSystem
    : languageNames[state.localeCode] ?? state.localeCode!;

/// Language sheet (pattern from nodo): "Phone language" follows the device;
/// every other row names the language in its own language.
Future<void> showLanguageSheet(BuildContext context, AppState state) {
  return g.showGlassSheet<void>(
    context: context,
    builder: (context) {
      final l = context.l10n;
      final device = resolveAppLocale(
        WidgetsBinding.instance.platformDispatcher.locales,
      ).languageCode;
      Widget row({
        required String label,
        String? hint,
        required bool selected,
        required String? code,
      }) => Semantics(
        button: true,
        selected: selected,
        label: label,
        excludeSemantics: true,
        child: LumaPressable(
          pressedScale: 0.98,
          onPressed: () async {
            HapticFeedback.selectionClick();
            await state.setLocale(code);
            if (context.mounted) Navigator.of(context).pop();
          },
          child: Container(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 13, 14, 13),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: lumaFrost(radius: 16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: AppText.label.copyWith(color: _title)),
                      if (hint != null)
                        Text(
                          hint,
                          style: AppText.caption.copyWith(color: _body),
                        ),
                    ],
                  ),
                ),
                AnimatedScale(
                  scale: selected ? 1 : 0,
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOutBack,
                  child: const Icon(
                    PhosphorIconsFill.checkCircle,
                    color: _rose,
                    size: 22,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      // Transparent Material: text styles need one (no yellow underline).
      return Material(
        type: MaterialType.transparency,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l.settingsLanguageSheetTitle,
                    textAlign: TextAlign.center,
                    style: AppText.hero.copyWith(fontSize: 22),
                  ),
                  const SizedBox(height: 14),
                  row(
                    label: l.settingsLanguageSystem,
                    hint: l.settingsLanguageSystemHint(
                      languageNames[device] ?? device,
                    ),
                    selected: state.localeCode == null,
                    code: null,
                  ),
                  for (final code in supportedLanguageCodes)
                    row(
                      label: languageNames[code]!,
                      selected: state.localeCode == code,
                      code: code,
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
