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
- [ ] Both subscriptions are "Ready to Submit", with their review screenshot, and are added to this version (In-App Purchases and Subscriptions section).
- [ ] Screenshots: 6.9" iPhone (required).
- [ ] Age rating questionnaire: Medical/Treatment Information = "Infrequent/Mild"; no other content. Expected result: 12+ or 17+ depending on the answers.
- [ ] Availability: decide the countries. While the free Gemini key is used, leave out the EU, the UK and Switzerland (see `luma-ai-provider` memory).
- [ ] Google Auth Platform: app published (not "Testing"), name Petaly.
