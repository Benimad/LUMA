# Image generation complete (status 2026-12-04)

Done (5/29, already in `assets/illustrations/`, full resolution):
`ref_calendar`, `ref_cycle`, `ref_leaves`, `ref_bell`, `ref_flower`.

**Done: all 29/29 images.** The remaining 24 were generated with built-in
image_gen and saved at the exact paths and dimensions below. All artwork
has real alpha transparency except the opaque 1024x1024 app icon.
The calendar was used as the style reference. Original prompts and output
paths are recorded in `image-generation-manifest.json`.
All 24 output sizes and alpha channels were checked, and the combined
preview was visually reviewed: `design/generated-artwork-preview.jpg`.
Flutter 3.47.5 analysis is clean and all 241 tests pass. No screen wiring
was changed in this task.

Integration done (2026-12-04, Claude):
- 6 portraits (`avatar_1`…`avatar_6`) are the first choices in Settings →
  Profile and show on Today and Settings (`assets/illustrations/avatars/`).
- The 5 onboarding emoji now show `art_privacy`, `art_name`, `art_due_date`,
  `art_period_length`, `art_trying` (`RefEmojiArt(illustration: …)`).
- Launcher icons generated from `assets/icon/app_icon.png` with
  `flutter_launcher_icons` (iOS AppIcon set + Android mipmaps).
- `art_*` downscaled to 600 px and `ref_woman` to 1200 px (display size):
  illustrations went from 16 MB to 12 MB.

The prompts below are retained for reproducibility.

How to save every image:
- Use the **exact file name** and the **size** given (crop or resize after).
- Use a PNG with a **transparent background** (except the app icon).
- Use no text, letters, logo or watermark, and nothing copied from another app.

Order to work in: 1 → 4 first (people see them in onboarding), then the
avatars, then the rest.

---

## 1. Onboarding goal and focus icons (drop-in, no code change)

Small icons. Keep them **very simple**: they show at about 60 px.

**`ref_goal_track.png`**, 600×600
```
A small pink desk calendar icon with a few rows of soft dots for days and one day circled in deep wine, very simple, centered with generous padding. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, pastel blush pink (#F9DCE5, #F5B8B5) and rose (#E07A98) with deep wine accents (#7A2E52), cream highlights, minimal, premium feminine wellness aesthetic, single subject, transparent background, no text, no logo, no watermark
```

**`ref_goal_symptoms.png`**, 600×600
```
A single glossy soft pink heart, slightly tilted, one small cream highlight, centered with generous padding. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, pastel blush pink (#F9DCE5, #F5B8B5) and rose (#E07A98) with deep wine accents (#7A2E52), minimal, premium feminine wellness aesthetic, single subject, transparent background, no text, no logo, no watermark
```

**`ref_goal_learn.png`**, 600×600
```
A small pink seedling with two rounded leaves growing from a soft round pink blob, centered with generous padding. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, pastel blush pink (#F9DCE5, #F5B8B5) and rose (#E07A98) with deep wine accents (#7A2E52), cream highlights, minimal, premium feminine wellness aesthetic, single subject, transparent background, no text, no logo, no watermark
```

**`ref_goal_pregnancy.png`**, 600×660
```
A gentle side-view silhouette of a pregnant woman with long hair, both hands softly holding her belly, calm and tender, shoulders to hips, centered. Soft painterly digital illustration, warm and calm, delicate clean lines, pastel blush and cream palette with deep wine (#7A2E52) accents, gentle grain, premium feminine wellness aesthetic, transparent background, no text, no logo
```

**`ref_focus_cycle.png`**, 500×430
```
A single glossy pink drop with a cream highlight, upright, centered with generous padding. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, rose (#E07A98) and blush (#F5B8B5) with a deep wine (#7A2E52) shadow tone, minimal, premium feminine wellness aesthetic, single subject, transparent background, no text, no logo, no watermark
```

**`ref_focus_symptoms.png`**, 500×370
```
A small pink lotus flower with rounded petals, seen slightly from the front, centered, wide composition. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, pastel blush pink (#F9DCE5, #F5B8B5) and rose (#E07A98) with deep wine accents (#7A2E52), minimal, premium feminine wellness aesthetic, single subject, transparent background, no text, no logo, no watermark
```

**`ref_focus_pregnancy.png`**, 500×430
```
A glossy pink heart with a tiny cream highlight, centered with generous padding. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, rose (#E07A98) and blush (#F5B8B5) with deep wine (#7A2E52) accents, minimal, premium feminine wellness aesthetic, single subject, transparent background, no text, no logo, no watermark
```

## 2. Onboarding big pictures (drop-in, no code change)

**`ref_robot.png`**, 1140×930 (the guide in onboarding and the face of "Ask LUMA")
```
A friendly round white robot assistant with a glossy dark wine visor face showing two happy curved eyes and a small smile, a tiny pink heart on its chest, one short antenna with a pink bead, one small sparkle beside it, a few pink leaves at its side, cute but premium and calm, not childish, centered. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, white and cream body with pastel blush pink (#F9DCE5, #F5B8B5), rose (#E07A98) and deep wine (#7A2E52) accents, minimal, premium feminine wellness aesthetic, transparent background, no text, no logo, no watermark
```

**`ref_check.png`**, 1340×840
```
A big glossy pink circle with a clean white check mark in the middle, a soft pink halo around it, a few pink petals gently falling around, wide composition, centered. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, rose (#E07A98) and blush (#F5B8B5) with deep wine (#7A2E52) accents, cream highlights, minimal, premium feminine wellness aesthetic, transparent background, no text, no logo, no watermark
```

