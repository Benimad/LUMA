# Petaly App Store screenshots: iPhone mockups with hooks

> 2026-12-10. Give the prompt below to Codex as one task.
> Current version (to beat): `design/app_store/screenshots/en/framed/` made by `design/app_store/compose.py`.

```
Make the App Store screenshots for Petaly (Flutter cycle tracker, repo root = this folder) look like a top
health app's store page: a precise iPhone mockup and a strong hook on every image, in English and French.

READ FIRST
- design/app_store/compose.py (current composer, keep its colours and fonts as the starting point)
- design/app_store/screenshots/en/raw/*.png (7 real simulator captures, 1320x2868)
- lib/main_screenshots.dart (screenshot build: fake data + Premium on; SHOT_LOCALE picks the language)
- design/DESIGN.md (palette, fonts). Fonts are in assets/fonts/.

1. FRENCH CAPTURES
Run lib/main_screenshots.dart on the iPhone 17 Pro simulator with --dart-define=SHOT_LOCALE=fr
(and --dart-define-from-file=env/dev.json so the AI answer is real) and capture the same 7 screens,
same framing as the English ones, to design/app_store/screenshots/fr/raw/ with the SAME file names:
01_today 02_ai_answer 03_calendar 04_insights 05_feelings 06_day_log 07_advice (.png, 1320x2868).
The AI answer on 02 must be complete, in French, and end inside the screen.
Status bar must read 9:41, full battery, full signal (xcrun simctl status_bar ... override).

2. IPHONE MOCKUP (rewrite compose.py)
- Draw an accurate iPhone 17 Pro-style device in code (Pillow): titanium-coloured outer band
  (#2A2A2E with a 2 px lighter edge highlight #6B6B70), black bezel, screen corner radius matching
  the real device ratio, Dynamic Island at the real size/position, side buttons (action, volume x2,
  power) as thin rounded bars. Do NOT use Apple's marketing images or any downloaded frame.
- Hide the Dynamic Island already baked into some captures (the island you draw sits exactly on it).
- Soft realistic shadow under the phone. Screen pixels stay sharp (no resize blur: LANCZOS once).
- Output 1320x2868 PNG, sRGB, no alpha (App Store rejects alpha).

3. LAYOUT AND HOOKS (Flo-level polish, but 100% original: never copy Flo's or any app's words,
   layouts, colours or assets)
- Headline at the top: big, 2 lines max, wine #5A1F3D, NewsreaderDisplay-Medium, ~120 px.
  One key word may sit on a soft rose highlight pill (#F5AFC5 at 60%) behind the text.
- Sub-line under it: PlusJakartaSans-SemiBold ~50 px, #8A4A68.
- Variety so the set doesn't look repetitive:
  * 01: phone centred, slightly larger, plus one floating card cut from the capture (the
    "Period may start in 17 days" block) enlarged 1.25x with a white card + shadow, overlapping the
    phone edge.
  * 02: phone tilted 0 deg, the user's question bubble cut from the capture and floated above the
    phone, enlarged 1.3x.
  * 03-07: phone centred; on 04 and 05 one floating zoomed card (cycle trends chart / feelings
    by phase).
  * Background: the current blush gradient, plus 2-3 large soft petal shapes in #F8E3EA / #F5AFC5
    at low opacity (petals, not blobs). Keep the same background family on all 7 so they read as
    one set when side by side.
- Safe margins: no text closer than 80 px to the edges. Text must be readable at the search-result
  size (about 300 px wide): test by downscaling and looking at it.

HOOKS (use exactly these; they are checked: no medical claims, no "#1", no competitor names)
EN
01 Know what your body is doing today | Cycle day, phase and next period at a glance
02 "Why do I feel like this?" | Ask Petaly. Answers from your own logs
03 Plan around your next period | Period and fertile days, estimated for you
04 Your cycle, finally making sense | Patterns from your own logs
05 Your moods have a rhythm | See which phase brings which feeling
06 Log your day in seconds | Flow, moods, symptoms and more
07 Feel better in every phase | Short reads and 7-day programs
FR
01 Comprends ton corps aujourd'hui | Jour du cycle, phase et prochaines règles d'un coup d'œil
02 « Pourquoi je me sens comme ça ? » | Demande à Petaly. Réponses tirées de tes notes
03 Anticipe tes prochaines règles | Règles et jours fertiles estimés pour toi
04 Ton cycle, enfin clair | Les tendances de tes propres notes
05 Tes humeurs ont un rythme | Vois quelle phase amène quelle émotion
06 Note ta journée en quelques secondes | Flux, humeurs, symptômes et plus
07 Sens-toi mieux à chaque phase | Lectures courtes et programmes de 7 jours
Key word on the highlight pill: EN today / why / next period / making sense / rhythm / seconds / every phase;
FR aujourd'hui / Pourquoi / prochaines règles / clair / rythme / secondes / chaque phase.
If a French line doesn't fit in 2 lines at ~120 px, drop to ~104 px for that image only; never cut words.

4. OUTPUT
- python3 design/app_store/compose.py en   -> design/app_store/screenshots/en/framed/01..07.png
- python3 design/app_store/compose.py fr   -> design/app_store/screenshots/fr/framed/01..07.png
- A contact sheet of each language: design/app_store/screenshots/<lang>/_sheet.png (7 side by side).
- Show me both contact sheets.

RULES
- Change only design/app_store/** and (if needed for French captures) nothing in lib/ except
  lib/main_screenshots.dart. Do not touch lib/main.dart, pubspec.yaml or any l10n file.
- Never print or commit env/dev.json. Commit with message "App Store mockups with hooks (en, fr)"
  only the files under design/app_store/.
```
