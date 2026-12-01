# Flo video: observed user flow

Source: user-supplied screen recording, 4:43, iOS, Spanish interface. Timestamps are approximate. This is a description of the path shown, not a specification of every branch or of Flo's internal algorithms. The recording contains account and health information; this summary deliberately omits the person's identity and their specific answers.

## Onboarding: first launch and profile

- 00:00–00:09: Launch, branded splash and introductory greeting.
- 00:10–00:15: Privacy screen with separate checkboxes for health-data processing, privacy/terms, and app activity tracking; an accept-all option and next button. An iOS tracking prompt appears later at 00:43.
- 00:16–00:23: Optional display name, keyboard input and personalized greeting.
- 00:24–00:30: Ask whether the app is for the user or a partner-code holder, then select birth year with a wheel.
- 00:31–00:43: Ask whether a medical professional recommended the app, show a testimonial, ask how the user found it, then show the operating-system tracking permission.
- 00:44–00:49: Goal selection as an illustrated grid, including conception, pregnancy tracking, period tracking and other health interests. Multiple selection is offered; the recording follows the conception path.

## Onboarding: conception path

- 00:50–00:54: Illustrated benefit and social-proof screens.
- 00:55–00:59: Ask how the user feels about trying to conceive and when they would like to conceive. Selected answers expand into explanatory cards.
- 01:00–01:04: Ask how long they have been trying, followed by a benefits screen.
- 01:05–01:09: Ask about trying during fertile days and whether periods are regular.
- 01:10–01:15: Content warning and an optional question about previous pregnancy experiences; followed by an informational screen.
- 01:16–01:19: Introduce cycle and fertility setup; select the first day of the last period on a scrollable calendar, or choose not to remember.
- 01:20–01:27: A five-day period is initially suggested; individual dates can be adjusted and confirmed. A subsequent screen encourages logging more periods and opens the calendar again.
- 01:28–01:36: Questions about recent contraception and reproductive health conditions, with informational and calculation screens.
- 01:37–01:39: A predicted fertile-window message is followed by the iOS notification permission prompt.
- 01:40–01:46: Question and educational screens about bodily signs, pregnancy support, and the next health/lifestyle questions.
- 01:47–02:04: Wheel pickers for height and weight, then questions about prenatal supplements, a pre-pregnancy medical check and partner preparation.
- 02:05–02:09: Questions about diet, conception-related sexual health topics and sleep.
- 02:10–02:19: Apple Health introduction and system permissions with separate switches for health-data types.
- 02:20–02:39: A progress indicator creates a personalized program, followed by a summary, a long-press confirmation and a welcome screen. The video establishes the UI, not what computation actually happens.
- 02:40–02:53: Subscription plans, free-trial toggle, dismissible paywall, completion screen and an additional offer. Amounts shown in this recording are historical examples, not LUMA's pricing or current Flo pricing.
- 02:54–03:19: Sign-in choices for Apple, Google and email; the recording follows Google sign-in, then account setup.

## App after onboarding

- 03:20–03:30: Today opens with a symptom prompt. The home screen shows a week strip, current cycle information, an estimated fertility countdown, shortcuts for period, symptoms, sex and tests, plus horizontally scrolling daily insight cards.
- 03:31–03:46: Scroll through personalized education and cycle history. An educational item opens a Premium prompt; dismissing it leads to a content page and another subscription offer.
- 03:47–03:58: Advice tab: categories and horizontally scrolling collections of articles and videos.
- 03:59–04:06: Back on Today, the cycle history area explains that more logged periods are needed; another Premium offer appears.
- 04:07–04:14: Community/Secret Chats: search, category filters, feed posts, reactions and a new-post button.
- 04:15–04:17: Messages tab with a conversation entry.
- 04:18–04:23: Partner tab: information about sharing, FAQs and a partner-linking button. The linking process itself is not shown.
- 04:24–04:27: Another Premium offer, then return to Today.
- 04:28–04:35: Calendar overlay with month/year selector, marked days, edit-period action and selected-day panel with symptoms and insight cards.
- 04:36–04:43: Return home and open settings: profile, selected tracking goal, cycle and ovulation, app settings, privacy, reminders, help and policy links.

## Boundaries for implementation

