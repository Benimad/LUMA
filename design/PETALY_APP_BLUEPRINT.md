# Petaly: full app blueprint (for the Figma redesign)

Status: 2026-12-04. Source: the Flutter code on branch `codex-continue-work`, `design/DESIGN.md` (sections 1–39), `design/BRIEF.md` and `lib/l10n/parts/*.json`.

**What this file is for.** It lists every screen of Petaly from the splash to the last settings page, what each screen shows, what each control does, every state (loading, empty, error, premium, pregnancy…), and, in Part 3, **every English text of the app** grouped by area. Use it to design a complete, professional UI in Figma without missing a screen or a state.

**How to use it (Codex + Figma).**
1. Read Part 1 (product rules and design tokens). They are fixed decisions, not suggestions.
2. Design one Figma page per area in Part 2, in the same order. Each screen lists its states: design all of them.
3. Take every visible word from Part 3 (by key). Never invent copy. If a screen needs a text that is not in Part 3, add a note on the frame and list it in a "New copy needed" page.
4. Keep component names in Figma close to the code names given in `code:` lines (`LumaButton`, `LumaCard`, `GlassTabBar`…). It makes the hand-off to Flutter direct.
5. Design at iPhone 17 Pro (402 × 874 pt) first, then check iPhone SE (375 × 667 pt) and large text (200 %). Arabic is RTL: mirror one key screen per area to show it works.

---

# Part 1. Product rules and design system

## 1.1 The product

- **Petaly** is a warm, premium cycle tracker with an AI assistant that explains the user's own logged patterns. **Education only, never a diagnosis.**
- Audience: women 18–40. Markets: US, France, Morocco first, then global.
- The one job: open the app → see cycle day, phase and next-period estimate at a glance → ask the AI "why do I feel like this today?".
- Business: tracking is free forever. Premium = more AI questions, advanced insights, weekly AI report. Monthly $7.99, annual $39.99, 7-day free trial.
- Languages: English, French (vous), Spanish, German, Italian, Norwegian Bokmål, Arabic (RTL, feminine address, Latin digits). German is the longest; Arabic is RTL.
- Platforms: iOS first (iOS 26 Liquid Glass look), Android with the same iOS feel.
- Privacy is a feature: data lives on the phone; account and backup are optional; notifications are discreet by default (no health words on the lock screen).

## 1.2 Non-negotiable rules for the design

- Every prediction is an **estimate** ("may", "likely", "estimated"). Never "you are ovulating".
- Fertility content always carries: **"Not a method of contraception."**
- Never show information by colour alone: shapes, marks, text or icons must carry it too (period = solid, predicted = dashed, fertile = tint, ovulation = disc).
- Every screen has **loading, empty and error** states in plain words, with at most one action.
- No fake urgency, no countdown offers, no ratings or "#1 app" claims, no testimonials.
- Restore purchases, Privacy policy and Terms are always reachable from Premium and Settings.
- No placeholder text and no dead links anywhere.
- Never copy Flo (or any app): name, logo, assets, layouts or copy. Patterns only.
- Accessibility: 44 pt touch targets, WCAG AA contrast (4.5:1 text), text scaling to 200 %, VoiceOver labels on icon buttons, reduce-motion versions of every animation.

## 1.3 Current visual language (what the code draws today)

You may improve it, but keep the identity: blush, wine, 3D pink illustrations, Liquid Glass.

**Colours** (`lib/core/theme/app_theme.dart`)
| Role | Hex | Notes |
|---|---|---|
| Primary (wine) | `#7A2E52` | Buttons, selected states, sliders; white text on it ≈ 8:1 |
| Title wine | `#6A2045` | Titles, big numbers |
| Primary soft | `#F9E4EC` | Selected fills, soft discs |
| Rose (accent) | `#E07A98` | Logged period band, checks, dots |
| Rose soft | `#F9DCE5` | Selected chip fill |
| Blush background | gradient `BlushBackground` | Page background with soft white petal waves |
| Plum (text) | `#2E2530` | Body text |
| Plum soft | `#5E505C` | Secondary text on glass / tints |
| Lilac | `#EDE3F7` | Fertile window |
| Iris | `#6E4F80` | Ovulation disc, links |
| Success | `#3F6B4E` | "Normal", saved |
| Error | `#A63A3A` | Errors, destructive |
| Hairline | `#EADCD6` / `#EBD3DC` | Card and chip borders |

Phase tints: period rosehip `#B4485F`, predicted blush `#F5B8B5` (dashed rose outline), follicular apricot `#F6C9A0`, fertile lilac, ovulation iris, luteal sage `#C9D8C5`.

**Type**
- UI and titles: **Plus Jakarta Sans** 400/500/600/700. Headline 28/34 bold wine, title 22/28 bold wine, titleSmall 17/22 semibold, body 16/24, bodySmall 14/20, label 16/20 semibold, labelSmall 14/18, caption 12/16.
- Wordmark and big numbers: **Fraunces** 600/700 (serif) ("Petaly" wordmark, cycle day, stats).
- Sentence case. Tabular figures for numbers that change.

**Shape and spacing**: spacing 4 / 8 / 12 / 16 / 24 / 32 / 48, screen side padding 20. Radii: sheet 32, card 24, popover 20, tile 16, button 16 (primary is a 58 pt pill), input 14, tag 8, pill 999. Continuous (squircle) corners. A nested element uses the next smaller radius.

**Surfaces**
- Content cards: frosted white (`lumaFrost`, ~80–90 % white, white rim, very soft wine shadow) or flat white `LumaCard`.
- **Liquid Glass** (iOS 26 style, package g1455) only on layers that float: tab bar, round header buttons ("clear glass discs" 42–44 pt), bottom sheets, date/slider/switch cards, toasts. Never on long lists, never two glass layers stacked.
- Reduce transparency / high contrast → solid fallback with the same layout.

**Components** (design each as a Figma component with variants)
- `LumaButton` primary (58 pt wine pill, white label + arrow, loading spinner, disabled 35 %), secondary (white pill, hairline), text (wine/iris).
- `LumaIconButton` / glass disc (back, close, bell with unread dot, calendar, bookmark).
- `GlassTabBar`: floating glass pill, 5 tabs **Today · Calendar · Insights · Advice · Messages**, active tab = filled wine icon on a soft pill that lifts into a draggable glass drop; labels always visible.
- `LogChip`: 40 pt pill, white 80 % + hairline; selected = rose-soft fill, rose border, rose check badge that pops in.
- `RefOptionCard` / choice tile (onboarding answers, mode cards): icon/3D art, label, optional sub-line, check badge; single-choice can expand with an explanation.
- `LumaToast`: frosted pill that drops under the status bar; kinds success / info / error with a tinted icon disc.
- Glass bottom sheet: handle 36×4, title, content, primary action.
- Settings kit: `SettingsPage` (glass back disc + large title), `SettingsSection` (upper-case caption + frosted group), `SettingsRow` (rose icon disc, title, sub, trailing value, chevron or switch).
- `RangeMark`: "✓ NORMAL" / "✓ REGULAR" (success) or "ⓘ OUTSIDE THE USUAL RANGE" / "IRREGULAR" (wine).
- `PetalRing` (signature): one petal per cycle day, past petals solid, future petals faint, today's petal lifts out; blooms on first view of the day with a light haptic.
- Week strip cells, calendar band cells (period capsule joining across a week row), legend swatches with shapes.
- Story viewer (full-screen slides with segment bars), timeline (next-period window), charts (line chart with period bands, cycle dash rows).

**Illustrations** (`assets/illustrations/`, all 3D soft-pink, transparent PNG, one family)
`ref_woman` (welcome), `ref_logo` (lotus mark), `ref_calendar`, `ref_cycle`, `ref_bell`, `ref_robot` (AI intro), `ref_check` (all set), `ref_flowers` (flower bed), `ref_leaves`, `ref_flower`, `ref_goal_track/symptoms/learn/pregnancy`, `ref_focus_cycle/symptoms/pregnancy`, `art_privacy` (shield + lock), `art_name` (hibiscus), `art_due_date` (calendar + baby shoes), `art_period_length` (drop + dots), `art_trying` (hourglass), `avatars/avatar_1…6` (illustrated women, diverse, incl. hijab), app icon (pink lotus on wine). Plus Microsoft Fluent 3D emoji (`assets/emoji/`) for symptoms, moods, categories and small art. Preview of the set: `design/generated-artwork-preview.jpg`.

**Motion**: splash bloom; petal ring bloom; illustrations pop in (scale 0.82 → 1) then float 3 rounds; page transitions slide from the right with swipe-back; chips press-scale 0.94 + selection haptic; toasts slide down. Everything has a reduce-motion version. No endless loops except "AI is thinking" dots.

---

# Part 2. Every screen, in order

App map:

```
Splash (launch gate)
└─ Onboarding (first launch only) ─► Today
Main shell: glass tab bar
├─ Today ─┬─ Day sheet (daily log) ─► Measure chart (weight / temperature)
│         ├─ Notifications centre ─► Thread / Calendar / Day sheet
│         ├─ Calendar shortcut, Settings (avatar)
│         ├─ Story viewer (daily insights, cycle in review, pregnancy week)
│         ├─ Ask Petaly (AI chat) ─► Premium
│         ├─ Next period "How we estimate" sheet, Log period start calendar sheet
│         ├─ Program card ─► Program page
│         └─ Pregnancy week page / week wheel (pregnancy mode)
├─ Calendar ─ Month / Year, Edit period mode, Day card ─► Day sheet
├─ Insights ─ cycles, trends, patterns, weekly AI report (Premium), Report for a doctor (PDF)
├─ Advice ─ library, search, categories, saved, 7-day programs ─► Article reader / Program page
└─ Messages ─ Ask Petaly card, "From Petaly" threads ─► Thread page, Ask
Settings (pushed from Today avatar)
├─ Profile (avatar, name, lifestyle)
├─ Your Petaly experience (mode: track / trying / pregnancy / energy)
├─ Premium card ─► Paywall
├─ Cycle and ovulation, Reminders
├─ Language, Units
├─ Privacy & data ─ Account & backup, Apple Health / Health Connect, Export, Delete all
├─ Subscription (Restore, Manage), Help & about (About)
└─ Privacy policy · Terms · version
Outside the app: home-screen widget (small / medium), notifications (normal + discreet, check-in buttons)
```

## 2.1 Launch (splash)

code: `lib/features/splash/` (`LaunchGate`, `SplashBloom`)
- Native launch screen: plain background colour, no image (no jump into Flutter).
- Flutter overlay: background wash fades in; the **lotus mark** blooms (petals grow one by one, one petal lifts), wordmark **"Petaly"** (Fraunces) rises in, tagline fades in. ~1.7 s, plays while data loads, then fades out over the app (450 ms).
- States: **Reduce motion** (final frame only). **Error** (data unreadable or > 15 s): glass card under the mark, title + explanation + "Try again" (keys `splash*` / `launch*` in Part 3).

## 2.2 Onboarding (first launch)

code: `lib/features/onboarding/` (`onboarding_flow.dart`, `steps/reference_screens.dart`, `steps/question_screens.dart`, `reference_kit.dart`). Background: blush. Top bar on question steps: glass back disc, counter "n / total" (counts the current branch), page dots for 4 sections (About you · Goal · Cycle · Today). Primary pill pinned at the bottom, an optional quiet link under it ("Skip for now", "I don't remember", "I'm not sure", "I feel good today"). Nothing is saved until the last button.

Order (branches in brackets):
1. **Welcome** (full screen, no top bar): lotus mark, "Petaly" wordmark, "Know your body. Love your journey.", sub-line, illustration `ref_woman`, button "Get started", 3 dots. (The live screenshot shows this screen in French.)
2. **Privacy**: art `art_privacy`, title + subtitle, 3 fact rows (stored on this phone / nothing shared unless you ask the assistant / delete anytime), **two required agreement tiles** (data processing; estimates are not medical advice or contraception), "Accept all", button "I agree" (disabled until both checked).
3. **Name** (optional): art `art_name`, "What should we call you?", frosted text field, Skip.
4. **Greeting** (only with a name, full screen): "Nice to meet you, {name}!" auto-advances after 1.6 s.
5. **Focus** (one choice, cards with `ref_focus_*` art): cycle / symptoms / pregnancy.
6. **Goals** (not in pregnancy; multi-select 2×2 with `ref_goal_*` art): track my cycle, understand symptoms, learn about my body, pregnancy planning.
7. [Trying to conceive only] **Trying feeling**, **Trying timing**, **Trying duration**: choice tiles, optional (art `art_trying`).
8. [Pregnancy] **Due date**: art `art_due_date`, date pill opening the month calendar sheet.
   [Otherwise] **Regularity**: Regular / Irregular / No periods right now (each with a sub-line, expands with an explanation). "No periods right now" skips 9–11.
