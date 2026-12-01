> **Outdated (2026-12-01).** Use `codex-task/04_IMAGE_PROMPTS.md` (images) and `codex-task/02_NEXT_TASKS.md` (tasks) instead. Kept for history.

# LUMA illustration brief (OpenArt)

Goal: replace the Fluent 3D emoji placeholders with one original, coherent illustration set that matches the user's LUMA mockup (pink calendar with a drop, pink bell, lotus, heart, open book, check badge, a woman with flowers, a bed of flowers).

**Why separate illustrations and not whole screens.** The app draws the screens in Flutter (text, buttons, fields, dots). OpenArt only makes the **pictures** that go into them. A picture of a full screen can't be used: its text can't be translated, it isn't accessible, and it doesn't fit every phone size.

## How the app uses them

1. Save each PNG to `assets/illustrations/<name>.png`. The names are in the table below.
2. Add the name to `LumaIllustrations.available` in `lib/core/design_system/illustration.dart`.
3. Every screen already asks for its illustration by name. While a name is missing, it shows the emoji, so nothing breaks.

## Style (put this at the end of every prompt)

> soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, pastel blush pink (#F5B8B5, #FBE3EA) with deep wine accents (#7A2E52) and cream highlights, subtle lavender (#D9C6E3) touches, minimal, premium feminine wellness aesthetic, centered single subject, plenty of padding, **transparent background**, no text, no letters, no logos, no watermark

For **people**, use this instead:

> soft painterly digital illustration, warm and calm, delicate linework, pastel blush pink and cream palette with deep wine accents, gentle grain, premium feminine wellness aesthetic, transparent background, no text, no logos

- Format: PNG with transparency. 1024×1024 for icons; 1024×1280 (portrait) for the welcome woman; 1600×640 for the flower bed.
- Keep one seed or style reference for the whole set, so the pieces look like a family. Generate the calendar first and reuse it as the style reference.
- Never copy another app's characters or art. Only original output.

## The set

| File name | Where it shows | Prompt (then add the style line) |
|---|---|---|
| `welcome_woman` | Welcome hero (replaces the sample ring) | A young woman with long wavy brown hair, eyes gently closed, a peaceful smile, holding a single pink flower near her face, surrounded by delicate pink flowers and leaves, shoulders up, cream sweater. **Person style.** Portrait. |
| `privacy_shield` | Privacy step | A rounded shield with a small heart-shaped lock on it, blush pink with wine edges |
| `name_flower` | Name step | A single open hibiscus-like blossom with two leaves |
| `calendar_drop` | Last period step | A desk calendar with two rings, pink header, a big glossy pink blood-drop in front of the lower right corner, a few dots on the page |
| `due_date` | Due date step | A small soft baby bootie pair beside a calendar page with a heart |
| `bell` | Reminders step | A pink notification bell slightly tilted, two small motion strokes on the right |
| `goal_track` | Goal: Track my cycle | A small pink calendar with dotted days, icon-sized composition |
| `goal_body` | Goal: Understand my body | A pink lotus flower in bloom |
| `goal_trying` | Goal: Trying to conceive | A soft glossy pink heart |
| `goal_pregnancy` | Goal: Follow my pregnancy | A gentle abstract silhouette of a pregnant belly in a pink circle with a tiny heart |
| `ai_assistant` | (later) AI intro step | A friendly abstract assistant: a glowing pearl orb with five soft petals around it, lavender and blush |
| `check_badge` | Completion | A big pink circle badge with a deep wine checkmark |
| `flower_bed` | Completion, bottom | A low wide bed of delicate pink and wine flowers with leaves, sitting on a soft pink hill. Wide 1600×640 |

## Not to build

- "Already have an account? Sign in": there are no accounts yet, so it would be a dead link, and App Review rejects those.
- Mockup screens 6 (personalization) and 7 (AI intro):
  - Screen 6 repeats the goal step, so it is not needed.
  - Screen 7 should only ship once the AI assistant actually exists.

## Cost

Each OpenArt generation uses **OpenArt credits** from the user's own account. Agree on a credit budget first; generating the 13 images with retries can take 30–60 generations. Generate the calendar first, show it to the user, and only then do the rest.
