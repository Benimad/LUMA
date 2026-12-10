# Petaly app icon (Codex task)

> Status 2026-12-10: to generate. The owner picks the final concept. Do not
> replace `assets/icon/app_icon.png` until the owner has chosen.

## Why it matters

The icon is the first thing she sees in the App Store search results, next to
Flo, Clue, Stardust and Natural Cycles. It must:

- stand out in a row of pink and red period apps;
- read clearly at 29 px (Settings) and at 60 px (home screen);
- feel premium, warm and calm, never childish or clinical.

## Brand facts (use these, do not invent others)

- Name: **Petaly**. It is a warm, premium cycle tracker with an AI assistant.
- The one feature is a **ring of petals**: the cycle drawn as about 28 petals
  around a circle, with today's petal highlighted. This is the app's own idea
  and the strongest link between the icon and the product.
- Palette:

  | Role | Hex |
  |---|---|
  | Wine (ink, deep background) | `#5A1F3D` |
  | Plum (lighter wine) | `#7A2E52` |
  | Deep rose | `#E07A98` |
  | Rose (buttons) | `#F5AFC5` |
  | Blush | `#F8E3EA` |
  | Cream white | `#FFFAFA` |

- Look: soft, glossy and slightly 3D, with gentle light from the top left, like
  the flower decorations in `assets/decor/`. Look at
  `assets/decor/corner_top_right.png` and the current icon
  `assets/icon/app_icon.png` (a pink lotus on wine) before starting.

## Hard rules (App Store and brand)

1. Output is a square **1024×1024 PNG**, fully **opaque** (no transparency) and
   with no rounded corners. iOS adds the mask itself.
2. **No text, no letters, no words, no numbers, no watermark.** The one
   exception is concept D, where the letter shape is the whole idea.
3. Keep the main shape inside the central **~80 %** so the iOS corner mask
   never cuts it. Leave even margins.
4. One clear subject. No small details that turn to mush at 29 px. No thin
   lines under ~20 px wide at 1024.
5. Original art only. Never copy or imitate the logo, shapes or colours of
   Flo, Clue, Stardust, Natural Cycles, Ovia or any other app. In particular:
   - no plain pink circle or dot on a white background (close to Flo);
   - no red circle clusters (close to Clue);
   - no moon with stars (close to Stardust).
6. No medical symbols: no blood drop as the main shape, no uterus, no cross, no
   calendar grid.

## Style line (add at the end of every prompt)

> premium iOS app icon, soft glossy 3D illustration with gentle depth, smooth
> rounded forms, light from the top left with a soft highlight and a subtle
> inner glow, palette deep wine #5A1F3D, plum #7A2E52, deep rose #E07A98,
> rose #F5AFC5, blush #F8E3EA and cream white, calm, warm, elegant, feminine
> but not childish, centered composition with generous margins, square
> 1024x1024, opaque background, no text, no letters, no watermark, no border,
> no rounded corners

## Step 1: four concepts (one image each)

Save each one in `codex-task/icon_concepts/` with the file name below. For a
concept that has a clear second take, also save `_b`.

| File | Concept | Prompt (+ style line) |
|---|---|---|
| `A_petal_ring.png` | **Petal ring** (recommended: it is the app itself) | A perfect ring of 12 soft glossy petals arranged around an empty circular centre, like a flower drawn as a clock. The petals blend from blush to deep rose as they go around. One petal, at the top, is larger, brighter rose and glowing softly, showing "today". Deep wine background with a soft radial glow behind the ring. |
| `B_single_bloom.png` | **One perfect bloom** | A single five-petal blossom seen from the front, petals in rose and blush with soft white highlights, tiny wine stamens in the centre, very round and simple. It floats on a deep wine background with a soft pink glow behind it. A refined, more premium take on a cherry blossom, not a cartoon. |
| `C_petal_moon.png` | **Petal crescent** | Five or six glossy rose petals curving together into a soft crescent shape, a quiet nod to a cycle, with one small round bud in the open part of the crescent. Deep wine to plum vertical gradient background. No stars. |
| `D_petal_p.png` | **Petal "P"** | A lowercase letter p shaped entirely from two or three overlapping glossy rose petals: the stem is one long petal and the bowl is a round curled petal. It must read as a flower first and as a p second. Blush background with a soft rose glow, wine shadow under the petals. |
| `E_lotus_v2.png` | **The current lotus, made premium** | The same idea as `assets/icon/app_icon.png` (a five-petal lotus seen from the front, on wine), redone with more refined glossy petals, a subtle gradient from blush tips to deep rose bases, a soft glow behind the flower, and a richer wine-to-plum background. Keep the silhouette simple and bold. |

## Step 2: check every concept at real size

1. Make a contact sheet `codex-task/icon_concepts/_sheet.png` with each
   concept:
   - at 1024, 180, 60 and 29 px;
   - with the iOS rounded-square mask applied (corner radius ≈ 22.37 % of the
     size);
   - on a white and a black background, to stand in for light and dark home
     screens.
2. Add a fake App Store search row to the sheet: each concept at 60 px next to
   three plain pink and red circles standing in for competitors. This shows
   which concepts stand out. Do not use real competitor logos.
3. Write a short note under the sheet for each concept:
   - Is it readable at 29 px?
   - Does it stand out from the row?
   - Does it look like any known app? If so, drop it.

Then **stop** and show the sheet to the owner. The owner picks one concept
(or asks for changes).

## Step 3: after the owner picks (not before)

1. Make the final icon at 1024×1024, opaque, and save it as
   `assets/icon/app_icon.png`. Keep the old one as
   `assets/icon/app_icon_lotus_v1.png`.
2. Also save the subject alone on a transparent background as
   `assets/icon/app_icon_foreground.png` (1024×1024, subject inside the
   central 66 %). It is used for the Android adaptive icon and a later iOS 26
   layered icon.
3. Run `dart run flutter_launcher_icons`.
4. Check that `ios/Runner/Assets.xcassets/AppIcon.appiconset/` and
   `android/app/src/main/res/mipmap-*` were regenerated and that the 1024 file
   has no alpha: `sips -g hasAlpha` must print `no`.
5. Run `fvm flutter analyze` and `fvm flutter test`.
6. Do not commit. The owner reviews it on the simulator first.
