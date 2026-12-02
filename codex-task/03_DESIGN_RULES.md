# LUMA design rules (short version)

Full reference: `design/DESIGN.md` sections 13–20. The owner's mockup
`design/reference_onboarding_v5.png` is the source of truth for the look.
The owner cares about design above everything: every screen must look
premium, iOS-native, warm, and never like a default Flutter app.

## Look

- Background: `BlushBackground()` (blush gradient with soft blobs). Pages
  sit on it; no plain white scaffolds.
- Surfaces: frosted cards `lumaFrost(radius: 20–24)` (white ~70% with a
  hairline). Sections group rows inside one frosted card with thin
  dividers (see `lib/features/settings/presentation/reminders_screen.dart`).
- Colors:
  - wine `#7A2E52` (`AppColors.primary`): primary buttons, selected states
  - title wine `#5A1F3D`, body `#654A5A`
  - rose `#E07A98`: accents, switches, logged period
  - rose soft `#F9DCE5`: chips, icon discs, selected fills
  - lilac `#EDE3F7` / iris `#8E6BB8`: fertile / ovulation
- Type: Plus Jakarta Sans for UI (titles 600–700, wine); Fraunces only for
  the wordmark and a few display numbers. Numbers in cards: Plus Jakarta 700
  with negative letter spacing.
- Icons: Phosphor (regular / fill / bold), inside a 30–34 px rose-soft disc.
  3D art: `LumaEmoji` (Fluent) or the `assets/illustrations` pictures.

## Components (reuse, don't rebuild)

- Buttons: `LumaButton` (wine gradient pill, 58 px), `LumaButton.text`,
  `LumaIconButton` (glass disc), `LumaPressable` (press scale + semantics).
- Choice: `LogChip` (pill, rose check badge), `RefOptionCard`,
  `RefChoiceTile`, `RefConsentRow`.
- Switch: `g.GlassSwitch(activeColor: #E07A98)`. Sheets: `g.showGlassSheet`.
  iOS wheels: `CupertinoPicker` / `CupertinoDatePicker` in a glass sheet.
- Segmented control: white thumb on rose-soft track (calendar and units
  picker have one; extract to `design_system` if you need it a third time).
- Navigation: `CupertinoPageRoute` (swipe back).

## Motion

- Every animation ends on its own (`repeat(count:)`, no infinite loops) and
  respects reduce motion (`MediaQuery.disableAnimationsOf`).
- Entrances: `StaggerIn`; selections: easeOutBack scale 0.94 → 1 with
  `HapticFeedback.selectionClick()`; value changes: AnimatedSwitcher
  fade + scale; layout changes: AnimatedSize 220–260 ms easeOutCubic.

## Languages (7, incl. Arabic RTL)

- No hard-coded user-facing text: add keys to `lib/l10n/parts/<area>.json`
  in all 7 languages, use `context.l10n.key`. Rules: `lib/l10n/GLOSSARY.md`.
- Check every new screen in **fr, de and ar** (long words, RTL). Use
  `EdgeInsetsDirectional` / `AlignmentDirectional`. Phosphor icons mirror
  themselves: never swap carets by hand.

## Content and accessibility

- Plain, warm, short sentences. Health copy is education only; estimates say
  "estimate"; never "contraception" claims.
- Every screen handles loading, error and empty states in plain words.
- Never use colour alone to mean something (shapes, words, icons too).
- Touch targets ≥ 40 px; every icon button has a semantic label.

## Visual check (do this for every UI change)

1. Copy `.claude/skills/luma-visual-qa/templates/shots_test.dart.tmpl` to
   `test/zz_shots_tmp_test.dart`, fill `__OUT__` (an output folder outside
   the repo) and `__PHOSPHOR__`
   (`~/.pub-cache/hosted/pub.dev/phosphor_icons-3.0.1/lib/fonts`), write
   the steps (`tap('Label')`, `shot('name')`), run it with flutter test.
2. Look at the PNGs (contact sheet script:
   `.claude/skills/luma-visual-qa/scripts/contact_sheet.swift`, macOS only).
3. Fix what looks off, render again, then **delete** the temporary test.

Lessons: settle with 250 ms pumps before a shot; a focused TextField under
GlassHost never lets `pumpAndSettle` finish (submit with
`testTextInput.receiveAction`); lists are lazy, so scroll before finding.
