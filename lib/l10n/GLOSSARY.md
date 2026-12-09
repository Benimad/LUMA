# Petaly translation glossary and rules

Languages: en (source), fr, es, de, it, nb (Norwegian Bokmål), ar (Arabic, RTL).

## How strings work

- Never edit `lib/l10n/app_*.arb` or `lib/l10n/generated/` by hand.
- Each area of the app has a part file in `lib/l10n/parts/<area>.json`:
  `{"key": {"en": "...", "fr": "...", "es": "...", "de": "...", "it": "...",
  "nb": "...", "ar": "...", "@": {"placeholders": {...}}}}`.
- Keys are camelCase and start with the area prefix (`onb`, `today`, `cal`,
  `log`, `set`, `rem`, `prem`, `adv`, `ins`, `msg`, `shell`, `core`,
  `notif`). Shared words are in `common.json` (`commonContinue`…), stored
  values in `labels.json` (use `moodLabel(l, key)`, `symptomLabel(l, v)`…
  from `package:cycle_app/l10n/l10n.dart`).
- Rebuild: `~/fvm/versions/3.47.5/bin/dart run tool/build_l10n.dart` then
  `~/fvm/versions/3.47.5/bin/flutter gen-l10n`.
- In widgets: `import 'package:cycle_app/l10n/l10n.dart';` then
  `context.l10n.key`. Placeholders: `"Day {day}"` with
  `"@": {"placeholders": {"day": {"type": "int"}}}`. Plurals: ICU
  `{count, plural, =1{1 day} other{{count} days}}`. Arabic plurals need the
  extra forms (zero, one, two, few, many, other).
- **Stored values never change** (DayLog symptoms, moods, goals, onboarding
  answers are saved in English). Translate only what is shown.
- Dates: use `DateFormat(pattern)` without a locale argument: the app sets
  `Intl.defaultLocale` to the app language.

## Tone

- Warm, calm, short, plain. Education only: estimates say "estimate".
- en/es/de/it/nb: informal "you" (tú, du, tu, du). fr: "vous".
  ar: Modern Standard Arabic, addressing a woman (feminine forms:
  اختاري، سجّلي).
- Keep "Petaly" and "Premium" untranslated. Prices are never translated here.

## Terms

| en | fr | es | de | it | nb | ar |
|---|---|---|---|---|---|---|
| period | règles | regla | Periode | ciclo / mestruazioni | mens | الدورة الشهرية |
| cycle | cycle | ciclo | Zyklus | ciclo | syklus | الدورة |
| fertile window | fenêtre fertile | ventana fértil | fruchtbares Fenster | finestra fertile | fruktbart vindu | فترة الخصوبة |
| ovulation | ovulation | ovulación | Eisprung | ovulazione | eggløsning | الإباضة |
| estimate | estimation | estimación | Schätzung | stima | anslag | تقدير |
| log (verb) | noter | registrar | eintragen | registrare | registrere | سجّلي |
| daily log | journal du jour | registro diario | Tageseintrag | diario del giorno | dagslogg | سجل اليوم |
| symptoms | symptômes | síntomas | Symptome | sintomi | symptomer | الأعراض |
| mood | humeur | estado de ánimo | Stimmung | umore | humør | المزاج |
| flow | flux | flujo | Blutung | flusso | blødning | النزيف |
| reminder | rappel | recordatorio | Erinnerung | promemoria | påminnelse | تذكير |
| Today (tab) | Aujourd'hui | Hoy | Heute | Oggi | I dag | اليوم |
| Calendar (tab) | Calendrier | Calendario | Kalender | Calendario | Kalender | التقويم |
| Insights (tab) | Analyses | Análisis | Einblicke | Analisi | Innsikt | الإحصاءات |
| Advice (tab) | Conseils | Consejos | Ratgeber | Consigli | Råd | نصائح |
| Messages (tab) | Messages | Mensajes | Nachrichten | Messaggi | Meldinger | الرسائل |
| Settings | Réglages | Ajustes | Einstellungen | Impostazioni | Innstillinger | الإعدادات |

## Right-to-left (Arabic)

- Use `EdgeInsetsDirectional` / `AlignmentDirectional` / `start`-`end`
  instead of left/right when the side matters.
- Arrow and chevron icons (`Ix.chevronLeft`, `Ix.arrowRight`, `Ix.undo`…)
  mirror **by themselves** in RTL (`Ix.mirror`): never swap chevronLeft /
  chevronRight by hand, or they point the wrong way. Only custom painters and hand-placed arrows need manual mirroring.
- Custom painters that depend on left/right (calendar capsules, timelines)
  must mirror in RTL.
- Check every screen rendered in Arabic (luma-visual-qa harness with
  `SharedPreferences` value `'locale': 'ar'`).
