---
name: luma-visual-qa
description: Use before reporting any UI change in LUMA, when comparing a screen to a reference image or mockup, or when the user says "check how it looks", "pixel perfect", "does it match the design", "visual regression" or "screenshot". Renders Flutter screens with the real fonts, icons and emoji art into PNGs, builds contact sheets to review many screens at once, and captures the running iOS simulator.
---

# LUMA visual QA

Never report a UI change as done without looking at it. Three tools, cheapest first.

## 1. Render screens in a widget test (fast, deterministic)

Plain `flutter test` draws text in the Ahem box font and has no icon fonts. This skill loads the real ones, so the PNG looks like the device.

1. Copy `templates/shots_test.dart.tmpl` to `test/zz_shots_tmp_test.dart`. Never commit it. Delete it afterwards.
2. Replace `__OUT__` with an output folder in the session scratchpad. Replace `__PHOSPHOR__` with the Phosphor fonts dir: `$HOME/.pub-cache/hosted/pub.dev/phosphor_icons-3.0.1/lib/fonts`.
3. Edit the `steps` section to navigate. Use `tap('Label')` and `shot('name')`.
4. Run it with the project's Flutter (3.47.5 via fvm):
   `~/fvm/versions/3.47.5/bin/flutter test test/zz_shots_tmp_test.dart`

Gotchas learned the hard way:
- **Pump in small steps.** Call `settle()` (12 × 250 ms) before each shot. A single long `pump(Duration)` captures the *first* frame of every implicit animation, so selections look unapplied and switchers look stuck.
- **Precache images** (`precacheImage` inside `tester.runAsync`) before a shot, or the emoji art is blank.
- Liquid Glass (g1455 shaders) may not render in tests. Judge glass on the simulator (step 3).
- To catch an animation mid-flight, pump in 50 ms steps and shoot at the moment you want.

## 2. Review many screens at once

`swift .claude/skills/luma-visual-qa/scripts/contact_sheet.swift <png_dir> <out_dir>`

This builds 4×2 contact sheets, with each tile labelled by its file name, as JPGs. Read the sheets instead of each PNG. It saves a lot of context.

## 3. The real device look (glass, shaders, haptics)

- Run: `~/fvm/versions/3.47.5/bin/flutter run -d <simulator id>`. Get the id from `xcrun simctl list devices booted`. Run it in the background and wait for the "Dart VM Service" line.
- Screenshot: `xcrun simctl io <id> screenshot out.png`, then `sips -Z 900 out.png` before reading it.

## Comparing with a reference (pixel-perfect pass)

Put the reference image and your render side by side and check, in this order:
1. Layout: element order, alignment (centred or left), top and bottom anchors.
2. Size: title size and weight, button height, card radius, icon size, and the space between blocks (match DESIGN.md tokens, not guesses).
3. Colour: background, primary, text tints. Take tokens from `lib/core/theme/app_theme.dart`.
4. Detail: shadows, rims, dividers, the dots or progress indicator.

List the differences, fix the biggest first, re-render, and repeat. Say plainly what still differs and why (for example, an illustration that needs OpenArt).
