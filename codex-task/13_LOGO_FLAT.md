# Petaly logo v2: flat, geometric, classy (Codex task)

> Status 2026-12-10: to do. It replaces the 3D concepts in
> `codex-task/icon_concepts/`, which the owner rejected as "too much art". The
> owner picks the final logo. Do not touch `assets/icon/app_icon.png` before
> the owner chooses.

## What the owner wants

A **brand mark**, not an illustration. Simple, flat, geometric and confident,
like the best app logos on Mobbin, for example:

- Headspace: one orange dot;
- Blinkist: a drop inside a cut circle;
- pillowtalk: three ovals that form a "p";
- Trainline: a heart drawn with one line;
- Lifesum: a serif wordmark.

These are references for the **level of simplicity** only. Never copy their
shapes.

What makes such a logo look premium:

- 1 to 3 simple shapes, built from circles, arcs and petal shapes (vesica);
- 2 colours (the mark plus the background), 3 at most;
- flat fills, with no 3D, no gloss, no texture, no drop shadow and no
  painterly gradient. One very subtle background gradient is allowed;
- perfect geometry: equal stroke widths, shared radii, optical centring;
- recognisable at 29 px and as a black-and-white silhouette.

## How to make it: SVG code, not image generation

Draw every concept as **hand-written SVG** (`viewBox="0 0 1024 1024"`). Use
only `<path>`, `<circle>`, `<ellipse>` and `<g transform>`, with exact numbers.
Then rasterise it to PNG with `rsvg-convert`, `cairosvg` or a headless browser.
SVG gives crisp edges, true symmetry and easy colour swaps.

Save in `codex-task/logo_v2/`:

- `<name>.svg` (the mark alone, transparent background);
- `<name>_icon.svg` and `<name>_icon.png` (the app icon: 1024×1024,
  opaque background, no rounded corners).

## Brand

- Name: **Petaly**. A warm, premium cycle tracker with an AI assistant.
- The product idea is a **ring of petals**: the cycle drawn as petals around a
  circle, with today's petal highlighted.
- Colours:

  | Role | Hex |
  |---|---|
  | Wine | `#5A1F3D` |
  | Plum | `#7A2E52` |
  | Deep rose | `#E07A98` |
  | Rose | `#F5AFC5` |
  | Blush | `#F8E3EA` |
  | Cream | `#FFFAFA` |

- Allowed pairs (mark on background):
  - rose `#F5AFC5` on wine `#5A1F3D`;
  - wine on blush `#F8E3EA`;
  - cream on deep rose `#E07A98`.
- Wordmark font: **Newsreader** (in `assets/fonts/`), used in the app titles.

## The six concepts

Keep every concept simple. If a concept needs more than 6 shapes, it is too
complex.

1. **`ring8`: Petal ring, minimal.** Eight identical petal shapes (vesica,
   pointed at both ends) around an empty centre, like a clock face.
   - Seven petals are rose at 35 % opacity, or outlined.
   - The petal at 12 o'clock is solid rose and slightly longer. That is
     "today".
   - Wine background.
   - It is the app's own idea, reduced to a symbol.
2. **`petal_dot`: One petal + one dot.** A single tall petal (vesica) tilted
   about 20°, with a small solid circle beside its tip, like a new petal about
   to fall or "today" on the cycle.
   - Two shapes in total, Headspace-level simple.
   - Rose on wine.
3. **`p_petals`: A "p" from two petals.** A lowercase p made from one long
   vertical petal (the stem) and one round petal or circle overlapping it at
   the top right (the bowl).
   - Where they overlap, show the overlap in a third tone, deep rose, like
     overlapping glass.
   - It should read as a flower and as a "p".
   - Wine on blush.
4. **`bloom4`: Four-petal bloom.** Four rounded petals in a cross, meeting at
   the centre, with a small circle cut out of the middle (negative space).
   - One petal is a different tone (deep rose instead of rose) to mark
     "today".
   - Rose and deep rose on wine.
5. **`orbit`: Cycle orbit.** A thin circle (stroke about 7 % of the width) with
   one small petal sitting on the circle at 1 o'clock, like a moving point on
   a cycle. The petal follows the curve of the ring.
   - Cream on deep rose.
6. **`wordmark`: Petaly wordmark.** "Petaly" in Newsreader Medium, lowercase or
   title case (try both), tight letter spacing.
   - The dot of a decorative element or the tail of the "y" ends in a small
     petal.
   - Wine on cream.
   - It is used on the splash screen and the website, not as the app icon.

For concepts 1 to 5 also make a **wordmark lockup**: the mark on the left and
"Petaly" in Newsreader Medium on the right, at the right size and spacing
(`<name>_lockup.svg`).

## Rules

- Original work only. Never copy or come close to the marks of Flo, Clue,
  Stardust, Natural Cycles, Ovia, Headspace, Blinkist or any other brand. In
  particular:
  - no plain pink circle on white;
  - no red circle clusters;
  - no moon with stars;
  - no drop as the main shape.
- No medical symbols, no uterus, no calendar grid, no letters except in
  concepts 3 and 6.
- App icon:
  - the mark sits inside the central ~62 % of the 1024 square;
  - the icon is optically centred, opaque, with no transparency and no
    rounded corners (iOS masks it).
- The mark must still work in solid black on white (silhouette test).

## Check sheet (then stop)

Make `codex-task/logo_v2/_sheet.png` with one row per concept:

1. The app icon at 1024, 180, 60 and 29 px, with the iOS rounded-square mask
   (radius ≈ 22.37 %), on white and on black.
2. The black silhouette on white at 60 px.
3. The lockup (or the wordmark).
4. A fake App Store row: our icon at 60 px next to three plain pink and red
   rounded squares (no real logos).
5. One honest line:
   - readable at 29 px?
   - distinct?
   - looks like any known brand? If so, drop it.

Then **stop and wait for the owner to pick**.

## After the owner picks (not before)

1. Polish the chosen SVG: check the geometry, use whole numbers where
   possible, centre it optically.
2. Export `assets/icon/app_icon.png`: 1024, opaque, no alpha. Check it with
   `sips -g hasAlpha`, which must print `no`. Keep the old icon as
   `assets/icon/app_icon_lotus_v1.png`.
3. Export `assets/icon/app_icon_foreground.png` (the mark alone, transparent,
   inside the central 66 %) for Android adaptive icons.
4. Save the final SVGs in `assets/brand/` (`petaly_mark.svg`,
   `petaly_lockup.svg`, `petaly_wordmark.svg`).
5. Run `dart run flutter_launcher_icons`, then `fvm flutter analyze` and
   `fvm flutter test`.
6. Do not commit.
