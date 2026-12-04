# Next tasks, in order

Take the first unchecked task. Tick it (`[x]`) when every "Done when" line is
true. If a task needs an owner decision (see `05_OWNER_DECISIONS.md`) that is
still open, ask the question and continue with the next task.

---

## [ ] 1. Premium with RevenueCat (honest paywall)

Progress 2026-12-01: billing interface, RevenueCat adapter, explicit test fake,
entitlement state, honest coming-soon paywall, Settings actions and trial
reminder implemented. Flutter 3.47.5 analysis clean; 126 permanent tests pass;
three real-font renders reviewed (including small phone). Purchases disabled
by default until paid features, real products and legal URLs are ready. Owner
deferred D3/D5; do not ask again during development. Android native build in
progress; iOS simulator build still requires macOS/Codemagic. Keep unchecked
until all native validation and release configuration are complete.

Why: monetization; Flo users hate aggressive paywalls and trial charges
(`design/FLO_PAIN_POINTS.md` #1, #2).

- Add `purchases_flutter` and `purchases_ui_flutter` (check their Android
  compileSdk/AGP needs first; build apk + ios after adding).
- `lib/data/billing/`: a `BillingService` interface + RevenueCat
  implementation + a fake for tests. API keys come from `env/dev.json`
  (`REVENUECAT_IOS_KEY`, `REVENUECAT_ANDROID_KEY`); none in git.
- `AppState.isPremium` (entitlement `premium`), refreshed on launch and after
  purchase/restore.
- Free forever: tracking, predictions, the daily log, calendar, articles,
  reminders, export. Premium: expanded AI, advanced insights, weekly AI
  report (these can show a locked state with a clear "Premium" badge).
- Paywall screen in LUMA style (design rules): what you get (3–4 lines),
  monthly $7.99 and yearly $39.99 (shows "≈ $3.33/month"), "7-day free
  trial, then $39.99/year. Cancel anytime in Settings." in plain words,
  Restore purchases, Terms and Privacy links, close button always visible.
  Never shown more than once per session; never blocks logging.
- Settings: "LUMA Premium" row (status), "Restore purchases",
  "Manage subscription" (opens the store's subscription page).
- A local reminder 2 days before the trial ends, only if reminders are
  allowed ("Your free trial ends in 2 days. You won't be charged if you cancel
  before."), in discreet form if discreet text is on.

Done when: tests cover entitlement gating and the paywall copy; analyze clean;
both builds pass; screenshots checked; no key in git. Needs owner decision
D3 (RevenueCat account and product IDs) before testing real purchases; build
everything with the fake service first.

## [ ] 2. "Edit period" mode on the calendar

Why: the biggest calendar gap vs Flo.

- A pill "Edit period" on the calendar card. In edit mode each day shows a
  round check (filled rose = period day). Tapping toggles the day.
- Data: today a period is a start + a fixed length. Add explicit period days
  (e.g. `DayLog.flow > 0` marks a day; a start is a period day whose previous
  day is not). Keep `periodStarts` in sync and keep older data working
  (migration in `fromJson`, tests).
- "Done" saves and shows "Predictions updated" like the period-start flow.

Done when: tests for toggling, merging two ranges, removing the first day;
visual check in edit mode.

## [ ] 3. Soften the ring and phase when confidence is low

- Today's petal ring and phase label show a small "estimate" tag when
  `nextWindow.confidence` is learning/low or `varies` is true; the fertile and
  ovulation copy says "may be" instead of stating it.

Done when: widget tests for low vs high confidence copy.

## [ ] 4. Redesign Insights (v2)

- References style: cards with charts (cycle length history bars, period
  length, symptoms by phase, mood by phase, energy by phase line chart).
- Use the window/confidence engine; empty states in plain words; Premium
  badge on the advanced charts (task 1).

Done when: tests for the stats; visual check with 0, 1, 3 and 6 cycles.

## [ ] 5. Settings and Messages in the new style

- Settings: rebuild with the grouped frosted sections used in
  `reminders_screen.dart` (no Material AppBar/ListTile look). Keep every
  existing row and test text, or update the tests.
- Messages tab: becomes the AI assistant entry (task 7) + daily check-in.

## [ ] 6. App lock (Face ID / passcode)

- `local_auth`; Settings → "Lock LUMA" (off by default); lock on launch and
  after 1 minute in background; blur the app switcher snapshot.
- iOS `NSFaceIDUsageDescription` in Info.plist with a clear sentence.

## [x] 7. AI assistant "Why do I feel like this today?"

Done 2026-12-02 (DESIGN.md 23): `supabase/functions/ask` (deployed, NVIDIA
free API, needs the `AI_API_KEY` secret), `lib/data/ai/ask_service.dart`,
`lib/domain/services/ask_context.dart`, Messages → Ask LUMA
(`lib/features/messages/presentation/ask_screen.dart`), `test/ask_test.dart`.
Left: a paid provider before launch; Premium "weekly AI report" (later).

- Supabase Edge Function in `supabase/functions/ask/` calls the provider;
  the key lives only in Supabase secrets. The app sends a minimal, anonymised
  summary (cycle day, phase, last 7 days of logged symptoms/moods), never the
  name, and only after the user agrees once ("Your question and a summary of
  your recent logs go to <provider> to answer you. Nothing is stored.").
- Answers: education only, a "not medical advice" line, red-flag symptoms →
  "see a doctor". Free: 3 questions/day; Premium: more.
- Chat UI in LUMA style (glass bubbles, suggested questions from the
  onboarding "Try asking" bubble).

## [ ] 8. Accounts and optional backup (Supabase Auth + sync)

Decided: Apple + Google + email; phone first, backup optional. Needs D4
(Apple/Google console setup, done by the owner at the end).

- Sign-in screen in LUMA style; the app keeps working without an account.
- Sync `profiles`, `period_starts`, `day_logs` (tables exist with RLS); last
  write wins per day using `updated_at`.
- In-app account deletion (Apple rule) via an Edge Function.
- Update the privacy copy in onboarding and Settings ("Saved on your phone.
  Backed up to your account only if you sign in.").

## [x] 9. Languages (done 2026-12-02: en, fr, es, de, it, nb, ar; see lib/l10n/GLOSSARY.md)

- `flutter_localizations` + ARB files; Arabic RTL checked on every screen
  (capsules in the calendar must mirror correctly).
- Articles: keep English first; translate later with a human check.

## [x] 10. Replace the placeholder illustrations (done 2026-12-04)

Image generation completed 2026-12-04: all 29/29 assets are present; the
12 remaining low-resolution `ref_*` assets were replaced at their existing
paths. The 5 `art_*` assets, 6 avatars and app icon are saved. Still pending:
wire the new assets into the screens/avatar picker, generate native launcher
icons, and review the screens visually. See `08_IMAGES_TODO.md`.

When the owner adds the images from `04_IMAGE_PROMPTS.md`:
- Same file names drop in with no code change (`assets/illustrations/ref_*`).
- New names (`art_*`): switch the matching `RefEmojiArt(...)` to `RefArt(...)`
  in `lib/features/onboarding/presentation/steps/question_screens.dart` and
  check each screen visually.

## [ ] 11. Store readiness

- Change the bundle ID / applicationId from `com.example.*` (needs D2: name).
- App icon from `04_IMAGE_PROMPTS.md`; splash check.
- Privacy policy + terms URLs in Settings, paywall and onboarding (needs D5).
- Upgrade Android Gradle (AGP 9.x, Gradle 9.1, Kotlin 2.3) when Flutter
  requires it; then flutter_local_notifications can move to 23.
- Medical review of the 20 articles by a qualified person (D6).
- Run the `app-review-guard` checklist in `CLAUDE.md` before submitting.

---

## Small known issues

- [ ] Reminders: verify on a real iPhone (TestFlight) that notifications fire
      at the chosen time and that discreet text shows on the lock screen.
- [x] Onboarding `ref_*` low-resolution crops replaced with generated art
      (2026-12-04); `art_*`, avatars and app icon wired in (task 10).
- [ ] Welcome screen has no "Sign in" link until accounts exist (task 8).
