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
