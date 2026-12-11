# Petaly onboarding illustrations, v2: flat people scenes (Codex task)

> Status 2026-12-10: to do. It replaces the spots of task 14, which the owner
> rejected. The owner likes the privacy shield now in `assets/spots/shield.svg`:
> **match its look** for the other 10 screens. Do not change `shield.svg`.
> Show the contact sheet to the owner before wiring anything in.

## The style (match `assets/spots/shield.svg`)

Modern flat vector illustration, like the clean "spot scenes" in onboarding
screens of top iOS apps:

- **Flat fills only.** No outlines, no gradients, no shadows, no textures,
  no 3D. One flat darker tone may be used for a fold or a shaded side
  (for example the left half of the shield).
- **Simple, friendly woman** in most scenes: about 2/3 of the canvas high,
  simple geometric body, no facial features except at most a tiny smile,
  long or tied **wine-coloured hair**, rounded hands. Vary poses, never
  the same pose twice. Skin tones vary across the set: light `#FFD3C2`,
  medium `#E8A882`, deep `#A0613F`.
- **One big object** that says the subject (calendar, bell, chat bubble,
  shield…), drawn larger than life next to the woman.
- 2–3 tiny accents at most: small leaves made of petal shapes, little
  dots, a 4-point sparkle. No busy background, no floor line, no frame.
- Calm and warm, for women 18–40. No medical imagery (no syringes, pills,
  blood, anatomy). Period-related items stay abstract: a rose petal-drop
  on a calendar, never red.

## Colours (only these)

| Role | Hex |
|---|---|
| Main accent (big object, clothes) | Deep rose `#E07A98` |
| Darker accent (shaded side) | `#C9627F` |
| Light accent | Rose `#F5AFC5` |
| Hair, small details, dark object parts | Wine `#5A1F3D` |
| Paper, highlights, check marks | White `#FFFFFF` |
| Soft base shapes | Blush `#F8E3EA` |
| Skin | see the skin tones above |

## Format

- **Preferred: hand-written SVG**, `viewBox="0 0 600 600"`, transparent
  background, only `<path>`, `<circle>`, `<ellipse>`, `<rect>` and
  `<g transform>`. The illustration fills the canvas edge to edge (no
  padding, like `shield.svg`). It must still read at 116 px.
- If drawing people in SVG gives poor results, generate **1024×1024 PNG
  with a transparent background** instead, using the same style text, and
  say so in the report.

## The set (file name = key)

Save in `assets/spots/` and overwrite the task-14 files. Each line: the
screen, then the scene.

1. `hibiscus.svg` (Your name): a woman waving hello beside a big white
   name card with a rose flower in its corner.
2. `calendar.svg` (Last period): a woman holding a big pencil, marking a
   day on a large calendar page; the marked day is a rose petal-drop.
3. `drop.svg` (Cycle and period length): a woman sitting beside a big ring
   made of 8 petals, one petal deep rose and the others light rose.
4. `herb.svg` (Goals): a woman reaching up to a big target or flag made of
   petal shapes, with a small plant growing beside her.
5. `tulip.svg` (Focus): a woman sitting cross-legged and calm, eyes closed,
   with a big tulip behind her.
6. `bell.svg` (Reminders): a woman holding a phone, a big bell above it
   with a small rose dot (notification badge).
7. `thinking.svg` (AI assistant): a woman next to a big chat bubble with
   three dots and a small sparkle; a smaller reply bubble behind it.
8. `check.svg` (All set): a woman jumping with joy beside a big round
   badge with a white check mark.
9. `baby.svg` (Due date): a pregnant woman standing, one hand on her
   belly, beside a small calendar with a heart.
10. `hourglass.svg` (Trying to conceive): a woman and a partner holding
    hands under a small heart, simple and tender (no bed, no nudity).

## Steps

1. Draw the 10 files in `assets/spots/`.
2. Render a contact sheet `codex-task/spots_preview/_sheet_v2.png`: the 10
   new files plus `shield.svg`, on the app background (top `#FBDDE7`, middle `#FCEAF0`), at 116 px
   and at 200 px. Stop and show it to the owner.
3. After the owner approves, run `fvm flutter analyze` and `fvm flutter
   test`. The app already loads every `assets/spots/<name>.svg`
   (`RefEmojiArt.spots` in
   `lib/features/onboarding/presentation/steps/reference_kit.dart`). For
   PNGs, tell the owner: the loader needs a small change first.

Do not change any other file. Do not copy any illustration library's
artwork; draw original scenes.