9. **Last period**: date pill → glass month calendar sheet; picking a day previews the period in blush. Link "I don't remember".
10. **Period length**: art `art_period_length`, stepper/slider card "5 days" (2–10).
11. **Cycle length**: stepper + slider "28 days" (21–45). Link "I'm not sure" (keeps 28).
12. **How do you feel today?** (first log): grid of symptom discs with 3D emoji, multi-select. Link "I feel good today".
13. **Reminders**: bell art, switch card (off by default; the phone permission is asked only when turned on, at the end).
14. **AI intro**: robot art `ref_robot`, what Ask Petaly does, speech bubble with example questions, education-only line.
15. **Building** → **All set**: progress % ("Building your cycle"), then check art `ref_check`, welcome line, estimate cards (next period, fertile window, "Estimates only. Not a method of contraception."), flower bed `ref_flowers`, button "Go to my dashboard".
- Special results: no date or irregular → "energy mode" (no estimates, "Let's learn your rhythm"); pregnancy → "Your journal is ready".
- States: saving spinner on the last button; error toast "Couldn't save your answers. Try again."

## 2.3 Main shell

code: `lib/app/shell.dart`, `LumaTabBar` / `GlassTabBar`. Blush background behind every tab. Floating glass tab bar, 5 tabs: Today, Calendar, Insights, Advice, Messages. (No badge support on the glass tab bar: unread dots live inside screens.)

## 2.4 Today

