# Accounts: what is live and what you still need to switch on

## Live now (nothing to do)
- **Email sign-in link**: Settings → Privacy & data → Account & backup →
  type your email → open the link **on the same phone** → signed in.
  (Free Supabase plan: the default "magic link" email, in English.)
- **Backup**: automatic, a few seconds after each change; "Back up now",
  "Restore", "Sign out", "Delete account" (required by Apple).
- Database: table `backups` (RLS, own row only) + `delete_my_account()`.

## Sign in with Apple (needed before the App Store if Google is offered)
1. Apple Developer → Identifiers → your App ID (final bundle id, not
   `com.example.cycleApp`) → enable **Sign in with Apple**.
2. Xcode → Runner → Signing & Capabilities → **+ Sign in with Apple**.
3. Supabase → Authentication → Providers → **Apple** → enable, Client IDs:
   your bundle id.
4. Add `"APPLE_SIGN_IN": "true"` to `env/dev.json` (and Codemagic).

## Google
1. Google Cloud → APIs & Services → Credentials: create an **iOS** OAuth
   client (bundle id), an **Android** one (package + SHA-1) and a **Web** one.
2. Supabase → Authentication → Providers → **Google** → enable, Client IDs:
   the Web id (and the iOS id), plus the Web secret.
3. `ios/Runner/Info.plist`: add the iOS client's *reversed* client id as a
   URL scheme (`com.googleusercontent.apps.XXXX`).
4. `env/dev.json`: `"GOOGLE_IOS_CLIENT_ID"` and `"GOOGLE_WEB_CLIENT_ID"`.

## Nicer email (optional)
A custom email with a code, in the user's language, needs custom SMTP
(e.g. Resend or Brevo, free tiers exist) → then email templates can be
edited. This is a paid/third-party service decision: ask before adding.

## Home-screen widget (iOS) — before TestFlight
The widget is an app extension (`LumaWidget`, bundle id
`<app bundle id>.LumaWidget`) that reads the app's data through an
**App Group**. In Apple Developer:
1. Identifiers → **App Groups** → create `group.<app bundle id>`
   (today the code uses `group.com.example.cycleApp`: change it in
   `lib/application/widget_sync.dart`, `ios/LumaWidget/LumaWidget.swift`
   and both `.entitlements` files when the bundle id changes).
2. Enable App Groups on **both** App IDs (app + widget) and tick the group.
3. Codemagic: signing must include profiles for **both** bundle ids.
