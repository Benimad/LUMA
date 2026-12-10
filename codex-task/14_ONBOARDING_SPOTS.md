# Petaly onboarding spot illustrations: flat SVG (Codex task)

> Status 2026-12-10: to do. The owner finds the current onboarding art (an
> icon inside a pink disc with a ring and glow) too generic. They want clean,
> modern **spot illustrations**, "not art": no 3D, no painterly look, no AI
> image generation. Show the contact sheet to the owner before wiring
> anything into the app.

## References (level of simplicity only; never copy shapes)

These are Mobbin onboarding screens the owner pointed at
(mobbin.com, UI elements, "Illustration"):

- **Monzo**: a small flat object with 3–4 colours, solid fills and a few
  sparkles around it;
- **Ahead**: overlapping flat objects (paper, lens, shield) with one accent
  colour;
- **Forest**: one big simple shape with one bold symbol;
- **Ten Percent Happier**: plain, confident shapes; nothing decorative.

## Style rules

- Hand-written SVG, `viewBox="0 0 400 400"`, transparent background. Only
  `<path>`, `<circle>`, `<ellipse>`, `<rect rx>` and `<g transform>`, with exact
  numbers.
- Flat fills only. No gradients, no shadows, no blur, no textures and no
  outlines thicker than the line rule below.
- **One family**: the same corner radius (24 at 400 px), the same line width
  where lines exist (10), the same small "sparkle" (a 4-point star made of 2
  vesica petals) and the same small dots.
- Built from the logo's language: the **petal (vesica lens)** and the **dot**
  from `assets/brand/` / `lib/core/design_system/luma_mark.dart`. Use petals
  as leaves, flames, drops and accents.
- 3 colours per spot plus white, from this palette only:

  | Role | Hex |
  |---|---|
  | Wine (main dark, symbols) | `#5A1F3D` |
  | Deep rose (main accent) | `#E07A98` |
  | Rose | `#F5AFC5` |
  | Blush (base shapes) | `#F8E3EA` |
  | White (highlights, paper) | `#FFFFFF` |

- A soft blush **base blob** (an irregular rounded shape, not a circle)
  behind each object, about 70% of the canvas, so every screen has the same
  footprint.
- The object fills about 60% of the canvas and is optically centred. It must
  read at 84 px (the privacy screen size) and stay crisp at 190 px.
- No people, no faces, no text and no logos. No medical imagery (no
  syringes, pills, anatomy or blood). Drops are rose, never red.

## The set (file name = key; screen)

| File | Screen | Idea |
|---|---|---|
| `shield.svg` | Privacy | a rounded shield with a petal-shaped keyhole and a small lock dot |
| `hibiscus.svg` | Your name | a name tag / card with a small 5-petal flower in the corner |
| `calendar.svg` | Last period | a calendar page with one day marked by a rose petal-drop |
| `drop.svg` | Cycle length, period length | a ring of 6–8 petals (the cycle) with one deep-rose petal |
| `herb.svg` | Goals | a sprig of 3 petal leaves growing from a short stem |
| `tulip.svg` | Focus | one simple tulip made of 3 petals |
| `bell.svg` | Reminders | a rounded bell with a petal clapper and 2 sparkles |
| `thinking.svg` | AI assistant | a speech bubble with 3 dots and a sparkle |
| `check.svg` | All set | a check mark inside a soft petal rosette |
| `baby.svg` | Due date | a small moon and star over a rounded cradle shape |
| `hourglass.svg` | Trying to conceive | a rounded hourglass with rose "sand" as petals |

## Steps

1. Draw all 11 SVGs in `assets/spots/`.
2. Rasterise each to a 400 px PNG in `codex-task/spots_preview/` and build
   one contact sheet `codex-task/spots_preview/_sheet.png`: all 11 on the app
   background `#FFF7F9`, at 160 px and at 84 px. Stop here and show the sheet
   to the owner.
3. Only after the owner approves:
   - add `    - assets/spots/` under `flutter: assets:` in `pubspec.yaml`;
   - list the approved names in `RefEmojiArt.spots` in
     `lib/features/onboarding/presentation/steps/reference_kit.dart` (each
     listed name draws `assets/spots/<name>.svg`; others keep the old disc);
   - run `fvm flutter analyze` and `fvm flutter test`.

Do not change any other file. Do not delete the old art.
