# LUMA: design references (Mobbin, iOS)

All references are iOS screens from Mobbin, gathered 2026-11-28. Use them for structure and interaction only. Per BRIEF.md, never copy any app's name, logo, illustrations, copy or exact layout. Many references are dark or cool-toned; translate the pattern into LUMA's warm cream / coral / lavender palette.

---

## 1. Home dashboard (cycle day, phase, next-period estimate)

- **Clue**: https://mobbin.com/screens/eed61cd1-4cf5-4c86-a3fa-73ba30f18a61?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  A full-cycle ring with phase arcs and a "Day 21" marker, the countdown sentence in the center, and a "How do you feel today?" log card right under it.
- **Flo**: https://mobbin.com/screens/a66f535c-0d6e-472f-90a2-daf56e71fd17?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Week strip at the top, one huge "Period in 14 days" headline with a single "Log period" button, then a horizontal row of daily insight cards.
- **Bevel**: https://mobbin.com/screens/837cf9c8-00d6-422c-9394-a191efb41c36?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Pill-shaped day strip labelled "Day 2 of period", stacked soft cards (today's log, a short personalized note, "Around Oct 2" prediction) and a persistent "Ask ... anything" bar above the nav.
- **Ultrahuman**: https://mobbin.com/screens/193b6e03-7e8d-45f5-b009-b29f826c3ec4?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Phase name as the hero ("Follicular phase") with one plain-language line about what it means, plus a predictions card that says "How is this calculated?".
- **Withings Health Mate**: https://mobbin.com/screens/c8dc50b6-d055-436e-81c0-92bc557e008d?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  "Phase / Cycle day" label pair above a row of day bubbles that grow toward today, and a predictions card with outline rings for the period and the days around ovulation.

**Patterns to use**
- One hero number or sentence per screen (cycle day or "Period in X days"), with the phase name as a secondary label. Don't make two numbers compete.
- A ring or arc that shows the whole cycle with a "you are here" marker works as the visual; a horizontal week strip is the lighter alternative for the top of the screen.
- Put the quick log ("How do you feel today?") and the AI entry point within the first scroll, under the hero, as soft full-width cards.
- Show predictions as dated ranges ("Around Oct 2", "1-7 Mar") with an info link explaining how they are estimated.
- Short, phase-aware insight text in its own card, written in a warm second-person voice.

---

## 2. Monthly calendar (period, predicted, fertile, legend)

- **Fitbit**: https://mobbin.com/screens/d4ad087c-ce97-43c1-aab1-54ec720b50be?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Continuous scrolling months with days joined into rounded pill bands (solid for logged period, faded for predicted, different color for fertile), and a "Today / Cycle day 3 of 28" panel below.
- **Fitbit (calendar key)**: https://mobbin.com/screens/f2493a6a-9407-440b-a86a-9f683e5e0945?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  A dedicated legend page that names every state, including combined states (period + fertile) and the "logged symptom dot".
- **WHOOP**: https://mobbin.com/screens/1e522192-907c-4b5c-986a-e82cd6ecc564?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Phase-colored bands per week, dashed circles for "possible period start", small dots for predicted symptoms, and an inline legend row directly under the grid.
- **Ultrahuman**: https://mobbin.com/screens/1591dea0-2433-4bfe-8674-af6ed8c30d52?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Hatched (striped) fill for predicted days versus solid fill for logged ones, with a three-item legend pinned above the action bar; tap or drag to select dates.
- **Flo**: https://mobbin.com/screens/bb8fe7ef-35a5-4235-8313-f266beea2659?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Month view with an "Edit period dates" pill floating over the grid and a bottom sheet for the selected day (symptoms row + small insight cards).

**Patterns to use**
- Encode certainty, not just category: solid fill = logged, lighter tint or hatched/dashed outline = estimate. This keeps "predictions are estimates" visible on every day cell.
- Join consecutive days into rounded bands rather than separate circles; it reads as a span at a glance.
- Keep a compact inline legend directly under the grid, with a link to a full key that also covers combined states.
- Tapping a day opens a bottom sheet with that day's logs and an edit action instead of navigating away.
- Mark logged symptoms with a small dot under the date, and ring the selected or current day.

---

## 3. Daily symptom / mood logging

- **Flo**: https://mobbin.com/screens/77dd11a7-932c-4589-a0f2-8cc4ccd6999f?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Bottom sheet with date + cycle day header, search, and category cards (Flow, Mood) holding wrap-around icon chips with a check badge when selected.
- **Clue**: https://mobbin.com/screens/1804377c-5636-4b61-b21d-0921f8e60260?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Selecting a symptom (Cramps) reveals an intensity row (Mild / Moderate / Severe) right below it; a "Learn more" link sits next to each section title.
- **Bevel**: https://mobbin.com/screens/15d364ca-1af8-4ba0-99dc-e0020f442afa?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Search plus horizontal category filter chips, grouped round icon tiles, and a sticky footer with the log time and a "Log" button.
- **Fitbit**: https://mobbin.com/screens/09a3b6c0-ee26-4491-8f92-f3a8fcbba0fa?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Day strip at the top to switch dates, then horizontally scrolling rows per category (flow, symptoms, mood), Cancel / Save in the header.
- **Stardust** (from its onboarding flow): https://mobbin.com/flows/041a825e-dcd4-49a9-a895-e60be4f9fdc3?tab=screens&utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  After tapping a mood, a sheet asks for intensity with a single slider ("Strong") and a Save button: the chip + slider combination.