**`ref_flowers.png`**, 1660×840 (sits at the bottom of the screen)
```
A wide low bed of pink flowers, tulips and small buds with soft leaves, all growing from the bottom edge of the image, open empty space above, bottom-aligned, very wide composition. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, pastel blush pink (#F9DCE5, #F5B8B5) and rose (#E07A98) with deep wine (#7A2E52) leaves and accents, cream highlights, premium feminine wellness aesthetic, transparent background, no text, no logo, no watermark
```

**`ref_logo.png`**, 600×520 (also the logo mark)
```
A small symmetrical lotus made of exactly five rounded pink petals, front view, simple and iconic, readable at small size, centered. Soft 3D clay illustration, rounded shapes, matte finish, gentle studio lighting, rose (#E07A98) outer petals and blush (#F5B8B5) inner petals with a subtle deep wine (#7A2E52) base, minimal, premium, transparent background, no text, no letters, no logo of any brand, no watermark
```

**`ref_woman.png`**, 1700×1510
```
A young woman with long wavy dark-brown hair, eyes gently closed, a peaceful smile, holding a few pink flowers near her face, wearing a cream knit sweater, soft pink flowers around her, shoulders-up portrait, calm and warm. Soft painterly digital illustration, delicate clean lines, pastel blush and cream palette with deep wine (#7A2E52) accents, gentle grain, premium feminine wellness aesthetic, transparent background, no text, no logo
```

## 3. Avatars (profile pictures). Needs a small code change after.

Save in `assets/illustrations/avatars/`. Each is 512×512, a round portrait
with a soft blush gradient inside the circle and transparency outside it.
They should all be one family: same framing, same light.
After they are saved, ask the agent: "wire the avatar PNGs into
ProfileAvatar". Today the picker uses emoji art (`profileAvatars` in
`lib/features/settings/presentation/settings_kit.dart`).

Add this ending to each avatar line below:
```
, shoulders-up portrait, calm gentle smile, looking slightly toward the viewer, inside a circle filled with a soft blush pink gradient (#F9DCE5 to #F5B8B5), transparent outside the circle. Soft painterly digital illustration, warm and calm, delicate clean lines, pastel blush and cream palette with deep wine (#7A2E52) accents on the clothes, gentle grain, premium feminine wellness aesthetic, no text, no logo
```

1. **`avatar_1.png`**: `A young woman with long wavy dark-brown hair and warm light-brown skin`
2. **`avatar_2.png`**: `A young woman with a short sleek black bob, light skin and small pearl earrings`
3. **`avatar_3.png`**: `A young woman wearing a soft blush-pink hijab, olive skin`
4. **`avatar_4.png`**: `A young woman with voluminous curly natural hair and deep brown skin`
5. **`avatar_5.png`**: `A young woman with a long blonde braid over one shoulder, fair skin and light freckles`
6. **`avatar_6.png`**: `A young woman with a high bun, tan skin and small gold hoop earrings`

## 4. Pictures for screens that still use emoji. Needs a small code change after.

Save in `assets/illustrations/`, then ask the agent to switch the screen
(task 10 in `02_NEXT_TASKS.md`).

**`art_privacy.png`**, 1000×1000 (privacy consent, and the "Ask LUMA" consent sheet)
```
A rounded pink shield with a small heart-shaped lock in the middle, deep wine edges, two pink leaves at its base, centered with generous padding. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, pastel blush pink (#F9DCE5, #F5B8B5) and rose (#E07A98) with deep wine accents (#7A2E52), cream highlights, minimal, premium feminine wellness aesthetic, single subject, transparent background, no text, no logo, no watermark
```

**`art_name.png`**, 1000×1000 ("What should we call you?")
```
A single open hibiscus-like pink blossom with two leaves and one tiny sparkle, centered with generous padding. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, pastel blush pink (#F9DCE5, #F5B8B5) and rose (#E07A98) with deep wine accents (#7A2E52), minimal, premium feminine wellness aesthetic, single subject, transparent background, no text, no logo, no watermark
```

**`art_due_date.png`**, 1000×1000 (due date)
```
A pair of soft knitted baby booties in blush pink beside a small calendar page marked with a little heart, centered with generous padding. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, pastel blush pink (#F9DCE5, #F5B8B5) and rose (#E07A98) with deep wine accents (#7A2E52), cream highlights, minimal, premium feminine wellness aesthetic, transparent background, no text, no numbers, no logo, no watermark
```

**`art_period_length.png`**, 1000×1000 (period length)
```
A glossy pink drop with a row of three small round dots beneath it, like a soft progress row, centered with generous padding. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, rose (#E07A98) and blush (#F5B8B5) with deep wine (#7A2E52) accents, minimal, premium feminine wellness aesthetic, transparent background, no text, no logo, no watermark
```

**`art_trying.png`**, 1000×1000 (trying to conceive)
```
A small rounded hourglass with pink sand falling and a tiny pink heart resting at the bottom, centered with generous padding. Soft 3D clay illustration, rounded friendly shapes, matte finish, gentle studio lighting, pastel blush pink (#F9DCE5, #F5B8B5) and rose (#E07A98) with deep wine accents (#7A2E52), cream highlights, minimal, premium feminine wellness aesthetic, transparent background, no text, no logo, no watermark
```

## 5. App icon. Needs a small code change after.

**`assets/icon/app_icon.png`**, 1024×1024, **no transparency**
```
App icon: a simple symmetrical lotus mark made of five rounded petals in rose (#E07A98) and blush (#F5B8B5) with a soft glossy highlight, centered on a smooth deep wine (#7A2E52) to soft wine (#9A4A6E) diagonal gradient background, generous padding so it survives the iOS rounded mask, readable at 60 px, premium and calm. Soft 3D clay style, no letters, no text, no border, no watermark, full square background with no transparency
```
Then ask the agent to wire the icon (flutter_launcher_icons).
