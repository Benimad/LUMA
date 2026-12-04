# Image prompts (illustrations, avatars, app icon)

> **Status 2026-12-04:** all 29 assets are generated and saved. The final
> 24 were generated with built-in image_gen using the calendar as the style
> reference. See `08_IMAGES_TODO.md` for integration status and
> `image-generation-manifest.json` for the prompts and exact output sizes.

Use any image generator (OpenArt, Midjourney, ChatGPT images, Figma…).
Generate the **calendar** first, then give it as the style reference for all
the others, so the set looks like one family. Save each result with the
**exact file name** shown, as a PNG with a **transparent background**.

Rules for every image: original art only (no other app's mascot, logo or
style), no text or letters inside the image, no watermark, centered subject
with generous padding.

## Style line (add at the end of every prompt)

> soft 3D clay illustration, rounded friendly shapes, matte finish, gentle
> studio lighting, pastel blush pink (#F9DCE5, #F5B8B5) and rose (#E07A98)
> with deep wine accents (#7A2E52), cream highlights, small lavender
> (#EDE3F7) touches, a few delicate pink leaves, minimal, premium feminine
> wellness aesthetic, single subject, transparent background, no text,
> no logo, no watermark

## People style (use instead for the women and avatars)

> soft painterly digital illustration, warm and calm, delicate clean lines,
> pastel blush and cream palette with deep wine accents, gentle grain,
> premium feminine wellness aesthetic, transparent background, no text,
> no logo

---

## A. Replace the current low-resolution pictures (drop-in, no code change)

Save in `assets/illustrations/` with these names. Keep the shape (width ×
height) so the screens stay the same.

| File | Size (px) | Prompt (+ style line) |
|---|---|---|
| `ref_calendar.png` | 1400×1040 | A desk calendar with two rings and a pink header, rows of small dots on the page, a glossy pink drop in front of the lower right corner, a small round clock behind it, a few pink leaves on the left |
| `ref_cycle.png` | 1240×910 | A glossy pink drop in the middle of two curved arrows forming a circle (a cycle), on a soft blush cloud shape, one small sparkle |
| `ref_leaves.png` | 1380×610 | A light horizontal spray of pink leaves and two small pink blossoms, airy, wide composition |
| `ref_goal_track.png` | 600×600 | A small pink calendar with dotted days, icon size, very simple |
| `ref_goal_symptoms.png` | 600×600 | A glossy soft pink heart |
| `ref_goal_learn.png` | 600×600 | A small pink seedling with two leaves in a round pink blob |
| `ref_goal_pregnancy.png` | 600×660 | A gentle side silhouette of a pregnant woman with long hair, holding her belly, pink tones (people style) |
| `ref_bell.png` | 1300×960 | A pink notification bell, slightly tilted, with a wine clapper, two short motion strokes at the top right, pink leaves on both sides |
| `ref_flower.png` | 1220×880 | A single pink tulip-like flower in bloom with darker wine leaves |
| `ref_focus_cycle.png` | 500×430 | A glossy pink drop |
| `ref_focus_symptoms.png` | 500×370 | A small pink lotus |
| `ref_focus_pregnancy.png` | 500×430 | A glossy pink heart |
| `ref_robot.png` | 1140×930 | A friendly round white robot assistant with a dark visor face and two happy curved eyes and smile, a small pink heart on its chest, small antenna, one sparkle, pink leaves beside it (cute but premium, not childish) |
| `ref_check.png` | 1340×840 | A big glossy pink circle with a white check mark, a soft halo, a few falling pink petals around it |
| `ref_flowers.png` | 1660×840 | A wide bed of pink flowers and buds with leaves, growing from the bottom edge, open sky above (bottom-aligned) |
| `ref_logo.png` | 600×520 | A small lotus made of 5 rounded pink petals, symmetrical, simple (also used as the logo mark) |
| `ref_woman.png` | 1700×1510 | A young woman with long wavy dark-brown hair, eyes gently closed, a peaceful smile, holding pink flowers near her face, cream sweater, pink flowers around her, shoulders up (people style) |

## B. New pictures for screens that still use emoji

Save in `assets/illustrations/`; then ask the agent to switch the screen
(task 10 in `02_NEXT_TASKS.md`).

| File | Size (px) | Screen | Prompt (+ style line) |
|---|---|---|---|
| `art_privacy.png` | 1000×1000 | Privacy consent | A rounded pink shield with a small heart-shaped lock in the middle, wine edges, two pink leaves |
| `art_name.png` | 1000×1000 | "What should we call you?" | A single open hibiscus-like blossom with two leaves and a tiny sparkle |
| `art_due_date.png` | 1000×1000 | Due date | A pair of soft knitted baby booties beside a small calendar page with a heart |
| `art_period_length.png` | 1000×1000 | Period length | A glossy pink drop with three small dots beneath it, like a soft progress row |
| `art_trying.png` | 1000×1000 | Trying to conceive | A small hourglass with pink sand and a tiny heart at the bottom |

## C. Avatars (profile pictures the user can pick)

Six round avatars, 512×512, transparent outside the circle, people style,
same family. Shoulders-up portraits, calm smiles, diverse:

1. `avatar_1.png`: woman with long wavy dark-brown hair, warm skin.
2. `avatar_2.png`: woman with a short black bob, light skin, small earrings.
3. `avatar_3.png`: woman wearing a soft blush hijab, olive skin.
4. `avatar_4.png`: woman with curly natural hair, deep brown skin.
5. `avatar_5.png`: woman with a long blonde braid, fair skin, freckles.
6. `avatar_6.png`: woman with a high bun, tan skin, gold hoop earrings.

Background inside each circle: a soft blush gradient. Save in
`assets/illustrations/avatars/`.

## D. App icon

`assets/icon/app_icon.png`, 1024×1024, **no transparency**:
> The LUMA lotus mark (5 rounded petals) in rose and blush with a soft
> highlight, centered on a deep wine (#7A2E52) to soft wine gradient
> background, generous padding for the iOS mask, no letters, premium,
> simple enough to read at 60 px

Then run `fvm dart run flutter_launcher_icons` if it is configured, or ask
the agent to wire it.
