# Flower decorations (Codex image prompts)

> Status 2026-12-09: to generate. The app is already wired: each file shows as
> soon as it is saved and its name is added to `LumaDecor.available` in
> `lib/core/design_system/flower_decor.dart`. Until then nothing shows, and
> nothing breaks.

## Task for Codex

1. Generate the images below with built-in image generation, one at a time.
   Generate `corner_top_right` first and use it as the **style reference** for
   all the others, so the set looks like one family.
2. Save each one as a **PNG with a real transparent background** (alpha
   channel, not a white or checkerboard background) in `assets/decor/`, with
   the exact file name.
3. Check each file: transparent corners, no text, no cropped petals at the
   edges that should be free, and the size in the table.
4. Add the names to `LumaDecor.available` in
   `lib/core/design_system/flower_decor.dart`.
5. Run `fvm flutter analyze` and `fvm flutter test`.
6. Compress: each file under 250 KB (`pngquant --quality 70-90` or similar).

Rules: original art only (never copy another app's flowers, logo or style),
no text, no letters, no watermark, no frame, no shadow box.

## Style line (add at the end of every prompt)

> delicate pink flowering branch illustration, soft painterly digital art with
> a light 3D glossy feel, cherry blossom and sakura-like five-petal flowers,
> petals in blush pink (#F9DCE5), rose pink (#F2A7BE) and deep rose (#E07A98)
> with soft white highlights, tiny dark wine (#7A2E52) stamens, thin elegant
> brown-pink branches, a few small soft green-pink leaves and round buds,
> gentle light from the top left, airy and feminine, premium wellness app
> decoration, transparent background, no text, no logo, no watermark

## The set

| File (`assets/decor/`) | Size (px) | Where it shows | Prompt (+ style line) |
|---|---|---|---|
| `corner_top_right` | 1024×1024 | Top-right corner of every main screen (behind content) | A flowering branch entering from the top-right corner and curving down and to the left, 5 to 7 open blossoms and a few buds, densest at the top-right corner and thinning towards the centre. The top and right edges of the branch touch the image edges (it continues off-screen). The bottom-left half of the image stays empty. |
| `corner_bottom_left` | 1024×1024 | Bottom-left corner of every main screen (behind content) | A smaller flowering branch rising from the bottom-left corner up and to the right, 3 to 5 blossoms, a few scattered petals. The bottom and left edges touch the branch. The top-right half stays empty. Lighter and quieter than the top-right branch. |
| `card_sprig` | 768×512 | Top-right corner of the Next Period card and other hero cards | A small horizontal sprig of 3 blossoms and 2 buds on a short branch, coming from the right edge, leaning left. Compact, fits a card corner. The right edge touches the branch. |
| `card_sprig_small` | 512×512 | Corners of small cards (Quick tips, You're doing great) | A tiny cluster of 2 blossoms and 1 bud with 2 leaves, no visible branch end. Centered, generous padding. |
| `bouquet` | 1024×1024 | "You're doing great!" card, encouragement and empty states | A soft round bouquet of blush and rose blossoms with buds and leaves, tied with a thin wine ribbon bow, slightly tilted. Centered. |
| `single_bloom` | 512×512 | Icons next to tips, list bullets, loading state | One open five-petal blossom seen from the front, glossy, with a wine centre. Centered, generous padding. |
| `petals_scatter` | 1024×1024 | Sprinkled behind the period hero and the premium screen | 8 to 12 loose single petals floating at different angles and sizes, spread over the whole image, very light and airy, lots of empty space. |
| `lotus` | 768×768 | Cycle phase card and Insights header | A soft pink lotus in bloom with two flat leaves under it, glossy 3D clay feel, wine tips on the petals. Centered. |
| `branch_divider` | 1536×384 | Between sections (Insights, Settings, end of articles) | A long thin horizontal branch with small blossoms spaced along it, both ends fading out. Very slim. |

## Check before saving

- Open each PNG on a dark background: the edges must stay clean (no white
  halo around the petals).
- The two corner branches must look good when cut by the screen edge.
- Colours: blush and rose pink with wine accents, never orange or purple.
