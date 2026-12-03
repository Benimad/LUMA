# RevenueCat setup (what the app expects)

The code is ready (`lib/data/billing/revenuecat_billing_service.dart`).
It only needs these names to match, in this order.

## What the app looks for
| Thing | Exact value |
|---|---|
| Entitlement id | `premium` (only this grants Premium) |
| Offering | the **Current** offering (set as current) |
| Packages | one **Monthly** (`$rc_monthly`) and one **Annual** (`$rc_annual`) |
| Prices (decided 2026-11-28) | $7.99 / month, $39.99 / year |
| Trial | 7 days free (introductory offer) |
| Keys in `env/dev.json` | `REVENUECAT_IOS_KEY`, `REVENUECAT_ANDROID_KEY` |
| Switch | `"PREMIUM_SALES_ENABLED": "true"` once everything below is done |

## Steps
1. **Bundle id** (decided 2026-12-03): `com.petaly.cycle.tracker`. Register
   the App ID first (Team ID 7P6TU85895), then create the app in App Store Connect.
2. **App Store Connect** → your app → Subscriptions → create a group
   `Petaly Premium`, then two auto-renewable subscriptions:
   - `petaly_premium_monthly`, 1 month, $7.99
   - `petaly_premium_annual`, 1 year, $39.99
   Add an **introductory offer: free, 7 days** (new subscribers), the
   display names and descriptions, and a review screenshot of the paywall.
3. **RevenueCat** (app.revenuecat.com) → New project "LUMA" → add the
   **App Store** app (bundle id) and upload the **In-App Purchase key**
   (App Store Connect → Users and Access → Integrations → In-App Purchase).
4. RevenueCat → Product catalog → **Products**: add the two product ids.
   **Entitlements**: create `premium` and attach both products.
   **Offerings**: create `default`, add a Monthly and an Annual **package**
   (attach the products), and make it **Current**.
5. RevenueCat → API keys → copy the **public SDK key** for iOS
   (starts with `appl_`) into `env/dev.json` as `REVENUECAT_IOS_KEY`
   (and into Codemagic's environment variables). Android later:
   same steps in Google Play Console, key `goog_…`.
6. Test with a **Sandbox** Apple account (Settings → Developer on the
   iPhone) on a TestFlight build, then set `PREMIUM_SALES_ENABLED` to `true`.
   Also needed first: real `PRIVACY_POLICY_URL` and `TERMS_URL` (https): the
   app refuses to sell without them.

## Never share
Only the **public SDK key** goes in the app. Never paste the secret API
key (`sk_…`), the In-App Purchase `.p8` file or any App Store Connect key
in chat or in git.

## Quick check once configured
Open the paywall: both plans show their real store price and "7-day free
trial" (shown only when the account is eligible); "Restore purchases",
Privacy and Terms are visible; after a sandbox purchase Settings shows
Premium and the Premium cards (weekly report, unlimited Ask LUMA) unlock.