**Patterns to use**
- Present logging as a bottom sheet with the date and cycle day in the header, so it can be opened from Home, Calendar or the Log tab.
- Group options into labelled category cards (Flow, Mood, Energy, Pain, Sleep...) with wrap-around chips that pair an icon and a word; selected state = filled tint plus a check badge.
- Reveal intensity (segmented chips or a slider) only after a symptom is selected, keeping the first view light.
- Add search and a horizontal category filter once the list grows; keep a sticky Save button visible at all times.
- A day strip at the top lets users fix yesterday's log without leaving the sheet.

---

## 4. AI health assistant chat (prompts, disclaimers, consent)

- **Lovi**: https://mobbin.com/screens/0b005810-b6a0-43e9-91db-7bf275f2b9d6?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Soft lavender sheet with a friendly assistant answer and three tappable follow-up question chips above the input; tone matches LUMA's warm style.
- **Oura**: https://mobbin.com/screens/65bcdd03-2d10-4b33-9482-f0fc04263e27?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  The first message explains what the assistant can do and lists example questions; a one-line disclaimer with emergency guidance sits permanently under the input.
- **Flo**: https://mobbin.com/screens/b5c73333-d632-4436-8051-4cf130fe6651?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  An in-chat info card with a warning-icon disclaimer and "About this chat", then an "I understand and accept" reply before the conversation starts.
- **Perplexity**: https://mobbin.com/screens/4597c7ea-99cf-40b1-81fa-9b0546b885db?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Consent sheet with a calm shield icon, a short headline, three icon + one-line privacy promises, a privacy policy link and a single "I consent" button.
- **Liven**: https://mobbin.com/screens/af87d331-1fcd-438b-8573-07bc0dda2d7a?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Opt-in screen that says plainly you can continue without it, with equal-weight "No, continue without" and "Yes, I consent" buttons.

Also useful: Google Health (Fitbit) consent "Things to know" list with No thanks / Agree (https://mobbin.com/screens/5e49ffdc-a359-4a3d-8306-c3267466c0c7?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp), and its chat footer "Coach is AI and can make mistakes. Not for medical advice." (https://mobbin.com/screens/04571b94-149a-480c-ba77-ee08a7d701a2?utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp).

**Patterns to use**
- Gate the first use behind a consent sheet: icon, one headline, 3 short bullet promises (what is sent, what isn't, how to turn it off), privacy link, and a clear decline option that still lets the user use the app.
- Keep a short, permanent disclaimer line under the input ("Education only, not medical advice. In an emergency call local services"), not only on first launch.
- Empty state = a greeting that says what the assistant can explain, plus 3-4 suggested prompt chips tied to today's phase and logs.
- After each answer, offer 2-3 follow-up chips so users rarely have to type.
- Use rounded bubbles in soft tints (assistant on cream/white, user on coral or lavender) and a visible "thinking" state.

---

## 5. Onboarding: last period date and cycle length

- **Apple Health**: https://mobbin.com/flows/fdbfddc7-5c9d-49c2-be04-52b6004b557e?tab=screens&utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  "When did your last period start?" with an inline month calendar, future days disabled, Next disabled until a date is chosen, and a Skip button.
- **Bevel**: https://mobbin.com/flows/ecf71111-1275-4f90-9e02-156a90d6ddb3?tab=screens&utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Big swipeable number bubbles for period length ("6 days") with a tick ruler, an "My periods are inconsistent" escape link, and an AI opt-in toggle step.
- **Oura**: https://mobbin.com/flows/ca6e2d47-2cf1-42e3-b6af-63fdb03634e1?tab=screens&utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  "On average, how long is your cycle?" with a one-line definition and a wheel picker defaulted to 28 days; a welcome step states predictions are not birth control.
- **Withings Health Mate**: https://mobbin.com/flows/9457f125-95a6-4698-9a87-af594e3fea4c?tab=screens&utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  "Are your cycles regular?" with Yes / No / I don't know and a definition; date chosen through a bottom-sheet picker; Next / Previous pair.
- **Stardust**: https://mobbin.com/flows/041a825e-dcd4-49a9-a895-e60be4f9fdc3?tab=screens&utm_source=claude-code&utm_medium=ai-assistant&utm_source_platform=mcp
  Goal picker as large tiles first, then a full-screen "When was your last period?" calendar where tapped days turn into drops, then an immediate "You're in [phase] today" payoff screen.

**Patterns to use**
- One question per screen: large heading, one-line plain definition under it, the input, and a bottom-anchored primary button that stays disabled until answered.
- Inline month calendar for the last period date (future days greyed out); a wheel or swipeable big-number picker with a sensible default (28 / 5) for lengths.
- Always give an honest way out: "I don't remember", "I don't know" or "My cycle is irregular", and a Skip where the data is optional.
- State early and plainly that predictions are estimates and not contraception.
- End with an instant payoff screen ("You're on day X, [phase]") built from the answers, before landing on Home.

---

## Most useful patterns overall

1. One hero metric on Home (cycle day / "Period in X days") with a cycle ring or week strip and the phase as a label.
2. Visual certainty code everywhere: solid = logged, tinted / hatched / dashed = estimate, with date ranges instead of exact days.
3. Calendar days merged into rounded bands, inline legend under the grid, tap a day to open a bottom sheet.
4. Logging as a bottom sheet of categorized icon chips; intensity appears only after a selection; sticky Save.
5. AI consent as a short sheet of 3 promises with an equal-weight decline, plus a permanent disclaimer line under the chat input.
6. Suggested prompt chips in the empty chat and as follow-ups after each answer.
7. Onboarding: one question per screen, smart defaults, "I don't know" escape, and a payoff screen showing today's phase.
