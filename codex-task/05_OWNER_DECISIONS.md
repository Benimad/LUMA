# Decisions only the owner can make

The agent must stop and ask before acting on any of these (see `CLAUDE.md`:
idea, name, prices, paid services, Apple submission, deleting files).
Write the answer under each question when it is decided.

| # | Question | Needed for | Answer |
|---|---|---|---|
| D1 | Which AI provider for the assistant (for example Claude by Anthropic or OpenAI)? It is a paid service with its own API key. | Task 7 | **NVIDIA free API (2026-12-02)** for development; pick a paid provider before launch (secrets only) |
| D2 | The final app name (LUMA is a working name; trademark and App Store name not checked) and the bundle ID (today `com.example.cycleApp`). | Task 11 | _open_ |
| D3 | RevenueCat account, App Store / Play product IDs for $7.99/month and $39.99/year with a 7-day trial (prices already decided on 2026-11-28). | Task 1 (real purchases) | Owner confirmed 2026-12-01: not available yet; continue implementation and tests without real purchases. |
| D4 | Apple "Sign in with Apple" and Google OAuth client IDs, entered in the Supabase dashboard (owner does this at the end). | Task 8 | Decided to do at the end |
| D5 | Where the privacy policy and terms are published (a public URL). No dead links are allowed in the app. | Tasks 1, 8, 11 | Owner deferred 2026-12-01; continue development, keep purchases disabled until real URLs are provided. |
| D6 | Who reviews the medical facts in the 20 articles before release. | Task 11 | _open_ |
| D7 | Delete the old branch `feature/v6-log-calendar-reminders` on GitHub? (merged into main) | Cleanup | _open_ |

Already decided (don't ask again):
- Stack: Flutter, Supabase, RevenueCat.
- Sign-in methods: Apple + Google + email. Data: phone first, optional backup.
- Prices: $7.99/month, $39.99/year, 7-day free trial; tracking free.
- Design: the owner's wine/blush mockup is the source of truth.

Security note: the Supabase **secret** key and the database password were
once pasted in a chat. They are not in the repo. Rotate them in the Supabase
dashboard (create a new secret key, delete the old one, reset the DB
password) if not done yet.
