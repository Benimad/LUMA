> **Outdated (2026-12-01).** Use `codex-task/04_IMAGE_PROMPTS.md` (images) and `codex-task/02_NEXT_TASKS.md` (tasks) instead. Kept for history.

# Codex tasks: LUMA image assets

Paste one task at a time into Codex, opened in the `cycle_app` folder.
Rules for every image: original art only, no other app's logo, mascot or style, no text inside the image, no realistic human bodies.
Palette: Warm Cream #FFF8F3, Soft Peach #F9DCD8, Blush #F5B8B5, Coral #E88F91, Lavender #A987B8, Deep Plum #493D48. Style: pressed flowers and a paper diary, soft organic shapes, flat with subtle paper grain, premium and calm, never childish.

## Task 1: app icon
Generate a 1024x1024 PNG app icon for "LUMA", a women's cycle-tracking app. A single abstract flower made of 5–7 rounded petals arranged in a ring (suggesting a cycle), coral and blush petals on a warm cream background, one petal slightly lifted in lavender. No letters. No transparency. Centered, with enough padding for the iOS and Android masks.
Save as `assets/icon/app_icon.png`.

## Task 2: onboarding illustrations (3 images)
Generate 3 PNGs, 1200x1200, with transparent backgrounds, in the same visual family:
1. `assets/images/onboarding_welcome.png`: a loose bouquet of abstract pressed flowers and leaves, coral, blush and lavender.
2. `assets/images/onboarding_privacy.png`: a closed paper diary with a small pressed flower and a soft lavender ribbon (meaning: your data stays private).
3. `assets/images/onboarding_ready.png`: a ring of petals opening, with a few small leaves (meaning: your cycle is ready).

## Task 3: empty-state illustrations (3 images)
800x800 PNGs, transparent, simpler and lighter than the onboarding ones:
- `assets/images/empty_calendar.png`: a single bud on a stem.
- `assets/images/empty_insights.png`: three small leaves in a row, growing larger.
- `assets/images/empty_chat.png`: a petal shaped like a speech bubble.

## When done
Don't edit any Dart code or pubspec.yaml. Tell Claude the file paths. Claude registers the assets and connects them to the screens.