- Only the conception onboarding path and the interactions visible in this recording have been observed; other goals and deeper screens require their own evidence.
- The visible claims, illustrations, testimonials, pricing and personalized data are Flo's; they are not verified claims or specifications for LUMA.
- The recording has an audio track; this review describes visual evidence only and does not transcribe the audio.
- Current LUMA onboarding already includes a privacy introduction, optional name, goal choice, conception duration, regularity, period date, cycle settings and pregnancy due date. It does not yet implement most of the shown questionnaire, account integration, community, partner sharing, Apple Health or subscription flow.

## Frame review, 2026-12-01: UX patterns worth adapting in LUMA

Source: 95 frames (one every 3s) taken from the same recording. These are interaction patterns only. LUMA keeps its own palette, type, words, mark and art. No personal data from the recording is kept here.

**Onboarding rhythm**
1. **A greeting before any question.** Two quiet text screens ("Hi" → "I'm …, a health tracker…") on plain white, then privacy. It feels like a person, not a form. LUMA version: "Hi" → "I'm LUMA. I help you understand your cycle."
2. **Echo the answer back.** After the name: a full screen "Nice to meet you, {name}" with the mark, which moves on by itself after about 1.5s.
3. **The answer explains itself.** When a single-choice answer is picked, its tile fills with the brand colour and **grows to show 2–3 lines of advice** about that answer, before "Next". This is the strongest pattern in the video: every answer gets something useful back. LUMA version: berry-soft fill and a short educational line, never medical advice.
4. **Info pages between questions.** About every 3–4 questions there is an illustration page with one benefit line and a "Next" pill ("You will get…", "Calculating your fertile window…" with a stat). LUMA: use real, sourced facts or skip the stat; never unsourced numbers like "89% of people…".
5. **A content warning before sensitive questions** ("The next question mentions pregnancy loss… you can answer or skip"). LUMA should do this before any loss or medical-history question.
6. **The last-period calendar runs on to an adjustment.** Tap the start day, and the next screen says "We started with a 5-day period. Adjust it." with the 5 days pre-ticked. Then "Log more periods for better estimates" on the same calendar. Days are circles under the numbers, today is labelled, and predicted days are dashed.
7. **Big wheels for numbers** (year, height, weight), with the value in a grey pill above them.
8. **A progress ring "Creating your personal plan… 26% → 97%"**, then a summary with 3 ticked benefits.
9. **Commitment moment.** "I, {name}, will use … to …" with a large round button that you **press and hold** (a ring fills and the label changes to "Keep holding"), then a full-screen brand-colour "Welcome" screen.
10. Then the paywall, an offer, and sign-in (Apple, Google, email).

**Home ("Today") structure**
- Header: avatar on the left, the date in the middle, a calendar icon on the right.
- A week strip with today circled; period days are filled, predicted days are dashed.
- A large phase-tinted gradient wash behind the hero.
- **Hero:** a small line above ("Best time to get pregnant is in" / "Period in"), a huge number ("6 days"), and a small line below ("Period: day 3 ⓘ").
- **4 round quick actions** with labels: Edit period (filled brand colour), Symptoms (+), Sex, Test.
- **A first-visit popover** over the actions: "Hi! Noticed any symptom today?", with a horizontal row of round symptom icons and "Apply". It is a quick first log without leaving Home.
- While predictions update, the hero becomes a soft circle reading "Updating predictions…", then a check.
- "My daily insights · today": a horizontal row of tall rounded cards (fertility gauge, pregnancy chance, cycle day, next period).
- Below: topic shortcuts, articles "for your current cycle", and an empty state "No data to compare yet", with ticked rules ("Log at least 2 periods…") and a button "Log past cycles".
- 5 tabs. Premium prompts appear in the middle of content.

**Calendar** is a full-screen sheet with a Month/Year segmented control and a floating "Edit period dates" pill. Under it is a day panel: "Nov 28 · Cycle day 3", "Symptoms and activities" with a round "+" button, and insight cards.

**Settings**: a profile card, a goal grid ("Your experience": track cycle / get pregnant / pregnancy / perimenopause), a list (Cycle & ovulation, App settings, Privacy, Reminders, Help), a "Your data is protected" card, and links to Privacy, Terms and Accessibility.

**Not to copy** (store risk, trust, or not ours):
- the 77% "forever" countdown offer
- unsourced "#1 / millions" claims
- the doctor testimonial page
- "How did you find us"
- the ad-tracking consent
- the community and partner tabs