code: `lib/features/today/presentation/home_screen.dart` + `widgets/`. Order top to bottom:
1. **Header**: avatar disc (portrait, emoji or initial → Settings), date "December 4", bell glass disc (rose unread dot, label "Notifications, N new"), calendar glass disc.
2. **Week strip**: 7 days (Monday first), weekday letter over a circle, phase styles, today ring, logged dot. Tap → day sheet (future days: toast "You can log today or earlier days").
3. **Petal ring + status**: cycle day ("Day 12"), phase, status line ("Period may start in 6 days" / "any day now" / "3 days later than estimated" / "Period day 2"), estimate badge. Empty: "Add your last period to see your cycle", "Day ?".
4. **Ask Petaly bubble**: sparkles disc + speech bubble that follows the day ("Cramps today? Ask Petaly why" / "Day 3 of your period? Ask Petaly what helps" / "Why do you feel like this today? Ask Petaly").
5. **Shortcuts**: round actions "Log period start" (or "Log period end"), "Log how today feels", "Symptoms", (Tests in TTC).
6. **Program card** (when a 7-day program runs): name, "Day N of 7", progress bars, today's step, "Mark today as done".
7. **TTC card** (trying mode): fertile window in N days → window open → test in N days → test now; positive test → "Switch to pregnancy mode".
8. **From your health data** card (Apple Health connected): "7 h 12 min sleep · 5,230 steps".
9. **My daily insights**: horizontal story cards 120×156: Log your symptoms / Logged today; Symptoms to expect; Chance of pregnancy today (Low/Medium/High, hidden in energy and pregnancy); Your last cycle in review (first 10 days of a cycle); symptom heads-up; daily guides; unseen = rose ring.
10. **Next period** card: window range ("Dec 12 – 16"), "Most likely Dec 14", animated timeline, confidence pill (4 bars + word: Learning / Low / Good / High), one sentence why, "How we estimate" (glass sheet).
11. **Daily plan**: movement + food suggestions by energy/phase, swap an item.
12. **Phase card**: phase badge + 2 lines + "Ask about this".
13. **Estimates**: fertile window (est.) and ovulation (est.) + "Estimates only. Not a method of contraception."
14. **My cycles**: previous cycle length + previous period length with NORMAL / OUTSIDE THE USUAL RANGE, usual ranges note, "See all"; empty: "Log two periods…" + "Log past periods".
15. **My symptom patterns**: one symptom per page (‹ 1 of 2 ›), art, sentence ("You logged it between your fertile window and your next period in 2 of your last 3 cycles."), dot rows per cycle, legend, "Ask Petaly about this"; empty: "Track your symptoms to:" + 3 checks + "Log your symptoms".
16. "Cycle history" link → Insights.
- **Modes**: *Energy mode* (irregular / no date: no estimates, energy wording). *Pregnancy mode*: the ring becomes a 40-week ring with fruit size, "Week 12, day 3", trimester, "About the size of a lime", "N days to go", "Due {date}", "See this week", "Change week or due date"; no date → card "Follow your pregnancy week by week"; after week 42 → gentle "due date has passed" card. *Trying mode*: TTC card.
- States: empty (no period), error (couldn't load entries + Try again).

### 2.4.1 Story viewer
Full screen, phase tint → cream, segment bars, label + close disc, big art, Fraunces title, body. Tap right two-thirds = next, left third = previous (mirrored in RTL). Last slide: "Ask Petaly about it". Fertile/ovulation stories end with the contraception warning; period/luteal stories end with "When to see a doctor". Variants: phase stories, chance of pregnancy, cycle in review (Wrapped-style: cycle N days, period N days, days logged, top symptom, top mood, ready for a new cycle), pregnancy "This week" (baby, body, tip, when to call).

### 2.4.2 Log period start / end
Glass month calendar sheet, past dates only, then toast "Saved. It came 2 days earlier than estimated. Predictions updated."

## 2.5 Daily log (day sheet)

code: `lib/features/day_log/presentation/day_sheet.dart`, `log_widgets.dart`. Glass sheet, 90 % height.
- Header: "‹ Today / Cycle day N ›" (› disabled on today; changing day saves first). Search field filtering all chips ("Nothing matches … Try another word."). "Categories · Edit".
- Category cards (reorderable, hideable; Period always on): **Period** (flow chips None / Spotting / Light / Medium / Heavy with drops, "Period started this day" switch) · **Mood** (multi) · **Symptoms** (16, "Everything is fine" exclusive) · **Vaginal discharge** · **Sex and sex drive** · **Physical activity** · **Tests** (ovulation test + "Read my strip", pregnancy test) · **Pills** (birth control + "Other pills" custom list sheet) · **Water** (− / + glasses, goal 8, progress) · **Weight** and **Basal temperature** (wheel pickers in a glass sheet, kg|lb, °C|°F, "View chart") · **Other** (stress, poor sleep, travel, illness, alcohol, meditation, breathing, journaling, pelvic floor) · **Notes**.
- Fixed "Save day" button. Toast "Saved for today." Error toast "Couldn't save. Try again."
- Sub-sheets: **Edit categories** (drag handles + switches), **Other pills** (add/remove), **Weight / Temperature wheel**, **Ovulation strip reader** (drawn strip, slider for line darkness, live sentence: negative / almost / positive, "Done").

### 2.5.1 Measure chart
code: `measure_chart_screen.dart`. Settings-style page: "Last 90 days", latest value (Fraunces) + date, 200 pt line chart with period bands, legend, note card (water weight / temperature not contraception). Empty: "Log at least 2 days…".

## 2.6 Calendar

code: `lib/features/calendar/presentation/calendar_screen.dart`.
- Header "Calendar" + glass "Today" pill + segmented Month | Year.
- **Month card**: ‹ month year › discs, weekday letters, 52 pt rows, swipe between months. Days drawn as bands joining across a week: logged period (rose fill, white number), predicted period (blush fill + dashed rose outline), fertile (lilac), ovulation (iris disc + halo), "May start" (dotted outline, wide window). Today = wine ring; selected = wine disc; logged dot.
- Legend (shapes, not colour only). **Edit period** pill.
- **Day card** (glass): "Today" / "Tue, December 30", cycle day, phase badge, logged chips, italic note, "Log this day" / "Edit this day"; future: estimate chip + "You can log this day when it comes."
- Stats tiles: period days logged, cycles tracked.
- **Year view**: 3×4 month tiles, rose dot on months with a period, current month highlighted.
- **Edit period mode**: each date has an 18 pt round check (rose filled = period day); legend replaced by "Tap the days you had your period." + count; future days disabled; "Done" (toast "Predictions updated") and "Cancel".
- Empty: "Log your last period to see predictions." + "Log period start".

## 2.7 Insights

code: `lib/features/insights/presentation/`. Order: title + "Based on N cycles you logged" · **My cycles** (cycle length, period length, variation, each with RangeMark + ⓘ sheet) · **Cycle trends** (sentence + 170 pt chart with 21–35 band) · **Your cycles** (Last 3 / All segmented, one dash per day per cycle, legend) · **Period length** (average + one bar per period) · **My symptom patterns** · **Most logged symptoms** / **Most logged moods** (ranked with bars) · **Your weekly report** (Premium) · **Report for a doctor** · **Questions about your cycle? Ask Petaly**.
- **Weekly report card**: free → what it does + "See Premium"; premium → "Write my report" (AI consent first, spinner), report text "Week of {Monday}", "Written by AI from your logs… not medical advice", "Update the report"; < 2 days logged → "Log at least 2 days this week…"; errors in plain words.
- **Report for a doctor** (`report_screen.dart`): A4 page previews (summary tiles, trend chart, cycles table, symptoms & moods with "N times · cycle days a–b", footer disclaimer "1 of 2"), "Share PDF".
- Empty: fewer than 2 cycles → values "(setting)", no marks; "Log 2 periods…" prompts.

## 2.8 Advice (library)

code: `lib/features/advice/`. "Daily advice" + lead, frosted search pill, category chips (All, Saved, + categories with emoji), **7-day programs** tiles, featured card ("Read"), "Getting started" guides, one horizontal row per category (188×212 cards, "See all"). Category/Saved/Search → list rows (72 pt art, title, 2-line summary, reading time) with a count line. Empty: no results (`No articles match "x".` + "Clear search"), nothing saved (hint).
- **Article reader**: glass back + bookmark discs, 188 pt tinted hero art, category eyebrow, reading time, title, summary, sections with wine headings and rose bullets, "When to see a doctor" callout, Sources card (names only, no URLs), "Education only, not medical advice", "Keep reading".
- 24 articles (titles): The four phases of your cycle · What counts as a normal cycle? · Why cycles change from month to month · Period cramps: why they happen · How heavy is too heavy? · PMS: the days before your period · Pads, tampons, cups and period underwear · Bloating around your period · Headaches and your cycle · Vaginal discharge through the month · Sleep across your cycle · Your fertile window, explained · How ovulation tests work · Trying to conceive: first steps · Early signs of pregnancy and when to test · The first weeks after a positive test · Why your mood shifts with your cycle · Stress and your cycle · Iron, periods and feeling tired · Moving with your cycle · Read your cycle calendar · Make a plan for a low-energy day · Start a symptom journal · Pick meals that fit your day. (Full text in `lib/features/advice/data/articles*.dart`, all 7 languages.)
- **Program page**: big art, 7-step progress, step rows (done = wine check disc, today = card with body, later = locked), "Start the program" / "Mark today as done" / "Done for today" / "Program complete" + "Start again", "Stop the program". Programs: "Sleep better before your period", "Ease PMS naturally".

## 2.9 Messages and Ask Petaly

code: `lib/features/messages/presentation/`.
- **Messages tab**: title + date; **Ask Petaly card** (sparkles art, "Why do you feel like this today? Answers based on your own logs.", 2 suggestion pills, education line); **From Petaly** threads (phase, symptom check-ins, pregnancy week, test now; rose disc art, title bold when unread, date, 2-line preview, unread dot); shortcuts (daily check-in, calendar, guides).
- **Thread page**: Petaly bubbles arrive one by one with "Petaly is typing…"; symptom check-in asks "How strong is it today?" Mild / Strong / Very strong; reply; "Ask Petaly more", "Thanks".
- **Ask Petaly (chat)**: glass back, title, "new conversation" disc. Empty: sparkles art, intro, education line, 4 suggestion pills. Her bubbles wine/white; Petaly bubbles white with sparkles disc, selectable text. "Petaly is thinking…" pill. Errors (not ready / busy / offline / failed) in one plain line. Composer: frosted pill, 500 chars, wine send disc; under it "N free questions left today · This conversation is not saved." Limit reached (3/day free) → card "You've used today's free questions…" + "See Premium".
- **AI consent sheet** (once): shield art, "Before your first question", what is sent (cycle day, phase, symptoms, moods; never name or notes), to the AI provider, nothing stored, education only; "I agree" / "Not now".

## 2.10 Notifications centre

code: `lib/features/notifications/`. Settings-style page "Notifications": NEW / EARLIER (Petaly conversations + today's notices: period soon, has your period started?, fertile window starts today, how do you feel today?, pill reminder, symptom heads-up), COMING UP (next period estimate, fertile start, reminder times, "Reminder settings"). Rows: rose art disc, title, date, 3-line body, dot. Empty: bell art + "You're all caught up."

## 2.11 Pregnancy screens

code: `lib/features/pregnancy/presentation/`. **Week wheel** glass sheet ("Select your pregnancy week", 1–42, Save, "I know my due date"). **Week page**: 4–42 week strip (48 pt circles), size card (fruit, cm, g/kg), Your baby / Your body / Tip for this week (3D art), red-tinted "When to call for help", "Ask Petaly". Texts in 11 stages (weeks 0–5 … 41+).

## 2.12 Premium (paywall)

code: `lib/features/premium/presentation/premium_screen.dart` (DESIGN.md 39). Close disc only at top; sparkle emblem; headline ("Try Petaly Premium free for 7 days" only when the store confirms a trial, else "A little more insight, with Petaly Premium"); "Your cycle tracking stays free. Always."; **trial timeline** (Today → Any time → Day 7, honest, no reminder promise); "What's included" (more room for your questions, advanced insights, weekly reports); plan cards Yearly ("BEST VALUE", $39.99/year, about $3.33/month) and Monthly ($7.99/month); pinned bottom bar ("No payment due today", primary "Start free trial" / "Continue with Premium", terms line, Restore purchases · Terms · Privacy). On small phones / large text the bar scrolls with the page.
- States: loading offers, store unreachable, purchases not available yet ("Premium is coming soon…"), purchase failed, cancelled (no error), restored / no subscription toasts, **active member** ("You're Premium", manage subscription).
- Entry points: Settings Premium card, Ask limit card, weekly report card. Never automatic in onboarding.

## 2.13 Settings

code: `lib/features/settings/presentation/`. Pushed from the Today avatar. Blush page, glass back disc, large title "Settings".
1. **Profile header**: 92 pt avatar + wine pencil badge, name or "Add your name", Premium badge, "View profile" pill.
2. **Your Petaly experience**: 2×2 mode cards (Track my cycle / Trying to conceive / Follow my pregnancy / Understand my energy); pregnancy offers a due-date sheet; toast "Now: …".
3. **Premium card**: wine → rose gradient, sparkles art, "See Premium".
4. Sections: **Your cycle** (Cycle and ovulation, Reminders) · **App** (Language, Units switch) · **Privacy & data** (Privacy page, Account & backup, Apple Health / Health Connect, Export) · **Subscription** (Restore purchases, Manage subscription) · **Help & about** (About Petaly).
5. "Your data is protected" card + "Learn more"; Privacy policy · Terms links; version line.

Sub-pages:
- **Profile**: big avatar, "Choose a picture" grid (initial + 6 portraits + 8 emoji), name field, Lifestyle (Time to move 10/20/30 min; Food preference Everything/Vegetarian/Vegan…).
- **Cycle and ovulation**: steppers cycle 21–45, period 2–10, Energy mode switch, explanation.
- **Reminders** (`reminders_screen.dart`): permission banner (not asked / denied → "Open phone settings"), sections YOUR CYCLE (Period coming soon + days-before stepper, Did your period start?, Fertile window, Symptom heads-up — share one time), EVERY DAY (Daily check-in, Pill reminder — own times), PRIVACY (Discreet notifications + live lock-screen preview). Time chips open an iOS time wheel sheet. "Send a test notification".
- **Language** sheet: "Phone language" + 7 languages in their own names.
- **Privacy & data**: facts card, Export (CSV/JSON share), Delete all → glass confirm sheet with red pill.
- **Account & backup** (`account_screen.dart`): signed out → hero (shield art, "Keep your data safe"), "Continue with Apple" (black pill), "Continue with Google", "or", email field, "Email me a sign-in link"; sent state ("Check your email", resend 60 s countdown, "Use another email"); signed in → account card, BACKUP (last backup / backing up / failed, auto backup switch, "Back up now", "Restore from backup" + confirm), "Sign out", "Delete account" (red + confirm). Conflict sheet at sign-in: "Use the backup" / "Keep this phone's data".
- **Apple Health / Health Connect** (`health_screen.dart`): heart art + why, "Connect"; connected → sleep, steps, "Disconnect", note to remove access in Health settings; unavailable / denied explained.
- **About**: logo, version, education-only disclaimer, licences.

## 2.14 Outside the app

- **Home-screen widget** (small + medium, iOS + Android): wine → rose gradient, "Petaly", big line ("Day 18" / "Week 12, day 3"), phase, next-period line ("Period in 10 days" / "Period may start today" / "Period · day 2" / "Period 3 days late"); pregnancy adds the fruit; discreet mode hides phase and the word period ("Next in 10 days"); no data → "Open Petaly to log your period"; stale → "Open Petaly to update".
- **Notifications**: normal titles/bodies and **discreet** versions (title "Petaly", neutral body, no health words), daily check-in with 3 action buttons (Good / Okay / Low). Design a lock-screen mock for both modes.
- **App icon**: pink 3D lotus on wine (`assets/icon/app_icon.png`).
- **App Store screenshots** (to design later): Today, Calendar, Ask Petaly, Insights, Daily log, Privacy/discreet.

## 2.15 Checklist of states to draw for every screen

Loading (skeleton, no spinner under 300 ms) · Empty (one line + one action) · Error (what happened + what to do + "Try again") · Long text (German) · RTL (Arabic) · Large text 200 % · Small phone (SE) · Reduce transparency (solid surfaces) · Premium vs free · Modes: cycle / energy / trying / pregnancy · Discreet on/off (notifications, widget).

---

# Part 3. Every text in the app (English source, 1131 texts)

Generated from `lib/l10n/parts/*.json` (the only source of interface text; the same keys exist in fr, es, de, it, nb, ar). `{name}` = placeholder filled by the app; `{x, plural, …}` = plural rules. Stored values (symptoms, moods…) are English and translated at display in `labels.json`. Article bodies are not repeated here (see 2.8).


## 3.1 Shared (buttons, common words) (`common.json`, 15 texts)

| Key | English |
|---|---|
| `appName` | Petaly |
| `commonContinue` | Continue |
| `commonDone` | Done |
| `commonCancel` | Cancel |
| `commonSave` | Save |
| `commonBack` | Back |
| `commonClose` | Close |
| `commonSkipForNow` | Skip for now |
| `commonGotIt` | Got it |
| `commonTryAgain` | Try again. |
| `commonToday` | Today |
| `settingsLanguage` | Language |
| `settingsLanguageSystem` | Phone language |
| `settingsLanguageSheetTitle` | Choose your language |
| `settingsLanguageSystemHint` | Follows your phone: {language} |

## 3.2 Onboarding (`onboarding.json`, 95 texts)

| Key | English |
|---|---|
| `onbGetStarted` | Get Started |
| `onbIAgree` | I agree |
| `onbGoToDashboard` | Go to My Dashboard |
| `onbSkipDontRemember` | I don't remember |
| `onbSkipNotSure` | I'm not sure |
| `onbSkipFeelGood` | I feel good today |
| `onbSaveError` | Couldn't save your answers. Try again. |
| `onbWelcomeTagline` | Know your body.<br>Love your journey. |
| `onbWelcomeSubtitle` | Track your cycle, understand<br>your health, and feel your best. |
| `onbPrivacyTitle` | Your body.<br>Your data. |
| `onbPrivacySubtitle` | Petaly is private by design. |
| `onbPrivacyFactPhone` | Your entries are saved on this phone. |
| `onbPrivacyFactShare` | Nothing is shared unless you ask the assistant, and we ask you first. |
| `onbPrivacyFactDelete` | Delete everything anytime in Settings. |
| `onbPrivacyData` | I agree that Petaly processes my health data (periods, symptoms and notes) to run the app for me. |
| `onbPrivacyEstimates` | I understand that predictions are estimates, not medical advice or a method of contraception. |
| `onbAcceptAll` | Accept all |
| `onbNameTitle` | What should we<br>call you? |
| `onbNameSubtitle` | Optional. Your name stays inside the app. |
| `onbNameHint` | First name or nickname |
| `onbGreet` | Nice to meet you,<br>{name}! |
| `onbFocusTitle` | What would you<br>like to focus on? |
| `onbFocusSubtitle` | You can always change this later. |
| `onbFocusCycle` | Cycle<br>Tracking |
| `onbFocusSymptoms` | Symptom<br>Insights |
| `onbFocusPregnancy` | Pregnancy<br>Journey |
| `onbGoalsTitle` | What are your<br>health goals? |
| `onbGoalsSubtitle` | Choose what matters to you. |
| `onbGoalTrack` | Track my<br>cycle |
| `onbGoalSymptoms` | Understand<br>my symptoms |
| `onbGoalLearn` | Learn about<br>my health |
| `onbGoalPregnancy` | Pregnancy<br>planning |
| `onbFeelingTitle` | How do you feel<br>about trying? |
| `onbFeelingSubtitle` | Any answer is okay. It helps us<br>choose the right tone. |
| `onbFeelingExcited` | Excited |
| `onbFeelingExcitedDetail` | Lovely. We will show your fertile window estimates and explain each phase as you go. |
| `onbFeelingUnsure` | A little unsure |
| `onbFeelingUnsureDetail` | That is very common. We will keep things simple and explain what each day of your cycle means. |
| `onbFeelingWorried` | Worried or stressed |
| `onbFeelingWorriedDetail` | You are not alone. Stress is common when trying. Petaly keeps the focus on calm, clear information. |
| `onbFeelingMixed` | A mix of feelings |
| `onbFeelingMixedDetail` | All of it is valid. You can log how you feel each day and see how it changes with your cycle. |
| `onbTimingTitle` | When would you<br>like to conceive? |
| `onbTimingAsap` | As soon as possible |
| `onbTimingNoRush` | No rush, just learning |
| `onbDurationTitle` | How long have<br>you been trying? |
| `onbDurationStarting` | Just starting |
| `onbDurationUnder3` | Under 3 months |
| `onbDuration3to6` | 3 to 6 months |
| `onbDuration6to12` | 6 to 12 months |
| `onbDurationOverYear` | Over a year |
| `onbDueTitle` | When is your<br>due date? |
| `onbDueSubtitle` | The date your doctor or midwife<br>gave you. |
| `onbDuePlaceholder` | Choose your due date |
| `onbDueSheetTitle` | Your due date |
| `onbRegularTitle` | Is your cycle<br>regular? |
| `onbRegularSubtitle` | This changes how much we<br>trust the estimates. |
| `onbRegularRegularHint` | About the same length each time |
| `onbRegularRegularDetail` | Great. We can estimate your next period from your cycle length, and the estimate improves as you log. |
| `onbRegularIrregularHint` | The length changes by more than a few days |
| `onbRegularIrregularDetail` | We will hold back on predictions at first and learn your rhythm from the periods you log. |
| `onbRegularNoneHint` | For example after giving birth, or on some medicines |
| `onbRegularNoneDetail` | No problem. You can still log how you feel, and add a period whenever one comes. |
| `onbLastTitle` | When did your<br>last period start? |
| `onbLastSubtitle` | This helps us predict your next<br>period accurately. |
| `onbLastPlaceholder` | Choose a date |
| `onbLastSheetTitle` | First day of your last period |
| `onbPeriodLengthTitle` | How long does<br>your period last? |
| `onbPeriodLengthSubtitle` | Count the days with any bleeding. |
| `onbCycleLengthTitle` | How long is<br>your cycle? |
| `onbCycleLengthSubtitle` | On average, a cycle lasts<br>between 21 and 35 days. |
| `onbFeelTitle` | How do you<br>feel today? |
| `onbFeelTitleNamed` | {name}, how do<br>you feel today? |
| `onbFeelSubtitle` | Pick any. This becomes your first log. |
| `onbRemindersTitle` | Would you like<br>gentle reminders? |
| `onbRemindersSubtitle` | Stay informed about your cycle<br>and daily wellness. |
| `onbRemindersToggle` | Enable Notifications |
| `onbRemindersFooter` | You can change this anytime<br>in settings. |
| `onbAssistantTitle` | Your health questions,<br>answered with care. |
| `onbAssistantSubtitle` | Get personalized insights<br>and trusted information. |
| `onbAskTry` | Try asking: |
| `onbAskTired` | “Why am I feeling tired?” |
| `onbAskNormal` | “What’s normal during my cycle?” |
| `onbAllSetTitle` | You’re all set! |
| `onbAllSetBody` | Welcome to Petaly.<br>Let’s take care of your health<br>together. |
| `onbStepOf` | Step {step} of {total} |
| `onbFewerDays` | Fewer days |
| `onbMoreDays` | More days |
| `onbDaysUnit` | {count, plural, =1{day} other{days}} |
| `onbDaysCount` | {count, plural, =1{1 day} other{{count} days}} |
| `onbSplashOpening` | Petaly is opening |
| `onbSplashTagline` | Your cycle, explained. |
| `onbSplashErrorTitle` | Couldn't open Petaly |
| `onbSplashErrorBody` | Your entries are still saved on this phone. Try again, and if it keeps happening, restart your phone. |
| `onbSplashTryAgain` | Try again |

## 3.3 Today (`today.json`, 196 texts)

| Key | English |
|---|---|
| `shellToday` | Today |
| `shellCalendar` | Calendar |
| `shellInsights` | Insights |
| `shellAdvice` | Advice |
| `shellMessages` | Messages |
| `phasePeriod` | Period |
| `phaseFollicular` | Follicular phase |
| `phaseFertile` | Fertile window (estimate) |
| `phaseOvulation` | Ovulation (estimate) |
| `phaseLuteal` | Luteal phase |
| `phaseShortFertile` | Fertile window |
| `phaseShortOvulation` | Ovulation |
| `phaseHintMenstruation` | Energy is often lower during a period. Rest and warmth can ease cramps. |
| `phaseHintFollicular` | Many people feel more energy now as estrogen rises. |
| `phaseHintFertile` | This is your estimated fertile window. Not a method of contraception. |
| `phaseHintOvulation` | Ovulation may happen around today. This is an estimate, not a method of contraception. |
| `phaseHintLuteal` | Energy often dips in the days before a period. Earlier nights can help. |
| `todayStatusEnergy` | Plan around your energy |
| `todayStatusNoData` | Add your last period to see your cycle |
| `todayStatusPeriodDay` | Period day {day} |
| `todayStatusRange` | {to, plural, =1{Period may start in {from}–{to} day} other{Period may start in {from}–{to} days}} |
| `todayStatusInDays` | {days, plural, =1{Period may start in 1 day} other{Period may start in {days} days}} |
| `todaySubEstimatedFor` | Estimated for {date} |
| `todaySubVaries` | Your cycles vary, so this is a window, not a date. |
| `todayStatusTomorrow` | Period may start tomorrow |
| `todayStatusToday` | Period expected today |
| `todaySubExpectedToday` | This is an estimate. Log it when it starts. |
| `todayStatusAnyDay` | Period may start any day now |
| `todaySubPastEstimate` | {days, plural, =1{1 day past the estimate, still within your usual window.} other{{days} days past the estimate, still within your usual window.}} |
| `todayStatusLate` | {days, plural, =1{Period is 1 day later than estimated} other{Period is {days} days later than estimated}} |
| `todaySubLate` | Stress, travel or illness can delay a period. If you could be pregnant, a test can tell you. |
| `todayEditPeriod` | Edit period |
| `todayLogPeriodStart` | Log period start |
| `todayLogFeels` | Log how today feels |
| `todaySymptoms` | Symptoms |
| `todayLogTest` | Log test |
| `todayDailyInsights` | My daily insights |
| `todayDailyGuides` | Daily guides |
| `todayJournal` | My journal |
| `todayPatterns` | My patterns |
| `todayCycleHistory` | Cycle history |
| `todayRingDay` | Day |
| `todaySettingsTooltip` | Settings |
| `todayOpenCalendar` | Open calendar |
| `todayEnergyToday` | Energy today |
| `todayFutureSnack` | You can log today or earlier days. |
| `todayFertileEst` | Fertile window (est.) |
| `todayOvulationEst` | Ovulation (est.) |
| `todayEstimatesOnly` | Estimates only. Not a method of contraception. |
| `todayDayCount` | {days, plural, =1{1 day} other{{days} days}} |
| `todayConfLearning` | Learning |
| `todayConfLow` | Low confidence |
| `todayConfGood` | Good confidence |
| `todayConfHigh` | High confidence |
| `todayNextPeriod` | Next period |
| `todayMostLikely` | Most likely {date} |
| `todayNextSem` | Next period likely between {from} and {to}, most likely {likely}. {confidence}. |
| `todayEnergyModeNote` | Energy mode is on, so Today shows no single date. |
| `todayHowEstimate` | How we estimate |
| `todayHowLumaEstimates` | How Petaly estimates |
| `todayWhyLearning` | {days, plural, =1{Based on your cycle length setting (1 day). Log your next period and Petaly starts learning your rhythm.} other{Based on your cycle length setting ({days} days). Log your next period and Petaly starts learning your rhythm.}} |
| `todaySpanRange` | {to, plural, =1{{from}–{to} day} other{{from}–{to} days}} |
| `todayWhyVaries` | {n, plural, =1{Your last cycle was {span}, so the window is wider. That is common, and it gets sharper as you log.} other{Your last {n} cycles were {span}, so the window is wider. That is common, and it gets sharper as you log.}} |
| `todayWhyFewBased` | {n, plural, =1{Based on 1 logged cycle ({span}).} other{Based on {n} logged cycles ({span}).}} |
| `todayWhyFewMore` | {more, plural, =1{Log 1 more to sharpen it.} other{Log {more} more to sharpen it.}} |
| `todayWhySteady` | {n, plural, =1{Based on your last cycle ({span}).} other{Based on your last {n} cycles ({span}).}} |
| `todayExpOwnTitle` | From your own periods |
| `todayExpOwnBody` | We average your last 6 cycles. Before that, we use the cycle length you chose. |
| `todayExpWindowTitle` | A window, not one day |
| `todayExpWindowBody` | Cycles move by a few days, so we show the days your period is likely to start. The more your cycles vary, the wider it is. |
| `todayExpSureTitle` | How sure we are |
| `todayExpSureBody` | Learning: no full cycle yet. Low: 1–2 cycles or cycles that vary a lot. Good and High: 3 or more steady cycles. |
| `todayExpLearnTitle` | It learns as you log |
| `todayExpLearnBody` | Each period you log updates the window right away. |
| `todayExpDisclaimer` | Estimates only, not medical advice or a method of contraception. |
| `todayPlanTitle` | Your daily plan |
| `todayPlanEnergyQ` | How is your energy? |
| `todayPlanLow` | Low |
| `todayPlanSteady` | Steady |
| `todayPlanHigh` | High |
| `todayPlanMove` | Move · {minutes} min |
| `todayPlanMeal` | Meal idea |
| `todayPlanCare` | Self-care |
| `todayPlanSwap` | Swap {title} |
| `todayPlanStop` | Stop if anything hurts. |
| `todayPlanUndone` | Mark as unfinished |
| `todayPlanDone` | Mark done |
| `todayIdeaMoveStrollTitle` | An easy outdoor stroll |
| `todayIdeaMoveStrollSteps` | Choose a flat route. Walk at a relaxed pace, then ease back for the last few minutes. |
| `todayIdeaMoveChairTitle` | Gentle chair mobility |
| `todayIdeaMoveChairSteps` | Sit comfortably, roll your shoulders and circle your ankles. Alternate slow seated marches with breaks. |
| `todayIdeaMoveLoopTitle` | Your neighborhood loop |
| `todayIdeaMoveLoopSteps` | Start with an easy walk. Pick up the pace until it feels comfortable, then finish slowly. |
| `todayIdeaMoveStretchTitle` | A standing stretch break |
| `todayIdeaMoveStretchSteps` | March gently in place. Alternate side reaches and gentle calf stretches, pausing between movements. |
| `todayIdeaMoveBriskTitle` | Brisk walking intervals |
| `todayIdeaMoveBriskSteps` | Walk easily to warm up. Alternate a minute of brisk walking with a minute at an easy pace. Cool down slowly. |
| `todayIdeaMoveCircuitTitle` | A living-room circuit |
| `todayIdeaMoveCircuitSteps` | Warm up with easy marching. Alternate chair sit-to-stands, wall push-ups and side steps, resting between rounds. |
| `todayIdeaMealChickpeaTitle` | Lemon chickpea bowl |
| `todayIdeaMealChickpeaSteps` | Rinse chickpeas and slice cucumber. Toss with cooked rice, lemon juice and olive oil. |
| `todayIdeaMealOatsTitle` | Peanut butter oats |
| `todayIdeaMealOatsSteps` | Simmer rolled oats in water until soft. Stir in peanut butter and top with sliced banana. |
| `todayIdeaMealLentilTitle` | Tomato lentil toast |
| `todayIdeaMealLentilSteps` | Warm cooked lentils with chopped tomatoes. Spoon over toasted bread and add fresh herbs. |
| `todayIdeaMealAvocadoTitle` | Avocado lime toast |
| `todayIdeaMealAvocadoSteps` | Mash avocado with lime juice. Spread onto toast and top with sliced tomatoes. |
| `todayIdeaMealYogurtTitle` | Yogurt and berry bowl |
| `todayIdeaMealYogurtSteps` | Spoon plain yogurt into a bowl. Add berries, oats and a sprinkle of cinnamon. |
| `todayIdeaMealTunaTitle` | Tuna and cucumber wrap |
| `todayIdeaMealTunaSteps` | Mix canned tuna with lemon juice and olive oil. Add sliced cucumber and roll in a tortilla. |
| `todayIdeaCareOutsideTitle` | A quiet minute outside |
| `todayIdeaCareOutsideSteps` | Step outside or sit by a window. Notice three sounds around you and let your shoulders relax. |
| `todayIdeaCareEveningTitle` | Set up a restful evening |
| `todayIdeaCareEveningSteps` | Choose a wind-down time. Set aside something comforting to read and dim a nearby light. |
| `todayIdeaCarePauseTitle` | Pause between tasks |
| `todayIdeaCarePauseSteps` | Put your phone aside, take a comfortable seat and give yourself a minute before starting your next task. |
| `todayPregJournal` | Your pregnancy journal |
| `todayPregDueToday` | Your due date is today |
| `todayPregTimeline` | Your pregnancy timeline |
| `todayPregDaysLeft` | {days, plural, =1{1 day until your due date} other{{days} days until your due date}} |
| `todayPregDueDate` | Estimated due date · {date} |
| `todayPregDueHelp` | Estimated due date |
| `todayPregAddDue` | Add estimated due date |
| `todayPregEditDue` | Edit due date |
| `todayPregClear` | Clear date |
| `calGoToday` | Go to today |
| `calMonth` | Month |
| `calYear` | Year |
| `calPrevMonth` | Previous month |
| `calNextMonth` | Next month |
| `calPrevYear` | Previous year |
| `calNextYear` | Next year |
| `calPredictionsUpdated` | Predictions updated |
| `calSaveError` | Couldn't save your period days. Try again. |
| `calLegendPredicted` | Predicted period |
| `calLegendPossible` | May start (wide window) |
| `calPredictedEst` | Predicted period (estimate) |
| `calCycleDay` | Cycle day {day} |
| `calPeriodStarted` | Period started |
| `calFlow` | Flow: {flow} |
| `calOvulationTest` | Ovulation test: {result} |
| `calPregnancyTest` | Pregnancy test: {result} |
| `calWater` | {count, plural, =1{1 glass of water} other{{count} glasses of water}} |
| `calFutureEmpty` | You can log this day when it comes. |
| `calNothingLogged` | No symptoms or activities logged. |
| `calLogDay` | Log this day |
| `calEditDay` | Edit this day |
| `calStatPeriodDays` | Period days logged |
| `calStatCycles` | Cycles tracked |
| `calNoDataBanner` | Log your last period to see predictions. |
| `calTapDays` | Tap the days you had your period. |
| `calDaysSelected` | {count, plural, =1{1 day selected} other{{count} days selected}} |
| `calSaving` | Saving… |
| `calFooterHint` | Tap a day to edit it. Future days can't be logged yet. |
| `calSemSeparator` | ,  |
| `calSemLogged` | logged period |
| `calSemPredicted` | predicted period |
| `calSemPossible` | period may start |
| `calSemFertile` | estimated fertile window |
| `calSemOvulation` | estimated ovulation |
| `calSemToday` | today |
| `calSemHasLog` | has a log |
| `calSemUnavailable` | unavailable |
| `insNeeds3` | Needs 3 cycles |
| `insVeryRegular` | Very regular |
| `insFairlyRegular` | Fairly regular |
| `insIrregular` | Irregular |
| `insAvgCycle` | Average cycle |
| `insPeriodSetting` | Period length (setting) |
| `insAvgPeriod` | Average period |
| `insCyclesLogged` | Cycles logged |
| `insRegularity` | Regularity |
| `insUnitDays` | {count, plural, =1{day} other{days}} |
| `insLog2` | Log 2 periods to see your cycle length. |
| `insUntilThen` | Until then, the numbers above come from your settings. |
| `insTopSymptoms` | Most logged symptoms |
| `insSymptomsEmpty` | Log your symptoms for a few days to see patterns. |
| `insTopMoods` | Most logged moods |
| `insMoodsEmpty` | Log your mood for a few days to see patterns. |
| `insDaySoFar` | Day {day} so far |
| `insYourCycles` | Your cycles |
| `insShowFewer` | Show fewer |
| `insSeeAll` | See all |
| `insDashHint` | Each dash is one day. Dark pink dashes are period days. |
| `insSemPeriodDays` | {count, plural, =1{1 period day} other{{count} period days}} |
| `insPeriodLength` | Period length |
| `insPeriodsLast` | {days, plural, =1{Your periods last 1 day on average} other{Your periods last {days} days on average}} |
| `msgReview` | Review your entry |
| `msgReviewSub` | Open the mood and symptoms you recorded today. |
| `msgCheckin` | Your daily check-in |
| `msgCheckinSub` | Record how you feel today. |
| `msgCalendar` | Your cycle calendar |
| `msgCalendarSub` | Browse previous days and edit an entry. |
| `msgGuides` | Guides for your day |
| `msgGuidesSub` | Read about your calendar, movement and meals. |

## 3.4 Today v2 (ask bubble, insights, my cycles) (`today_v2.json`, 55 texts)

| Key | English |
|---|---|
| `tdAskDefault` | Why do you feel like this today? Ask Petaly |
| `tdAskPeriodQ` | What can help me feel better during my period? |
| `tdLogSymptoms` | Log your symptoms |
| `tdLoggedToday` | Logged today |
| `tdSymptomsToExpect` | Symptoms to expect |
| `tdChanceTitle` | Chance of pregnancy today |
| `tdChanceLow` | Low |
| `tdChanceMedium` | Medium |
| `tdChanceHigh` | High |
| `tdChanceLowBody` | You are outside your estimated fertile window. The chance is lower, but never zero. |
| `tdChanceHighBody` | You are in your estimated fertile window. Sperm can live up to 5 days, and the egg about 1 day after ovulation. |
| `tdStEstimateT` | Only an estimate |
| `tdStEstimateB` | These days are estimated from your own logs and can be wrong. Petaly is not a form of contraception. |
| `tdStMen1T` | During your period |
| `tdStMen1B` | Cramps, low energy and lower back pain are common in the first days, as the uterus sheds its lining. |
| `tdStMen2T` | What can help |
| `tdStMen2B` | Warmth on your belly, gentle movement, enough water and iron-rich food like lentils or spinach. |
| `tdStMen3T` | When to see a doctor |
| `tdStMen3B` | If you soak a pad or tampon every hour for several hours, have severe pain, or feel faint, talk to a doctor. |
| `tdStFol1T` | Energy coming back |
| `tdStFol1B` | Estrogen rises after your period. Many people feel lighter, more focused and more social. |
| `tdStFol2T` | Skin and mood |
| `tdStFol2B` | Skin often looks clearer and mood feels steadier in this phase. |
| `tdStFol3T` | Make the most of it |
| `tdStFol3B` | A good time to start a new habit or a harder workout, if you feel like it. |
| `tdStFer1T` | Your fertile days |
| `tdStFer1B` | Discharge may become clearer and more slippery, and desire may rise. |
| `tdStFer2T` | Small signs |
| `tdStFer2B` | Some feel mild bloating, breast tenderness or a short twinge on one side of the lower belly. |
| `tdStOvu1T` | Around ovulation |
| `tdStOvu1B` | An egg is released. Some feel a short twinge on one side of the lower belly. |
| `tdStOvu2T` | Body signs |
| `tdStOvu2B` | Clear, stretchy discharge is common, and body temperature rises slightly afterwards. |
| `tdStLut1T` | Before your period |
| `tdStLut1B` | Progesterone rises, then both hormones drop. Bloating, cravings, tender breasts and mood changes are common. |
| `tdStLut2T` | What can help |
| `tdStLut2B` | Regular meals, less salt and caffeine, good sleep and gentle movement can ease PMS. |
| `tdStLut3T` | When to see a doctor |
| `tdStLut3B` | If mood changes are very strong or get in the way of daily life, talk to a doctor. Help exists. |
| `tdStoryClose` | Close |
| `tdStoryNext` | Next |
| `tdStoryPrev` | Previous |
| `tdStoryAsk` | Ask Petaly about it |
| `tdMyCycles` | My cycles |
| `tdPrevCycle` | Previous cycle length |
| `tdPrevPeriod` | Previous period length |
| `tdNormal` | Normal |
| `tdOutside` | Outside the usual range |
| `tdRangesNote` | Usual ranges: cycle 21–35 days, period 2–7 days. Education only, not a diagnosis. |
| `tdCyclesEmpty` | Log two periods to see your cycle length here. |
| `tdLogPast` | Log past periods |
| `tdAskSymptom` | {symptom} today? Ask Petaly why |
| `tdAskSymptomQ` | I logged {symptom} today. Why might that be, and what can help? |
| `tdAskPeriod` | Day {day} of your period? Ask Petaly what helps |
| `tdStoryOf` | Story {index} of {total} |

## 3.5 Daily log (`daylog.json`, 65 texts)

| Key | English |
|---|---|
| `logPrevDay` | Previous day |
| `logNextDay` | Next day |
| `logCycleDay` | Cycle day {day} |
| `logSearchHint` | Search symptoms, mood, tests… |
| `logSearchClear` | Clear search |
| `logNoMatch` | Nothing matches “{query}”. Try another word. |
| `logCategories` | Categories |
| `logEdit` | Edit |
| `logEditCategories` | Edit categories |
| `logSaveDay` | Save day |
| `logSavedToday` | Saved for today. |
| `logSavedOn` | Saved for {date}. |
| `logSaveDayError` | Couldn't save this day. Try again. |
| `logSaveStorageError` | Couldn't save. Your phone may be out of storage. Free some space and try again. |
| `logCatPeriod` | Period |
| `logCatMood` | Mood |
| `logCatSymptoms` | Symptoms |
| `logCatDischarge` | Vaginal discharge |
| `logCatSex` | Sex and sex drive |
| `logCatActivity` | Physical activity |
| `logCatTests` | Tests |
| `logCatPills` | Pills |
| `logCatWater` | Water |
| `logCatWeight` | Weight |
| `logCatTemperature` | Basal temperature |
| `logCatNotes` | Notes |
| `logKwPeriod` | flow started bleeding |
| `logKwWater` | drink glasses |
| `logKwWeight` | kg lb |
| `logKwTemperature` | body temperature |
| `logKwTests` | ovulation pregnancy test |
| `logKwPills` | add pill birth control |
| `logPeriodStarted` | Period started this day |
| `logOvulationTest` | Ovulation test result |
| `logPregnancyTest` | Pregnancy test result |
| `logWaterServing` | 1 glass = 250 ml |
| `logWaterLess` | One glass less |
| `logWaterMore` | One glass more |
| `logWaterGoal` | {goal, plural, =1{/ 1 glass} other{/ {goal} glasses}} |
| `logWaterValue` | {goal, plural, =1{{count} of 1 glass} other{{count} of {goal} glasses}} |
| `logWeightPrompt` | Log your weight |
| `logWeightPicker` | Your weight |
| `logTempPrompt` | Log your temperature |
| `logClearWeight` | Clear weight |
| `logEditWeight` | Edit weight |
| `logClearTemp` | Clear basal temperature |
| `logEditTemp` | Edit basal temperature |
| `logUnitKg` | kg |
| `logUnitLb` | lb |
| `logBirthControl` | Birth control pill |
| `logOtherPills` | Other pills |
| `logAddPill` | Add pill |
| `logEditPills` | Edit pills |
| `logNotesHintToday` | Anything else about today? |
| `logNotesHintDay` | Anything else about this day? |
| `logLayoutHint` | Drag to reorder. Turn off what you don’t track. |
| `logReorder` | Reorder {category} |
| `logAlwaysOn` | Always on |
| `logShowCategory` | Show {category} |
| `logResetDefault` | Reset to default |
| `logPillsHint` | Vitamins, iron, pain relief… Add the ones you take, then tick them in your log. |
| `logPillName` | Pill name |
| `logPillDuplicate` | This pill is already in your list. |
| `logNoPills` | No pills yet. |
| `logRemovePill` | Remove {pill} |

## 3.6 Daily log v2 (other, charts, patterns) (`log_v2.json`, 34 texts)

| Key | English |
|---|---|
| `logCatOther` | Other |
| `lblOthStress` | Stress |
| `lblOthTravel` | Travel |
| `lblOthMeditation` | Meditation |
| `lblOthJournaling` | Journaling |
| `lblOthPelvic` | Pelvic floor exercises |
| `lblOthBreathing` | Breathing exercises |
| `lblOthIllness` | Illness or injury |
| `lblOthAlcohol` | Alcohol |
| `lblOthPoorSleep` | Poor sleep |
| `logKwOther` | lifestyle habits |
| `logViewChart` | View chart |
| `chartLast90` | Last 90 days |
| `chartEmpty` | Log at least 2 days to see your chart. |
| `chartTempNote` | After ovulation, temperature often rises by about 0.2–0.5 °C and stays up until the next period. Measure at the same time each morning, before getting up. This is not a form of contraception. |
| `chartWeightNote` | Weight can go up a little before and during your period, mostly from water. Look at the trend, not one day. |
| `chartPeriodBand` | Period days |
| `patTitle` | My symptom patterns |
| `patCurrent` | Current |
| `patLegPeriod` | Period |
| `patLegFertile` | Fertile days |
| `patLegLogged` | Logged |
| `patAsk` | Ask Petaly about this |
| `patEmptyTitle` | Track your symptoms to: |
| `patEmpty1` | See them across your cycles |
| `patEmpty2` | Spot when they come back |
| `patEmpty3` | Understand them with Petaly |
| `patPeriod` | {total, plural, other{You logged it during your period in {count} of your last {total} cycles.}} |
| `patAfter` | {total, plural, other{You logged it in the days after your period in {count} of your last {total} cycles.}} |
| `patFertile` | {total, plural, other{You logged it around your fertile window in {count} of your last {total} cycles.}} |
| `patBefore` | {total, plural, other{You logged it between your fertile window and your next period in {count} of your last {total} cycles.}} |
| `patNotYet` | {count, plural, =1{Logged once so far. Log it in 2 cycles to spot a pattern.} other{Logged {count} times so far. Log it in 2 cycles to spot a pattern.}} |
| `patQuestion` | I often log {symptom} at the same time in my cycle. Why might that be, and what can help? |
| `patPage` | {index} of {total} |

## 3.7 Stored values shown to the user (symptoms, moods, flows, goals…) (`labels.json`, 72 texts)

| Key | English |
|---|---|
| `lblMoodCalm` | Calm |
| `lblMoodHappy` | Happy |
| `lblMoodEnergetic` | Energetic |
| `lblMoodLow` | Low |
| `lblMoodIrritable` | Irritable |
| `lblMoodAnxious` | Anxious |
| `lblMoodSensitive` | Sensitive |
| `lblMoodSwings` | Mood swings |
| `lblSymNone` | Everything is fine |
| `lblSymCramps` | Cramps |
| `lblSymHeadache` | Headache |
| `lblSymBloating` | Bloating |
| `lblSymFatigue` | Fatigue |
| `lblSymAcne` | Acne |
| `lblSymBackPain` | Back pain |
| `lblSymNausea` | Nausea |
| `lblSymCravings` | Cravings |
| `lblSymTenderBreasts` | Tender breasts |
| `lblSymAbdominalPain` | Abdominal pain |
| `lblSymInsomnia` | Insomnia |
| `lblSymDizziness` | Dizziness |
| `lblSymDiarrhea` | Diarrhea |
| `lblSymConstipation` | Constipation |
| `lblSymJointPain` | Joint pain |
| `lblFlowNone` | None |
| `lblFlowLight` | Light |
| `lblFlowMedium` | Medium |
| `lblFlowHeavy` | Heavy |
| `lblDisNone` | No discharge |
| `lblDisCreamy` | Creamy |
| `lblDisWatery` | Watery |
| `lblDisSticky` | Sticky |
| `lblDisEggWhite` | Egg white |
| `lblDisSpotting` | Spotting |
| `lblDisUnusual` | Unusual |
| `lblSexNone` | Didn’t have sex |
| `lblSexProtected` | Protected sex |
| `lblSexUnprotected` | Unprotected sex |
| `lblSexMasturbation` | Masturbation |
| `lblSexHighDrive` | High sex drive |
| `lblSexNeutralDrive` | Neutral sex drive |
| `lblSexLowDrive` | Low sex drive |
| `lblActNone` | Didn’t exercise |
| `lblActWalking` | Walking |
| `lblActYoga` | Yoga |
| `lblActGym` | Gym |
| `lblActRunning` | Running |
| `lblActCycling` | Cycling |
| `lblActSwimming` | Swimming |
| `lblActDancing` | Dancing |
| `lblActTeamSports` | Team sports |
| `lblPillOnTime` | Taken on time |
| `lblPillLate` | Taken late |
| `lblPillMissed` | Missed |
| `lblTestPositive` | Positive |
| `lblTestNegative` | Negative |
| `lblTestUnclear` | Unclear |
| `lblTestFaintLine` | Faint line |
| `lblGoalTrack` | Track my cycle |
| `lblGoalBody` | Understand my energy |
| `lblGoalTrying` | Trying to conceive |
| `lblGoalPregnancy` | Follow my pregnancy |
| `lblHealthTrack` | Track my cycle |
| `lblHealthSymptoms` | Understand my symptoms |
| `lblHealthLearn` | Learn about my health |
| `lblHealthPregnancy` | Pregnancy planning |
| `lblFocusCycle` | Cycle Tracking |
| `lblFocusSymptoms` | Symptom Insights |
| `lblFocusPregnancy` | Pregnancy Journey |
| `lblPatternRegular` | Regular |
| `lblPatternIrregular` | Irregular |
| `lblPatternNone` | No periods right now |

## 3.8 Insights (`insights_v2.json`, 46 texts)

| Key | English |
|---|---|
| `ins2AvgCycle` | Average cycle length |
| `ins2AvgPeriod` | Average period length |
| `ins2Variation` | Cycle length variation |
| `ins2Regular` | Regular |
| `ins2Irregular` | Irregular |
| `ins2NeedMore` | Needs 3 cycles |
| `ins2InfoCycle` | A cycle runs from the first day of one period to the day before the next. For adults, 21 to 35 days is usual, and it can change a little from month to month. |
| `ins2InfoPeriod` | Bleeding usually lasts 2 to 7 days. Periods longer than 7 days, or very heavy ones, are worth mentioning to a doctor. |
| `ins2InfoVariation` | The difference between your longest and shortest recent cycles. Up to 7 days is considered regular. Stress, travel, illness or changes in weight can make it vary. |
| `ins2GotIt` | Got it |
| `ins2Trends` | Cycle trends |
| `ins2TrendEmpty` | Log 2 periods to see how your cycle length changes. |
| `ins2Band` | Usual range (21–35 days) |
| `ins2LegOvulation` | Ovulation |
| `ins2Last3` | Last 3 |
| `ins2All` | All |
| `ins2History` | Cycle history |
| `ins2Report` | Report for a doctor |
| `ins2ReportBody` | A clear summary of your cycles and symptoms to share at your next appointment. |
| `ins2ReportCta` | Create report |
| `ins2AskTitle` | Questions about your cycle? |
| `ins2AskBody` | Petaly explains your own patterns in plain words. |
| `repPreview` | Report preview |
| `repShare` | Share PDF |
| `repTitle` | Cycle report |
| `repSummary` | Summary |
| `repCycles` | Cycles |
| `repColStart` | Start |
| `repColCycle` | Cycle |
| `repColPeriod` | Period |
| `repInProgress` | in progress |
| `repSymptoms` | Most logged symptoms |
| `repMoods` | Most logged moods |
| `repNone` | Nothing logged yet. |
| `repDisclaimer` | Made with Petaly from the user’s own logs. Predictions are estimates. This report is not a diagnosis. |
| `repNoData` | Log at least one period to create a report. |
| `repError` | Couldn’t create the report. Please try again. |
| `ins2Based` | {count, plural, =0{Log your periods to see your insights} =1{Based on 1 cycle you logged} other{Based on {count} cycles you logged}} |
| `ins2VarDays` | {days, plural, =0{No variation} =1{1 day} other{{days} days}} |
| `ins2TrendAllIn` | {count, plural, =1{Your last complete cycle was within the usual range.} other{Your last {count} complete cycles were within the usual range.}} |
| `ins2TrendSomeOut` | {out, plural, =1{1 of your last {total} cycles was outside the usual range. This can happen; if it keeps happening, talk to a doctor.} other{{out} of your last {total} cycles were outside the usual range. If it keeps happening, talk to a doctor.}} |
| `repCoverage` | Covers {from} – {to} |
| `repCreated` | Created on {date} |
| `repFor` | For {name} |
| `repTimesDays` | {count, plural, =1{1 time · cycle day {from}} other{{count} times · cycle days {from}–{to}}} |
| `insCycleSetting` | Cycle length (setting) |

## 3.9 Weekly AI report (`weekly_report.json`, 8 texts)

| Key | English |
|---|---|
| `wrTitle` | Your weekly report |
| `wrLockedBody` | Every week, Petaly reads your logs and writes a short, personal summary: what changed, what stood out, and one tip for the week ahead. |
| `wrCreate` | Write my report |
| `wrWriting` | Petaly is writing your report… |
| `wrNotEnough` | Log at least 2 days this week to get your report. |
| `wrUpdate` | Update the report |
| `wrNote` | Written by AI from your logs. Education only, not medical advice. |
| `wrWeekOf` | Week of {date} |

## 3.10 Advice library (`advice.json`, 33 texts)

| Key | English |
|---|---|
| `advTitle` | Daily advice |
| `advSubtitle` | Short, plain reads about your cycle and your body. |
| `advSearchHint` | Search articles |
| `advClearSearch` | Clear search |
| `advAll` | All |
| `advSaved` | Saved |
| `advGettingStarted` | Getting started |
| `advSeeAll` | See all |
| `advSeeAllIn` | See all in {section} |
| `advFeatured` | Featured · {category} |
| `advFeaturedLabel` | Featured: {title} |
| `advRead` | Read |
| `advReadingTime` | {minutes, plural, other{{minutes} min read}} |
| `advReadingTimeLong` | {minutes, plural, =1{1 minute read} other{{minutes} minute read}} |
| `advArticleCount` | {count, plural, =1{1 article} other{{count} articles}} |
| `advNoMatchTitle` | No articles match "{query}". |
| `advNoMatchHint` | Try another word, like cramps, sleep or ovulation. |
| `advSavedEmptyTitle` | Nothing saved yet. |
| `advSavedEmptyHint` | Tap the bookmark at the top of any article to keep it here for later. |
| `advSaveArticle` | Save article |
| `advRemoveSaved` | Remove from saved |
| `advDoctorTitle` | When to see a doctor |
| `advSources` | Sources |
| `advEducationNote` | Education only, not medical advice. If something worries you, talk to a doctor or nurse. |
| `advKeepReading` | Keep reading |
| `advCatCycle` | Your cycle |
| `advCatPeriods` | Periods |
| `advCatSymptoms` | Symptoms & body |
| `advCatFertility` | Fertility & trying |
| `advCatPregnancy` | Pregnancy basics |
| `advCatMind` | Mind & mood |
| `advCatNutrition` | Nutrition & movement |
| `advCatApp` | Using Petaly |

## 3.11 7-day programs (`programs.json`, 41 texts)

| Key | English |
|---|---|
| `progSection` | 7-day programs |
| `progStart` | Start the program |
| `progDoneButton` | Mark today as done |
| `progDoneToday` | Done for today. See you tomorrow! |
| `progComplete` | Program complete! 🎉 |
| `progCompleteBody` | You kept going for 7 days. Keep what helped you most. |
| `progStop` | Stop the program |
| `progAgain` | Start again |
| `progSleepName` | Sleep better before your period |
| `progSleepDesc` | 7 small steps for calmer evenings and deeper sleep. |
| `progSleepD1T` | Set a wind-down time |
| `progSleepD1B` | Pick a time 30 minutes before bed to dim the lights and put screens away. |
| `progSleepD2T` | Cool, dark, quiet |
| `progSleepD2B` | Make your room a little cooler and darker tonight. Body temperature often rises before your period. |
| `progSleepD3T` | Caffeine curfew |
| `progSleepD3B` | No caffeine after 2 pm today, and notice how you fall asleep. |
| `progSleepD4T` | A short evening walk |
| `progSleepD4B` | Ten minutes of gentle walking in the early evening can help you sleep more deeply. |
| `progSleepD5T` | A magnesium-rich dinner |
| `progSleepD5B` | Add leafy greens, nuts or legumes to dinner. Many people find it calming. |
| `progSleepD6T` | Write it down |
| `progSleepD6B` | Spend five minutes writing tomorrow’s to-dos so your mind can rest. |
| `progSleepD7T` | Keep the rhythm |
| `progSleepD7B` | Go to bed and wake up at the same time, even at the weekend. You’ve built a routine! |
| `progPmsName` | Ease PMS naturally |
| `progPmsDesc` | 7 days of small habits for the week before your period. |
| `progPmsD1T` | Notice your signs |
| `progPmsD1B` | Log how you feel today. Knowing your own signs is the first step. |
| `progPmsD2T` | Less salt, more water |
| `progPmsD2B` | Choose fresh foods over salty snacks and drink water through the day to ease bloating. |
| `progPmsD3T` | Move gently |
| `progPmsD3B` | Twenty minutes of walking, yoga or dancing can lift your mood and ease cramps. |
| `progPmsD4T` | Steady meals |
| `progPmsD4B` | Eat regular meals with protein and fibre to keep energy and cravings steadier. |
| `progPmsD5T` | Breathe out stress |
| `progPmsD5B` | Try 4-7-8 breathing for two minutes: in for 4, hold for 7, out for 8. |
| `progPmsD6T` | Warmth and rest |
| `progPmsD6B` | Plan a cosy evening: a warm drink, a heat pad and an early night. |
| `progPmsD7T` | Plan ahead |
| `progPmsD7B` | Note what helped most this week and plan it for the days before your next period. |
| `progDayOf` | Day {day} of 7 |

## 3.12 Ask Petaly (AI chat) (`ask.json`, 22 texts)

| Key | English |
|---|---|
| `askTitle` | Ask Petaly |
| `askIntro` | Why do you feel like this today? Answers based on your own logs. |
| `askEducation` | Education only, not medical advice. |
| `askSuggestToday` | Why do I feel like this today? |
| `askSuggestTired` | Why am I so tired? |
| `askSuggestNormal` | What’s normal during my cycle? |
| `askSuggestCravings` | Why do I get cravings before my period? |
| `askHint` | Ask about your body or your cycle… |
| `askSend` | Send |
| `askThinking` | Petaly is thinking… |
| `askConsentTitle` | Before your first question |
| `askConsentBody` | To answer, Petaly sends your question and a short summary of your recent logs (cycle day, phase, symptoms and moods, never your name or notes) to an AI service run by NVIDIA. Nothing is stored. Answers are education only, not medical advice. |
| `askConsentAgree` | I agree |
| `askConsentNotNow` | Not now |
| `askLimit` | You’ve used today’s free questions. Come back tomorrow. |
| `askErrNotConfigured` | The assistant isn’t ready yet. Please try again later. |
| `askErrBusy` | Lots of questions right now. Try again in a minute. |
| `askErrOffline` | Can’t reach the assistant. Check your connection. |
| `askErrFailed` | Something went wrong. Please try again. |
| `askNewChat` | New conversation |
| `askNotSaved` | This conversation is not saved. |
| `askLeft` | {count, plural, =1{1 free question left today} other{{count} free questions left today}} |

## 3.13 Messages and Petaly threads (`messages_v2.json`, 31 texts)

| Key | English |
|---|---|
| `msgFromLuma` | From Petaly |
| `msgEmpty` | Petaly will write to you here as your cycle moves on and when you log symptoms. |
| `msgToday` | Today |
| `msgYesterday` | Yesterday |
| `msgUnread` | Unread |
| `msgThPeriod` | Your period is here |
| `msgThFollicular` | Energy coming back |
| `msgThFertile` | It’s your fertile window |
| `msgThOvulation` | It’s ovulation time |
| `msgThLuteal` | Your luteal phase |
| `msgSymAsk` | How strong is it today? |
| `msgMild` | Mild |
| `msgStrong` | Strong |
| `msgSevere` | Very strong |
| `msgRespMild` | Good to hear it’s mild. Here’s something that often helps: |
| `msgRespStrong` | Sorry it’s strong today. Rest if you can. A pharmacist can advise on pain relief that suits you. This often helps too: |
| `msgRespSevere` | If it’s very strong, sudden, or not like your usual, please contact a doctor. Get urgent help for severe pain with fever, fainting, or very heavy bleeding. |
| `msgSymPreview` | A quick check-in, and a few things that can help. |
| `msgAskMore` | Ask Petaly more |
| `msgThanks` | Thanks |
| `msgTyping` | Petaly is typing… |
| `msgTipCramps` | Warmth on your lower belly, gentle stretching or a short walk can ease cramps. |
| `msgTipHeadache` | Drink water, rest in a quiet, dim room, and try to keep regular meals and sleep. |
| `msgTipBloating` | Less salt, small meals, plenty of water and a gentle walk often help with bloating. |
| `msgTipFatigue` | Go to bed a little earlier, eat iron-rich foods like lentils or spinach, and get some daylight. |
| `msgTipAcne` | Wash gently twice a day, avoid picking, and choose non-comedogenic products. |
| `msgTipBackPain` | Warmth, gentle stretches and changing position often can ease back pain. |
| `msgTipNausea` | Small, frequent meals, ginger and fresh air can help. Get medical help if you can’t keep fluids down. |
| `msgTipCravings` | Regular meals with protein and fibre keep your energy steadier; a small treat is fine too. |
| `msgSymTitle` | {symptom}: a quick check-in |
| `msgSymIntro` | Hi! You logged {symptom}. Let’s look at it together. |

## 3.14 Notifications centre (`notifications_center.json`, 12 texts)

| Key | English |
|---|---|
| `ncTitle` | Notifications |
| `ncNew` | New |
| `ncEarlier` | Earlier |
| `ncUpcoming` | Coming up |
| `ncEmpty` | You’re all caught up. |
| `ncReminderSettings` | Reminder settings |
| `ncNoUpcoming` | Turn on reminders to plan check-ins and cycle alerts. |
| `ncNextPeriod` | Next period (estimate): {date} |
| `ncNextFertile` | Fertile window from {date} (estimate) |
| `ncDailyAt` | Daily check-in reminder at {time} |
| `ncPillAt` | Pill reminder at {time} |
| `ncBellNew` | {count, plural, =0{Notifications} =1{Notifications, 1 new} other{Notifications, {count} new}} |

## 3.15 Symptom heads-up (`heads_up.json`, 7 texts)

| Key | English |
|---|---|
| `remPatterns` | Symptom heads-up |
| `remPatternsHint` | The morning a symptom you often log may come back (from your patterns). |
| `notifPatternBody` | You often log it at this point in your cycle. Plan something gentle for yourself today. |
| `ciGood` | 😊 Good |
| `ciOkay` | 😐 Okay |
| `ciLow` | 😔 Low |
| `notifPatternTitle` | {symptom} may come back today |

## 3.16 Cycle in review (`recap.json`, 14 texts)

| Key | English |
|---|---|
| `rcCard` | Your last cycle in review |
| `rcInRange` | That’s within the usual range of 21 to 35 days. |
| `rcOutRange` | That’s outside the usual 21 to 35 days. One cycle like this can happen; if it repeats, talk to a doctor. |
| `rcPeriodBody` | A usual period lasts 2 to 7 days. |
| `rcLoggedBody` | Every day you log makes your estimates and patterns more accurate. |
| `rcMoodBody` | Moods often follow your hormones across the cycle. |
| `rcEndT` | Ready for a new cycle |
| `rcEndB` | Your estimates are updated. See you at your next review. |
| `rcLengthT` | {days, plural, =1{Your cycle lasted 1 day} other{Your cycle lasted {days} days}} |
| `rcPeriodT` | {days, plural, =1{Your period lasted 1 day} other{Your period lasted {days} days}} |
| `rcLoggedT` | {days, plural, =0{No days logged this time} =1{You logged 1 day} other{You logged {days} days}} |
| `rcSymptomT` | Most logged: {symptom} |
| `rcSymptomB` | {count, plural, =1{Logged once. Ask Petaly what may help next time.} other{Logged {count} times. Ask Petaly what may help next time.}} |
| `rcMoodT` | Your most common mood: {mood} |

## 3.17 Pregnancy mode (`pregnancy.json`, 97 texts)

| Key | English |
|---|---|
| `pgTri1` | First trimester |
| `pgTri2` | Second trimester |
| `pgTri3` | Third trimester |
| `pgThisWeek` | This week |
| `pgYourBaby` | Your baby |
| `pgYourBody` | Your body |
| `pgTip` | Tip for this week |
| `pgWarnTitle` | When to call for help |
| `pgWarn` | Call your doctor or maternity unit right away for bleeding, severe belly pain, fluid leaking, a strong headache or blurred vision, fever, or if your baby moves less than usual. |
| `pgPickWeek` | Select your pregnancy week |
| `pgPickWeekHint` | We’ll work out your due date. You can change it anytime. |
| `pgUseDueDate` | I know my due date |
| `pgSave` | Save |
| `pgEmptyTitle` | Follow your pregnancy week by week |
| `pgEmptyBody` | Add your current week or your due date to see how your baby grows. |
| `pgAdd` | Add week or due date |
| `pgChange` | Change week or due date |
| `pgDetails` | See this week |
| `pgPast` | Your due date has passed. If your baby is here, congratulations! You can change your goal in Settings. |
| `pgUnitCm` | cm |
| `pgUnitG` | g |
| `pgUnitKg` | kg |
| `pgAbout` | about |
| `pgFruitPoppySeed` | a poppy seed |
| `pgFruitSesameSeed` | a sesame seed |
| `pgFruitLentil` | a lentil |
| `pgFruitBlueberry` | a blueberry |
| `pgFruitOlive` | an olive |
| `pgFruitCherry` | a cherry |
| `pgFruitStrawberry` | a strawberry |
| `pgFruitChestnut` | a chestnut |
| `pgFruitKiwi` | a kiwi |
| `pgFruitLemon` | a lemon |
| `pgFruitPeach` | a peach |
| `pgFruitApple` | an apple |
| `pgFruitAvocado` | an avocado |
| `pgFruitPear` | a pear |
| `pgFruitBellPepper` | a bell pepper |
| `pgFruitMango` | a mango |
| `pgFruitBanana` | a banana |
| `pgFruitCarrot` | a carrot |
| `pgFruitSweetPotato` | a sweet potato |
| `pgFruitGrapefruit` | a grapefruit |
| `pgFruitCorn` | an ear of corn |
| `pgFruitBroccoli` | a head of broccoli |
| `pgFruitLettuce` | a lettuce |
| `pgFruitCucumber` | a cucumber |
| `pgFruitEggplant` | an eggplant |
| `pgFruitSquash` | a butternut squash |
| `pgFruitCoconut` | a coconut |
| `pgFruitPineapple` | a pineapple |
| `pgFruitCantaloupe` | a cantaloupe melon |
| `pgFruitCabbage` | a cabbage |
| `pgFruitPumpkin` | a small pumpkin |
| `pgFruitHoneydew` | a honeydew melon |
| `pgFruitRomaine` | a head of romaine lettuce |
| `pgFruitWatermelon` | a small watermelon |
| `pgS0Baby` | The tiny embryo settles into the lining of the uterus. The neural tube, which becomes the brain and spinal cord, starts to form. |
| `pgS0Body` | You may notice a missed period, tender breasts, tiredness or mild cramps. A home pregnancy test can usually detect the pregnancy hormone by now. |
| `pgS0Tip` | If you haven’t yet, start a daily folic acid supplement and book a first appointment with a doctor or midwife. |
| `pgS1Baby` | The heart begins to beat, and tiny buds that become arms and legs appear. The face starts to take shape. |
| `pgS1Body` | Nausea, often called morning sickness, can come at any time of day. Tiredness and needing to pee more are common too. |
| `pgS1Tip` | Small, frequent meals and dry snacks can ease nausea. Get medical help if you can’t keep fluids down. |
| `pgS2Baby` | All the major organs are forming. Fingers and toes separate, and the baby makes small movements you can’t feel yet. |
| `pgS2Body` | Your waist may start to thicken. Nausea often eases toward the end of the first trimester. |
| `pgS2Tip` | Ask about first-trimester screening and the dating scan. |
| `pgS3Baby` | The bones are hardening, and the baby can make facial expressions. |
| `pgS3Body` | Many people feel more energetic in the second trimester, and the bump may start to show. |
| `pgS3Tip` | Gentle regular exercise, like walking or swimming, is usually good for you and your baby. |
| `pgS4Baby` | The baby can now hear sounds. Fine hair and a protective coating cover the skin. |
| `pgS4Body` | You may feel the first flutters of movement, often between weeks 16 and 22. |
| `pgS4Tip` | The mid-pregnancy anatomy scan usually happens around weeks 18 to 22. |
| `pgS5Baby` | The baby is gaining weight, sleeps and wakes in cycles, and the movements get stronger. |
| `pgS5Body` | Backache, leg cramps and heartburn can appear as your bump grows. |
| `pgS5Tip` | Sleeping on your side, with a pillow between your knees, can be more comfortable. |
| `pgS6Baby` | The lungs keep developing, and the eyes can open and close. The baby reacts to light and sound. |
| `pgS6Body` | You may feel short of breath or notice swollen feet. A glucose test is often offered around now. |
| `pgS6Tip` | From week 28, get to know your baby’s usual pattern of movements. |
| `pgS7Baby` | The baby is putting on fat, which will help control body temperature after birth. |
| `pgS7Body` | Practice contractions can tighten your belly now and then, and sleep may get harder. |
| `pgS7Tip` | Start thinking about your birth preferences and who will support you. |
| `pgS8Baby` | Most organs are mature; the lungs are among the last to finish. Many babies turn head down. |
| `pgS8Body` | Pressure low in your belly and needing to pee often are common as the baby moves lower. |
| `pgS8Tip` | Pack a hospital bag and keep important phone numbers close at hand. |
| `pgS9Baby` | From week 37 the baby is considered full term and ready for life outside the womb. |
| `pgS9Body` | Watch for signs of labour: regular contractions that get stronger, or your waters breaking. |
| `pgS9Tip` | Rest when you can, and call your maternity unit if you think labour has started. |
| `pgS10Baby` | Going past the due date is common. The baby keeps growing and is checked more closely. |
| `pgS10Body` | Your care team may talk with you about extra checks and when to consider starting labour. |
| `pgS10Tip` | Keep paying attention to movements, and call your maternity unit right away if they slow down. |
| `pgWeek` | Week {week} |
| `pgWeekDay` | {day, plural, =0{Week {week}} other{Week {week}, day {day}}} |
| `pgSizeOf` | About the size of {fruit} |
| `pgDaysToGo` | {days, plural, =0{Due today} =1{1 day to go} other{{days} days to go}} |
| `pgDue` | Due {date} |
| `pgProgress` | {week} of 40 weeks |
| `pgAskQ` | I’m in week {week} of my pregnancy. What’s normal to feel this week, and what can help? |

## 3.18 Trying to conceive (`ttc.json`, 24 texts)

| Key | English |
|---|---|
| `ttcFertileTitle` | Your fertile window is open |
| `ttcFertileBody` | These are your best days to try. Ovulation tests can show the hormone surge 24 to 36 hours before ovulation. |
| `ttcSoonBody` | Start ovulation tests a few days before, at the same time each day. |
| `ttcTestInBody` | Tests are most reliable from the day your period is due, unless your period starts first. |
| `ttcTestNow` | You can take a pregnancy test now |
| `ttcTestNowBody` | Your period is due. Most tests are reliable from today, and morning urine gives the clearest result. |
| `ttcPositiveTitle` | A positive pregnancy test? |
| `ttcPositiveBody` | Congratulations! Even a faint line usually means pregnant. Book an appointment to confirm, and let Petaly follow your pregnancy. |
| `ttcSwitch` | Switch to pregnancy mode |
| `ttcLogOvu` | Log ovulation test |
| `ttcLogPreg` | Log pregnancy test |
| `ttcStripTitle` | Read your ovulation test |
| `ttcStripHint` | Slide until the test line looks like the one on your strip. |
| `ttcControl` | Control line |
| `ttcTestLine` | Test line |
| `ttcStripNeg` | Lighter than the control line: negative. |
| `ttcStripClose` | Almost as dark: your surge may be starting. Test again later today. |
| `ttcStripPos` | As dark or darker: positive. Ovulation is likely in the next 24 to 36 hours. |
| `ttcStripDone` | Done |
| `ttcReadStrip` | Read my strip |
| `ttcSoonTitle` | {days, plural, =1{Fertile window tomorrow} other{Fertile window in {days} days}} |
| `ttcTestIn` | {days, plural, =1{Time for a pregnancy test tomorrow} other{Time for a pregnancy test in {days} days}} |
| `ttcTests` | {count, plural, =0{No ovulation test this cycle yet} =1{1 ovulation test this cycle} other{{count} ovulation tests this cycle}} |
| `ttcLhPositive` | Positive on {date}. Ovulation usually follows within 1 to 2 days (estimate). |

## 3.19 Premium paywall v2 (`paywall.json`, 10 texts)

| Key | English |
|---|---|
| `pwHeadlineTrial` | Try Petaly Premium free for {days, plural, =1{1 day} other{{days} days}} |
| `pwNoPaymentToday` | No payment due today |
| `pwTodayTitle` | Today |
| `pwTodayBody` | Full access to Premium starts, free. |
| `pwAnytimeTitle` | Any time |
| `pwAnytimeBody` | Cancel in your App Store settings. Nothing is charged before the trial ends. |
| `pwChargeTitle` | Day {day} |
| `pwChargeBody` | Your subscription starts at {rate}, unless you cancel before. |
| `pwIncluded` | What’s included |
| `pwBestValue` | Best value |

## 3.20 Settings, reminders, premium, privacy (`settings.json`, 145 texts)

| Key | English |
|---|---|
| `setTitle` | Settings |
| `setPremiumActive` | Active |
| `setPremiumSoon` | Coming soon · Tracking stays free |
| `setManageSubscription` | Manage subscription |
| `setPrivacyPolicy` | Privacy policy |
| `setTerms` | Terms of use |
| `setDefaultCycle` | Default cycle length |
| `setPeriodLength` | Period length |
| `setLengthsHint` | Used until you have logged 2 or more cycles. Then your real average is used. |
| `setDailyPlan` | Daily plan |
| `setTrackingGoal` | Tracking goal |
| `setGoalRoutine` | Build a daily routine |
| `setTimeToMove` | Time to move |
| `setMinutes` | {minutes} min |
| `setFoodPreference` | Food preference |
| `setFoodEverything` | Everything |
| `setFoodVegetarian` | Vegetarian |
| `setFoodVegan` | Vegan |
| `setEnergyMode` | Energy mode |
| `setEnergyModeHint` | Plan around your daily check-in and pause cycle estimates. |
| `setRemindersAllOff` | All off |
| `setRemindersOn` | {count} on |
| `setUnits` | Units |
| `setUnitsImperial` | lb and °F |
| `setUnitsMetric` | kg and °C |
| `setDataLocal` | Your data stays on this phone |
| `setDataLocalHint` | Nothing is uploaded or shared. |
| `setExport` | Export my data |
| `setExportHint` | A spreadsheet (CSV) and a full copy (JSON). |
| `setExportEmpty` | Nothing to export yet. Log a day first. |
| `setExportSubject` | My Petaly data |
| `setExportFailed` | Couldn't open sharing. Try again. |
| `setDeleteAll` | Delete all my data |
| `setDeleteTitle` | Delete everything? |
| `setDeleteBody` | This removes all periods, logs and settings from this phone. It can't be undone. |
| `setDeleteConfirm` | Delete everything |
| `setFooter` | Petaly {version} · Your entries are stored on this device. |
| `remTitle` | Reminders |
| `remIntro` | Only the ones you turn on. No ads, no marketing, ever. |
| `remBlocked` | Notifications are off for Petaly. Turn them on in your phone’s Settings → Petaly → Notifications, then try again. |
| `remSectionCycle` | Your cycle |
| `remPregnancyPaused` | Cycle reminders are paused while you follow your pregnancy. |
| `remPeriodSoon` | Period coming soon |
| `remPeriodSoonHint` | {days, plural, =1{1 day before it may start} other{{days} days before it may start}} |
| `remPeriodStart` | Did your period start? |
| `remPeriodStartHint` | On the most likely day |
| `remFertile` | Fertile window |
| `remFertileOff` | Needs estimates (energy mode is on) |
| `remFertileHint` | When it may start (estimate) |
| `remCycleAt` | Cycle reminders at |
| `remSectionDaily` | Every day |
| `remDaily` | Daily check-in |
| `remAt` | At {time} |
| `remTime` | Time |
| `remPill` | Pill reminder |
| `remSectionPrivacy` | Privacy |
| `remDiscreet` | Discreet text |
| `remDiscreetHint` | The lock screen never says “period”. |
| `remFooter` | Reminders are scheduled on this phone. Nothing is sent to a server. |
| `remPickTitle` | Remind me at |
| `remChangeTime` | {label} {time}. Change |
| `remDaysBefore` | Days before |
| `remOneLess` | One day less |
| `remOneMore` | One day more |
| `remPreviewLabel` | Lock screen preview: {title}. {body} |
| `remNow` | now |
| `notifDailyTitle` | How do you feel today? |
| `notifDailyBody` | A 10-second check-in helps Petaly learn your patterns. |
| `notifDailyQuiet` | Time for your check-in. |
| `notifPillTitle` | Pill reminder |
| `notifPillBody` | Time to take your pill. |
| `notifPillQuiet` | Your daily reminder. |
| `notifPeriodSoonTitle` | Your period may start soon |
| `notifPeriodSoonBody` | {days, plural, =1{It may start in about 1 day. An estimate based on your cycles.} other{It may start in about {days} days. An estimate based on your cycles.}} |
| `notifGentle` | A gentle reminder from Petaly. |
| `notifPeriodStartTitle` | Has your period started? |
| `notifPeriodStartBody` | Log it in Petaly and your estimates update right away. |
| `notifQuickCheckIn` | Time for a quick check-in. |
| `notifFertileTitle` | Your fertile window may start today |
| `notifFertileBody` | An estimate, not a method of contraception. |
| `notifTrialTitle` | Your free trial ends in 2 days |
| `notifTrialBody` | Your free trial ends in 2 days. You won't be charged if you cancel before. |
| `notifTrialQuiet` | A reminder about your account. Open Petaly for details. |
| `premTitle` | Petaly Premium |
| `premClose` | Close Premium |
| `premHeadlineActive` | Your space for more insight |
| `premHeadline` | A little more insight,<br>with Petaly Premium |
| `premFree` | Your cycle tracking stays free. Always. |
| `premBenefitAi` | More room for your questions |
| `premBenefitAiDetail` | Expanded AI conversations · Coming soon |
| `premBenefitInsights` | A closer look at your patterns |
| `premBenefitInsightsDetail` | Advanced insights · Coming soon |
| `premBenefitReport` | Time to reflect on your week |
| `premBenefitReportDetail` | Weekly AI reports · Coming soon |
| `premPlannedUsd` | Planned plans · USD |
| `premPlannedTag` | Planned · USD |
| `premYearly` | Yearly |
| `premMonthly` | Monthly |
| `premPerYear` | {price}/year |
| `premPerMonth` | {price}/month |
| `premAboutMonthly` | about {price}/month |
| `premTrialYear` | {days}-day free trial, then {price}/year. Cancel anytime in Settings. |
| `premRenewYear` | {price}/year. Renews automatically. Cancel anytime in Settings. |
| `premTrialMonth` | {days}-day free trial, then {price}/month. Cancel anytime in Settings. |
| `premRenewMonth` | {price}/month. Renews automatically. Cancel anytime in Settings. |
| `premPlannedOffer` | Planned annual offer: 7-day free trial, then {price}/year. Cancel anytime in Settings. Eligibility is confirmed by the store. |
| `premSoon` | Premium is coming soon. Purchases are not available yet. |
| `premActiveNote` | Premium is active on your account. |
| `premActiveButton` | Premium active |
| `premStartTrial` | Start free trial |
| `premContinue` | Continue with Premium |
| `premRestore` | Restore purchases |
| `premRestored` | Purchases restored. |
| `premNoSubscription` | No active subscription found. |
| `premTerms` | Terms |
| `premPrivacy` | Privacy |
| `premLinkUnavailable` | This page is not available yet. Please try again later. |
| `premErrProcessing` | Your purchase is still processing. Try restoring purchases shortly. |
| `premErrNotFound` | No active Premium subscription was found for this store account. |
| `premErrUnreachable` | Couldn't reach the store. Check your connection and try again. |
| `premErrPurchaseFailed` | Couldn't complete the purchase. Try again. |
| `premErrRestoreFailed` | Couldn't restore purchases. Check your connection and try again. |
| `premErrUnavailable` | Purchases are not available on this device yet. Try again later. |
| `coreEstimate` | Estimate |
| `corePhasePeriod` | Period |
| `corePhaseFollicular` | Follicular phase |
| `corePhaseFertile` | Fertile window (estimate) |
| `corePhaseOvulation` | Ovulation (estimate) |
| `corePhaseLuteal` | Luteal phase |
| `corePeriodStartQuestion` | When did your period start? |
| `coreSavedToday` | Period start saved for today. |
| `coreSavedOn` | Period start saved for {date}. |
| `coreSavedOnTime` | Saved. Right on the estimated day. Predictions updated. |
| `coreSavedEarlier` | {days, plural, =1{Saved. It came 1 day earlier than estimated. Predictions updated.} other{Saved. It came {days} days earlier than estimated. Predictions updated.}} |
| `coreSavedLater` | {days, plural, =1{Saved. It came 1 day later than estimated. Predictions updated.} other{Saved. It came {days} days later than estimated. Predictions updated.}} |
| `coreSaveFailed` | Couldn't save. Try again. |
| `coreChooseDate` | Choose a date |
| `coreDateChange` | Date, {date}. Change |
| `corePrevMonth` | Previous month |
| `coreNextMonth` | Next month |
| `coreProgress` | Progress |
| `coreStep` | Step {current} of {total} |
| `corePart` | Part {current} of {total} |
| `coreDaysUnit` | {count, plural, =1{day} other{days}} |
| `coreDaysCount` | {count, plural, =1{1 day} other{{count} days}} |

## 3.21 Settings v2 and profile (`settings_v2.json`, 38 texts)

| Key | English |
|---|---|
| `svViewProfile` | View profile |
| `svAddName` | Add your name |
| `svExperienceTitle` | Your Petaly experience |
| `svModeChanged` | Now: {mode} |
| `svPremiumBody` | Deeper insights and more answers. Tracking stays free. |
| `svPremiumCta` | See Premium |
| `svSecCycle` | Your cycle |
| `svSecApp` | App |
| `svSecPrivacy` | Privacy & data |
| `svSecSubscription` | Subscription |
| `svSecAbout` | Help & about |
| `svCycleOvulation` | Cycle and ovulation |
| `svCycleSummary` | Cycle {cycle} days · period {period} days |
| `svPrivacyHint` | Saved on this phone · export · delete |
| `svAbout` | About Petaly |
| `svAboutHint` | Version {version} |
| `svProtectedTitle` | Your data is protected |
| `svProtectedBody` | Your entries stay on this phone. No ads, no data selling, and you can delete everything anytime. |
| `svLearnMore` | Learn more |
| `svProfileTitle` | Profile |
| `svChooseAvatar` | Choose a picture |
| `svAvatarInitial` | Initial |
| `svNameLabel` | Your name |
| `svNameHint` | First name or nickname |
| `svNameSaved` | Name saved. |
| `svLifestyle` | Lifestyle |
| `svLifestyleHint` | Used for the ideas in your daily plan. |
| `svPrivacyTitle` | Privacy & data |
| `svFactPhone` | Your entries are saved on this phone. |
| `svFactNoAds` | No ads and no tracking for advertising. |
| `svFactConsent` | Nothing leaves your phone without asking you first. |
| `svFactDelete` | You can delete everything anytime. |
| `svLegal` | Legal |
| `svAboutBody` | Petaly helps you understand your cycle. It gives estimates and education, not medical advice or a diagnosis, and it is not a method of contraception. If something worries you, talk to a doctor or nurse. |
| `svLicenses` | Open-source licenses |
| `svCredits` | Illustrations: Microsoft Fluent Emoji (MIT). Icons: Phosphor (MIT). |
| `svPregnancyDueTitle` | When is your due date? |
| `svAvatarPortrait` | Portrait {n} |

## 3.22 Account and backup (`account.json`, 46 texts)

| Key | English |
|---|---|
| `accTitle` | Account & backup |
| `accRowSignedOut` | Back up your data |
| `accHeroTitle` | Keep your data safe |
| `accHeroBody` | Petaly works without an account, and your data stays on this phone. Sign in to keep a private backup and get everything back on a new phone. |
| `accPrivacy` | Only your account can read your backup, and you can delete it anytime. |
| `accApple` | Continue with Apple |
| `accGoogle` | Continue with Google |
| `accOr` | or |
| `accEmailHint` | Your email |
| `accSendLink` | Email me a sign-in link |
| `accEmailInvalid` | Enter a valid email address. |
| `accSentTitle` | Check your email |
| `accResend` | Send again |
| `accUseOther` | Use another email |
| `accBackupTitle` | Backup |
| `accNever` | Not backed up yet |
| `accSaving` | Backing up… |
| `accFailed` | Backup failed. Check your connection and try again. |
| `accAuto` | Automatic backup |
| `accAutoHint` | A few seconds after each change. |
| `accBackUpNow` | Back up now |
| `accRestore` | Restore from backup |
| `accRestoreTitle` | Restore your backup? |
| `accRestoreBody` | The data on this phone will be replaced by your account’s backup. |
| `accRestoreConfirm` | Restore |
| `accSignOut` | Sign out |
| `accSignOutHint` | Your data stays on this phone. |
| `accDelete` | Delete account |
| `accDeleteTitle` | Delete your account? |
| `accDeleteBody` | This deletes your account and its backup for good. The data on this phone stays. |
| `accDeleted` | Your account was deleted. |
| `accSignedOutToast` | Signed out. Your data is still on this phone. |
| `accRestored` | Your backup is restored. |
| `accBackedUp` | Backed up. |
| `accChoiceTitle` | A backup was found |
| `accUseBackup` | Use the backup |
| `accKeepPhone` | Keep this phone’s data |
| `accKeepPhoneHint` | The backup will be replaced by this phone’s data. |
| `accErrUnavailable` | Accounts aren’t available in this version. |
| `accErrOffline` | Can’t connect. Check your internet and try again. |
| `accErrFailed` | Something went wrong. Please try again. |
| `accCancel` | Cancel |
| `accSentBody` | We sent a sign-in link to {email}. Open it on this phone to sign in. It may take a minute. |
| `accSignedInAs` | Signed in as {name} |
| `accLast` | Last backup: {time} |
| `accChoiceBody` | Your account has a backup from {date}, and this phone has data too. Which one do you want to keep? |

## 3.23 Apple Health / Health Connect (`health.json`, 13 texts)

| Key | English |
|---|---|
| `hlRowHint` | Sleep, steps and weight |
| `hlIntro` | Connect to see your sleep and steps next to your cycle, and to add your weight to your log automatically. Petaly only reads this data, and it stays on your phone. |
| `hlConnect` | Connect |
| `hlConnected` | Connected |
| `hlDisconnect` | Disconnect |
| `hlRevokeNote` | To remove access completely, open your phone’s Health settings. |
| `hlDenied` | Access was not given. You can allow it in your phone’s Health settings. |
| `hlUnavailable` | Health data isn’t available on this phone. On Android, install Health Connect. |
| `hlCardTitle` | From your health data |
| `hlNoData` | No sleep or steps recorded yet today. |
| `hlSleep` | {hours} h {minutes} min sleep |
| `hlSteps` | {count, plural, =1{1 step} other{{count} steps}} |
| `hlWeightsAdded` | {count, plural, =1{1 weight added to your log} other{{count} weights added to your log}} |

## 3.24 Home-screen widget (`widget.json`, 12 texts)

| Key | English |
|---|---|
| `wgEmpty` | Open Petaly to log your period |
| `wgUpdate` | Open Petaly to update |
| `wgPeriodToday` | Period may start today |
| `wgDiscreetToday` | Next: today |
| `wgEnergy` | Plan your day with your energy |
| `wgName` | Your cycle today |
| `wgDescription` | Cycle day, phase and next period at a glance. |
| `wgDay` | Day {day} |
| `wgPeriodIn` | {days, plural, =1{Period in 1 day} other{Period in {days} days}} |
| `wgDiscreetIn` | {days, plural, =1{Next in 1 day} other{Next in {days} days}} |
| `wgPeriodDay` | Period · day {day} |
| `wgLate` | {days, plural, =1{Period 1 day late} other{Period {days} days late}} |
