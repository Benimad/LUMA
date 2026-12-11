# App Store submission: Petaly 1.0

What to paste into App Store Connect. Every answer matches what the app does
today (checked in the code on 2026-12-09). Update this file when the app
changes.

## URLs

| Field | Value |
|---|---|
| Privacy Policy URL | https://petaly-site.vercel.app/privacy.html |
| Support URL | https://petaly-site.vercel.app/support.html |
| Marketing URL (optional) | https://petaly-site.vercel.app/ |
| Terms (EULA) | App Information › License Agreement: keep Apple's standard EULA. Our terms (https://petaly-site.vercel.app/terms.html) are linked in the app and in the description. |

Add this line at the end of the App Store description (Apple asks for it with subscriptions):

> Terms of use: https://petaly-site.vercel.app/terms.html · Privacy policy: https://petaly-site.vercel.app/privacy.html

## App Review Information › Notes

Paste as is:

```
Petaly is a cycle tracker. No account is needed: tap through the short onboarding and the app opens on Today.

How to test the main features:
1. Today shows the cycle day, phase and next-period estimate. Use "Log period start" to add a period.
2. Calendar: tap any past day to log flow, symptoms and moods.
3. AI assistant: tap "Ask Petaly" (bottom field on Today, or the Messages tab). Before the first question the app shows a consent screen that says exactly what is sent (the question and a summary of the user's logs, never the name, notes, sexual activity or weight) and that it goes to Google's Gemini API. Nothing is sent without that permission, and it can be withdrawn in Settings > Privacy & data > AI assistant. An answer can take 10 to 40 seconds.
4. The assistant gives general education only. It never diagnoses or prescribes, and it points to medical help for warning signs. Petaly is not a contraception method, and the app says so with its fertile window and ovulation estimates.
5. Optional account (Settings > Privacy & data > Account & backup): Sign in with Apple or Google, used only to back up the user's data. Account deletion is in the same screen and removes the account and backup from our server.
6. Premium (monthly or yearly, 7-day free trial) unlocks more AI questions, advanced insights and the weekly AI report. Restore purchases is in Settings.
7. Apple Health (optional): read-only sleep, steps and weight. Health data is never sent to the AI and never used for advertising.

Contact: adamlaalami72@gmail.com
```

Sign-in required: **No** (leave the demo account fields empty).

## App Privacy (the "nutrition label")

Tracking: **No**. Petaly does not track users across apps or websites, and has
no advertising or analytics SDK.

Declare these data types. For each one: Used for tracking = **No**.

| Data type | Collected because | Linked to the user? | Purposes |
|---|---|---|---|
| Health & Fitness › Health | The backup (optional account) stores the user's logs; the AI summary goes to our server and Google | Yes | App Functionality |
| Sensitive Info | The backup stores sexual activity and contraception logs | Yes | App Functionality |
| Contact Info › Name | The first name she gives in onboarding is in the backup; Google sign-in shares her name | Yes | App Functionality |
| Contact Info › Email Address | Sign in with Apple / Google | Yes | App Functionality |
| User Content › Other User Content | Questions to the AI assistant, and notes in the backup | Yes | App Functionality |
| Identifiers › User ID | Account id (Supabase) and the anonymous RevenueCat id | Yes | App Functionality |
| Purchases › Purchase History | RevenueCat checks the subscription | Yes | App Functionality |

Not collected: location, contacts, photos, browsing or search history,
diagnostics, financial info (Apple handles payment), device ID for tracking.

Why "collected" although data stays on the phone: Apple counts data as
collected when it leaves the device, which happens with the optional backup
and with AI questions.

## Before pressing "Submit for Review"

- [ ] A build from this Mac is in TestFlight and was tested on a real iPhone: Apple and Google sign-in, Delete account, the assistant, buying and restoring Premium (sandbox account).
- [ ] Both subscriptions are "Ready to Submit" (done 2026-12-10: en-US + fr-FR, paywall review screenshot, 7-day trial everywhere). Still to do: add them to this version (In-App Purchases and Subscriptions section) when the build is submitted.
- [ ] Screenshots: 6.9" iPhone (required). The app is iPhone-only (TARGETED_DEVICE_FAMILY = 1), so no iPad screenshots.
- [ ] Age rating questionnaire: Medical/Treatment Information = "Infrequent/Mild"; no other content. Apple's tiers are now 4+/9+/13+/16+/18+; our Terms say 16 or older, so answer so the result is 16+ (or 18+).
- [ ] Availability: decide the countries. While the free Gemini key is used, leave out the EU, the UK and Switzerland (see `luma-ai-provider` memory).
- [x] Google Auth Platform: app published (In production, 2026-12-10), External, scopes email + profile + openid only (non-sensitive, no verification needed).
- [x] Privacy manifest `ios/Runner/PrivacyInfo.xcprivacy` (matches the App Privacy table above). Update both together.
- [x] Sign in with Apple token revocation (5.1.1(v)): `supabase/functions/apple-revoke`, called by Delete account. Secrets set 2026-12-10 (key 9RKNFNDSP6, team 7P6TU85895); Apple accepts the client secret (a fake code returns invalid_grant). Still to try on a real iPhone: sign in with Apple, then Delete account.
- [ ] Gemini key: the consent text and policy (2026-12-10) only say "Gemini API terms", without paid or free. On the free tier Google may use requests to improve its products; a billing-enabled key removes that.
- [ ] Build the release from this Mac with the full env/dev.json (Codemagic only has the Supabase values: no RevenueCat key, no legal URLs, no Apple sign-in flag).
- [x] Audit 2026-12-10 fixes: paywall opens on every tap, no "coming soon"/guessed prices, trial says it renews, Health text mentions backup, Name declared, widget privacy manifest, iPhone-only, ITSAppUsesNonExemptEncryption=false, Google hidden on iPhone without Apple, AI wait hint, no Flo references.
