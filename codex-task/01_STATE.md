# LUMA: state on 2026-12-01 (branch `codex-continue-work`, commit 9813702)

## Continuation on Windows (2026-12-01)

- Premium foundation and coming-soon screen implemented; purchase remains
  disabled (`PREMIUM_SALES_ENABLED=false`) while paid features, products and
  public legal URLs are pending. Owner explicitly deferred RevenueCat and URLs.
- Uses `purchases_flutter` / `purchases_ui_flutter` 12.1.0; Android minSdk 24;
  env template documents the public billing keys and legal configuration.
- Flutter 3.47.5 installed separately at
  `C:/Users/AdMin/.cache/luma-flutter-3.47.5/bin/flutter.bat`; system Flutter is
  older, so use the explicit path on this PC.
- Analyze clean; 126 permanent tests pass. Three real-font Premium renders
  reviewed. Native Android build ongoing; iOS remains a macOS/Codemagic check.
- Premium task remains unchecked for external setup/native validation.
  Continue with calendar Edit period after the current validation.

## The product

- A warm, premium cycle tracker. The one feature: open the app → cycle day,
  phase and next-period estimate at a glance, and ask the AI "why do I feel
  like this today?" (education only, never diagnosis).
- Audience: women 18–40. Markets: US, France, Morocco.
- Freemium (decided): tracking free; expanded AI, advanced insights and weekly
  AI reports are Premium. $7.99/month, $39.99/year, 7-day free trial.
- "LUMA" is a working name (trademark not checked).
- Rule from user research (`design/FLO_PAIN_POINTS.md`): beat Flo on privacy,
  honest predictions, an honest paywall, easy export, no notification spam.

## Stack

- Flutter **3.47.5** (pinned in `.fvmrc`; use `fvm flutter` or
  `~/fvm/versions/3.47.5/bin/flutter`).
- Liquid Glass UI: `g1455` (GlassHost in `lib/app/app.dart`, GlassSwitch,
  showGlassSheet…).
- Local storage: `shared_preferences` via `PreferencesAppRepository`.
- Supabase: project ref `xndkmsfyknpvqnwprxev` ("luma"). The client starts in
  `lib/data/remote/supabase_setup.dart` only when `env/dev.json` is passed
  (`--dart-define-from-file=env/dev.json`). Without it the app runs offline.
  The CLI is linked from `supabase/` (use `npx supabase@3.4.0 …` with
  `</dev/null`, see LESSONS.md).
- Notifications: `flutter_local_notifications` **22.3.3** (pinned: 23 needs
  AGP 9.1 + SDK 37), `timezone`, `flutter_timezone`.
- Export: `share_plus`.
- iOS builds run on Codemagic (Flutter 3.47.5; needs `SUPABASE_URL` and
  `SUPABASE_PUBLISHABLE_KEY` env vars written to `env/dev.json` in a pre-build
  script). On a Mac you can also build and run iOS locally (simulator
  "iPhone 17 Pro" was used).

## Architecture (clean, feature-first)

```
lib/
  app/                 CycleApp (MaterialApp + GlassHost), shell with tab bar
  core/
    config/env.dart    build-time env (Supabase)
    design_system/     ALL shared UI: LumaButton, LumaPressable, LumaIconButton,
                       LumaGlass, lumaFrost(), BlushBackground, LumaMonthCalendar,
                       LumaDateField, LumaEmoji, AnimatedArt, StaggerIn, PetalRing…
    theme/             AppColors, AppText, AppSpacing, AppRadii, phase copy
    widgets/           LumaCard, PhaseBadge, pickPeriodStart (glass calendar)
  domain/
    entities/          AppData, DayLog (+ option lists), ReminderSettings
    services/          CycleEngine (+ PeriodWindow / Confidence), reminder_planner
  data/
    repositories/      PreferencesAppRepository (prefs keys, JSON)
    export/            buildLogsCsv, buildFullJson
    notifications/     ReminderScheduler (Local / Noop)
    remote/            initSupabase
  application/         AppState (ChangeNotifier), ReminderSync
  features/
    onboarding/        v6 flow: draft (branching steps), reference_kit (Ref*
                       widgets), reference_screens, question_screens
    today/             home_screen + widgets (next_period_card, daily_plan,
                       pregnancy_overview)
    day_log/           day_sheet (glass log sheet) + log_widgets
    calendar/          calendar_screen (v2)
    insights/          insights_screen (old style, see tasks)
    advice/            articles library (20 articles in data/articles.dart)
    messages/          messages_screen (placeholder hub, see tasks)
    settings/          settings_screen (old style) + reminders_screen
    splash/            launch_gate, splash_bloom
supabase/migrations/   init_backup_schema, lock_rls_auto_enable, day_log_v2
test/                  112 tests, all passing on 2026-12-01
```

## What is built (and verified)

| Area | Status |
|---|---|
| Splash | Done |
| Onboarding v6 | Done: 8 reference screens + privacy consent, name + greeting, focus/goals, trying questions, due date, regularity, period length, first log, reminders opt-in, AI intro, all set. Branching in `OnboardingDraft.steps`. DESIGN.md 15. |
| Today | Done: week strip, petal ring, honest headline (window-aware), shortcuts, **Next period card** (window + confidence + timeline + "How we estimate"), daily plan, phase card. DESIGN.md 18. |
| Daily log | Done: Flo-like sheet with search, editable categories, 12 categories incl. custom pills, water, weight/temperature wheels with kg/lb °C/°F. DESIGN.md 17. |
| Calendar | Done v2: continuous capsules, ovulation disc, "may start" window, day card, stats, year view. DESIGN.md 19. |
| Articles | Done: 20 original articles, search, categories, saved, reader. DESIGN.md 16. Medical facts need a human review. |
| Reminders | Done: all off by default, permission only on opt-in, discreet text + preview, local scheduling, re-plans when a period is logged. DESIGN.md 20. Not yet seen firing on a real iPhone. |
| Export | Done: Settings → Export my data (CSV + JSON via share sheet). |
| Supabase | Done: env, client init, tables `profiles`, `period_starts`, `day_logs` with RLS (owner-only), advisors clean. **No sign-in and no sync yet.** |
| Insights | Old style (works, not redesigned). |
| Messages tab | Placeholder hub, no chat yet. |
| Settings | Works, partly old Material style. |
| Premium / paywall | **Not started.** |
| AI assistant | **Not started** (provider not chosen). |
| Accounts / sync | **Not started** (decided: Apple + Google + email, optional backup). |
| Localization FR / AR | **Not started.** |
| App lock (Face ID) | **Not started.** |

## Where we stopped

The last finished task was **Reminders**. The owner then asked to run the app
on the iPhone 17 Pro simulator (works; Supabase init logged as completed),
pushed everything, merged into `main` and created `codex-continue-work`.
The next planned task was **Premium (RevenueCat)**: see `02_NEXT_TASKS.md`.

## Commands

```
fvm flutter pub get
fvm flutter analyze                     # must say "No issues found!"
fvm flutter test                        # all must pass
fvm flutter run -d <device> --dart-define-from-file=env/dev.json
fvm flutter build apk --debug           # after adding a plugin
fvm flutter build ios --simulator --debug
dart format <only the files you touched>
```

`env/dev.json` is not in git. Copy `env/example.json` and ask the owner for
the publishable key (it is safe in the app; the secret key is not).
