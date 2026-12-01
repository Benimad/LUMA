# LUMA product spec: everything agreed so far

Source of truth for behaviour. If code and this file disagree, check with
the owner before changing either. Sections point to `design/DESIGN.md` for
visuals.

## 1. Principles (agreed with the owner)

- A Flo-like app in **logic**, not a copy: never Flo's text, art, mascot,
  name or colors.
- Win on what Flo users complain about (`design/FLO_PAIN_POINTS.md`):
  honest paywall, easy cancel, privacy, easy export, honest predictions for
  irregular cycles, no notification spam, fast logging, units.
- Health content is education only. Estimates always say "estimate". Never
  present the app as contraception or diagnosis.
- Local-first: everything works without an account; backup is optional.
- Design first: premium, warm, iOS-native, Liquid Glass. Never default
  Material.

## 2. Onboarding v6 (`lib/features/onboarding/`, DESIGN.md 15)

Order, from `OnboardingDraft.steps` (branching):

1. Welcome ("Get Started").
2. Privacy consent: two required checkboxes (process health data; estimates
   are not medical advice or contraception) + "Accept all". Button
   "I agree" disabled until both.
3. Name (optional) → 4. "Nice to meet you, {name}!" (only with a name;
   auto-advances after 1.6 s; skipped when going back).
5. Focus (one): Cycle Tracking / Symptom Insights / Pregnancy Journey.
6. Health goals (several; hidden for pregnancy): Track my cycle, Understand
   my symptoms, Learn about my health, Pregnancy planning.
7. If "Pregnancy planning" (and focus not pregnancy): trying questions:
   feeling, timing, duration (each optional).
8. Pregnancy: due date (optional). Otherwise: regularity (required:
   Regular / Irregular / No periods right now).
9. If periods: last period date (or "I don't remember"), period length
   (2–10), cycle length (21–45, or "I'm not sure" = 28).
10. "How do you feel today?" (first log; "I feel good today" skips).
11. Reminders: one switch "Enable Notifications" (off by default).
12. AI intro ("Your health questions, answered with care").
13. All set → "Go to My Dashboard" saves everything.

Mappings:
- goal = Pregnancy Journey → `Follow my pregnancy`; Symptom Insights →
  `Understand my energy`; else Pregnancy planning goal → `Trying to
  conceive`; else `Track my cycle`.
- energyMode (no single-date estimates) = no saved start OR regularity ≠
  Regular.
- If "Enable Notifications" was on: after finishing, ask the phone; if
  allowed, turn on "Period coming soon" + "Did your period start?".

## 3. Predictions (`domain/services/cycle_engine.dart`, DESIGN.md 18)

- Cycle lengths: differences between logged starts, kept if 15–60 days.
  Average of the last 6; with none, the user's setting.
- Next period: last start + average. Ovulation: next period − 14 days.
  Fertile window: ovulation − 5 to ovulation + 1. Period length: setting.
- **Window** (`nextWindow`): spread = standard deviation of the last 6
  cycles; at least ± 3 days with fewer than 3 cycles; at most ± 7.
  Confidence: Learning (no full cycle), Low (1–2 cycles or SD > 4), Good
  (SD ≤ 4), High (SD ≤ 2). `varies` = longest − shortest > 9 days.
- Today headline: varying cycles → "Period may start in 7–21 days"; past
  the likely day but in the window → "Period may start any day now"; past
  the window → "Period is N days later than estimated" + calm note (stress,
  travel, illness; a test if pregnancy is possible).
- Logging a start says how far it was from the estimate ("Saved. It came 2
  days earlier than estimated. Predictions updated.").
- Pregnancy mode: no cycle estimates.

## 4. Daily log (`features/day_log/`, DESIGN.md 17), logic from Flo

- Glass sheet: ‹ day › (no future days; switching day saves edits),
  "Cycle day N", search over all chips, "Categories · Edit", fixed
  "Save day".
- Categories (order and visibility editable; Period always visible): Period
  (flow none/light/medium/heavy + "Period started this day"), Mood
  (several), Symptoms (16; "Everything is fine" is exclusive), Vaginal
  discharge (one), Sex and sex drive ("Didn't have sex" exclusive),
  Physical activity ("Didn't exercise" exclusive), Tests (ovulation,
  pregnancy), Pills (birth control: on time / late / missed; plus the user's
  own pills), Water (glasses of 250 ml, goal 8), Weight and Basal
  temperature (iOS wheels, kg/lb and °C/°F switch, stored metric), Notes.
- Stored in `DayLog` JSON; old logs (single `mood`) still load.

## 5. Calendar (`features/calendar/`, DESIGN.md 19)

- Month / Year. Bands join into capsules across a week row: logged period
  (rose fill), predicted period (dashed), fertile (lilac), ovulation (iris
  disc), "may start" (dotted, wide windows only), today ring, selected wine
  disc, log dot.
- Day card: phase, logged chips, note, "Log this day" / "Edit this day".
- Stats: period days logged, cycles tracked.
- Next: "Edit period" mode (task 2).

## 6. Reminders (`features/settings/reminders_screen.dart`, DESIGN.md 20)

- All off by default. Permission asked only when the user turns one on.
- Types and timing: period soon (1–5 days before; before the first day of
  a wide window), did your period start (likely day), fertile window (not in
  energy mode), daily check-in, pill. Cycle reminders share one time.
- Discreet text on by default: lock screen never names periods, fertility
  or pills. Pregnancy pauses cycle reminders. Re-planned when data changes.

## 7. Articles (`features/advice/`, DESIGN.md 16)

- 20 original short articles, 7 health categories + "Using LUMA" guides.
  Each health article: "When to see a doctor" + 1–3 named sources +
  "Education only". Needs a medical review before release.

## 8. Data, privacy, accounts

- Local: `shared_preferences` (keys in `PreferencesAppRepository`).
- Export: Settings → Export my data (CSV per day + full JSON).
- Supabase tables (RLS: each user only their rows; cascade delete with the
  auth user): `profiles` (settings + log preferences), `period_starts`,
  `day_logs` (all log fields). Sync not built yet (task 8).
- Sign-in decided: Apple + Google + email, optional; set up at the end.
- No ad or analytics SDKs. Never send health data anywhere without a clear,
  one-time consent (AI assistant: task 7).

## 9. Money (task 1)

- Free forever: tracking, predictions, log, calendar, articles, reminders,
  export, basic insights.
- Premium ($7.99/month, $39.99/year, 7-day free trial): expanded AI,
  advanced insights, weekly AI report.
- Paywall: honest copy, both prices visible, trial terms in plain words,
  Restore purchases, Terms and Privacy, close always visible, at most once
  per session, never blocks logging. Reminder 2 days before the trial ends.

## 10. Store rules to keep in mind

- Restore purchases, privacy policy and terms always reachable (CLAUDE.md).
- No placeholder text or dead links in anything sent to Apple.
- In-app account deletion once accounts exist.
- Purpose strings in Info.plist for camera, photos and Face ID when used.
- The owner decides before anything is submitted to Apple.
