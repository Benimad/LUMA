# Petaly: project instructions

Full product brief: `design/BRIEF.md`. Design system: `design/DESIGN.md`.

## The app

- Idea: a warm, premium cycle tracker with an AI assistant that explains your own logged patterns (education only, never diagnosis).
- Audience: women 18-40 - Markets: global (start: US / France / Morocco)
- The one feature: open the app -> see your cycle day, phase and next-period estimate at a glance, and ask the AI "why do I feel like this today?".
- Price (decided 2026-11-28): monthly $7.99 and annual $39.99 with a 7-day free trial. Freemium: tracking is free; expanded AI, advanced insights and weekly AI reports are Premium.
- Name decided 2026-12-03: **Petaly**, bundle id `com.petaly.cycle.tracker` (widget `.PetalyWidget`, App Group `group.com.petaly.cycle.tracker`, deep link `petaly://auth-callback`). It replaced the working name LUMA, which was taken in the App Store (4 period apps). Code identifiers keep the `Luma` prefix (`LumaButton`, `lumaFrost`…): internal, never shown to users. Still to do: trademark checks (USPTO, EUIPO, INPI, OMPIC) and "Petala: Cycle Tracker" is a close existing app (one letter away).

## Stack

- Flutter (Dart). iOS + Android.
- Supabase (auth, Postgres with RLS on every private table, Edge Functions). Decided 2026-11-28.
- RevenueCat (`purchases_flutter`, `purchases_ui_flutter`) for subscriptions and the paywall.
- AI calls go through a Supabase Edge Function in `supabase/functions/`. API keys never go in the app. AI provider (decided 2026-12-09, replaces NVIDIA): Google's Gemini API (OpenAI-compatible endpoint `generativelanguage.googleapis.com/v1beta/openai`, model `gemma-4-26b-a4b-it`) through the `ask` function. Gemma 4 always thinks first (about 30 s per answer, cannot be turned off). On the free tier Google may use prompts to improve its products, so move to a paid (billing-enabled) key before launch. Switching only changes the Supabase secrets `AI_API_KEY`, `AI_BASE_URL` and `AI_MODEL`, not the app.
- Never copy Flo or any other app's name, logo, assets or copy.
- The developer is on Windows with no Mac. iOS builds run on Codemagic (a Mac in the cloud) and go to TestFlight; testing happens on a real iPhone.
- Day-to-day UI work runs in Chrome or on an Android emulator.

## Commands

- Flutter version: **3.47.5** (`.fvmrc`; g1455 Liquid Glass needs it). Use `fvm flutter …` or `~/fvm/versions/3.47.5/bin/flutter`. Codemagic must build with 3.47.5 too.
- Run in Chrome: `flutter run -d chrome --dart-define-from-file=env/dev.json` (or pick the Android emulator with `flutter devices`). Without the env file the app runs offline (no Supabase).
- Env: `env/dev.json` (gitignored; template `env/example.json`) holds only `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY`. The secret key and the database password never go in the app or the repo. Supabase project ref: `xndkmsfyknpvqnwprxev` ("luma").
- Checks after every change: `flutter analyze`, then `flutter test` when tests exist
- Languages: en, fr, es, de, it, nb, ar (RTL). Texts live in `lib/l10n/parts/<area>.json` (all languages side by side); never edit the `.arb` files or `lib/l10n/generated/`. After changing a part: `~/fvm/versions/3.47.5/bin/dart run tool/build_l10n.dart && fvm flutter gen-l10n`. Rules, tone and terms: `lib/l10n/GLOSSARY.md`. Stored values stay English; translate only at display (`lib/l10n/labels.dart`).
- Format: `dart format .`
- Dependencies: `flutter pub get`
- iOS build: push to the repository connected to Codemagic, which signs the app and uploads it to TestFlight. Codemagic needs `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` as environment variables, written to `env/dev.json` in a pre-build script, and the build passes `--dart-define-from-file=env/dev.json`.

## The team and the order

Work in this order. Don't start a step while the step before it is failing.

1. Design: the `ui-ux-designer` subagent writes or updates `design/DESIGN.md` and `lib/theme/app_theme.dart` before any new screen.
2. Build: the `app-coder` subagent makes one small change at a time, following DESIGN.md.
3. Test: the `qa-tester` subagent runs after every feature or fix. If it reports a failure, fix it before building anything new.
4. Store check: the `app-review-guard` subagent audits the app and the metadata before every submission and after any rejection.

## Decisions that belong to the user

Stop and ask before you: change the idea or the one feature, name the app, set or change prices, add a paid service, submit anything to Apple, or delete files.

## Rules

- Keep changes small, and run `flutter analyze` after each one.
- Before the first photo upload, explain in one sentence that the photo goes to the AI provider (Google today), and ask for permission.
- `ios/Runner/Info.plist` has clear purpose strings for the camera and the photo library.
- Restore purchases, the privacy policy and the terms are always reachable from the app.
- No placeholder text or dead links in anything sent to Apple.
- Every screen handles loading, error and empty states in plain words.
- Reply to the user in their language (Darija, French or English). Keep code, commands and file names in English.

## Lessons

Read `LESSONS.md` at the start of every session. After any bug that reached the user, any failed test, or any App Store rejection, add one line to it: the rule that would have prevented it.
