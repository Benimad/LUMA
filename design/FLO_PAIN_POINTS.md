# What Flo users complain about, and LUMA's answer

Research of 2026-12-01 (Trustpilot, App Store reviews, FTC, press). Sources at the end.
Use this list when deciding features: LUMA should win on each of these.

| # | Pain point (Flo) | LUMA answer | Status |
|---|---|---|---|
| 1 | Paywall over nearly every useful feature; repeated upgrade prompts, even after cancelling | Tracking, predictions, the daily log, export and basic insights stay free forever. The paywall is shown at most once per session and never blocks logging. | Rule (apply when building the paywall) |
| 2 | Charged after cancelling in the trial; cancel is hard to find; web subscription keeps billing | Only App Store / Play billing (RevenueCat), "Manage subscription" in Settings, a reminder 2 days before the trial ends, plain-words trial terms on the paywall. | To build with RevenueCat |
| 3 | Privacy: FTC 2021 settlement for sharing health data with analytics companies | Local-first, no ad or analytics SDKs, explicit consent in onboarding, optional backup only after sign-in, RLS on every table. | Done (consent, local-first, RLS) |
| 4 | Export of your own data goes through support chat | Settings → Export my data: CSV + full JSON through the share sheet, in one tap, free. | Done |
| 5 | Lost years of logs on a new phone | Optional account backup (Supabase) + the JSON export. | Schema done; sign-in and sync at the end |
| 6 | Wrong forecasts for irregular cycles (PCOS, perimenopause) | Regularity question in onboarding; irregular → no single date until enough data; show predictions as a range with how sure we are; "my period came early/late" adjusts. | Done: window + confidence on Today, headline adapts, "predictions updated" message |
| 7 | Too many notifications and emails | Only the reminders the user turns on, one switch per type, quiet hours, no marketing push or email. | Done: Settings → Reminders, all off by default, discreet text with preview |
| 8 | Logging takes too long / too many categories | Daily log with search, hide and reorder categories, Today shortcuts. | Done |
| 9 | Units fixed per region | kg/lb and °C/°F switch, remembered. | Done |

## Sources
- Trustpilot, flo.health reviews: https://www.trustpilot.com/review/flo.health?page=7 , https://uk.trustpilot.com/review/flo.health?page=6
- App Store listing and reviews: https://apps.apple.com/app/1038369065
- Editorial summary of reviews (secondary): https://unstar.app/blog/is-flo-legit-safe-period-tracker-app-reviews-2026
- FTC press release (2021): https://www.ftc.gov/news-events/news/press-releases/2021/01/developer-popular-womens-fertility-tracking-app-settles-ftc-allegations-it-misled-consumers-about
- TechCrunch: https://techcrunch.com/2021/01/13/flo-gets-ftc-slap-for-sharing-user-data-when-it-promised-privacy/
- Flo data and privacy page: https://flo.health/your-data-and-privacy
