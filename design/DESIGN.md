> **Naming (2026-12-03):** the app is now called **Petaly** (bundle id `com.petaly.cycle.tracker`). "LUMA" in this document is the former working name; code identifiers keep the `Luma` prefix.

# LUMA: design system

Source of truth for every screen. Tokens live in `lib/theme/app_theme.dart`. If a value is not in that file, don't make one up. Ask the designer first.
Product rules (scope, AI safety, privacy) live in `design/BRIEF.md`. This file covers only how the app looks, moves and talks.

---

## 1. Subject

- **World.** Pressed flowers and a paper diary, not a hospital chart. A cycle is a slow loop that comes back around, like a flower opening and closing. The visual language uses petals, soft botanical tints (rose hip, apricot, lilac, sage) and handwritten-diary calm. No lab blue, no clinical icons.
- **Audience.** Women aged about 18 to 40 who want to know what's coming ("when is my period, why do I feel like this") without a medical tone and without being treated like a child.
- **The one job.** Open the app and know where you are in your cycle within 2 seconds, then log how today feels in 3 taps.
- **Tone.** Warm, calm, adult. Predictions are always estimates, and the visuals must never look more certain than the data is.

---

## 2. Color

### Core palette ("pressed flowers", decided with the user 2026-12-01)

This replaces the white + hot-pink look that drifted toward Flo. LUMA needs its own identity, both for the brand and to avoid App Store guideline 4.3 ("copycat"). It is warm cream with berry-rose for actions and iris/lavender for the AI.

| Token | Hex | Role |
|---|---|---|
| `cream` | #FFF8F3 | App background (scaffold), native launch screen |
| `peach` | #F9DCD8 | Tonal surface: secondary button fill, selected nav pill, user chat bubble, highlighted card |
| `blush` | #F5B8B5 | Predicted period (calendar, ring), soft illustration fills |
| `coral` / `primary` | #B4485F "Berry-rose" | **Primary action fill** (primary button, progress, selected borders). White label 5.2:1. Not for small text. The token keeps the name `coral` in code. |
| `primarySoft` | #FBE9EC | Fill of a selected choice tile (with a 1.5px berry border) |
| `lavender` | #A987B8 | Secondary graphics: AI assistant mark, chart lines, focus accents. Never used for text. |
| `plum` | #2E2530 | Main text and icons |

### Derived tokens (added for contrast and states)

| Token | Hex | Role | Why it exists |
|---|---|---|---|
| `plumInk` | #2E2530 | Text on `coral` and `lavender` fills | Deep Plum on Coral is only 4.4:1. Plum Ink reaches 6.3:1. |
| `plumMuted` | #7A6B78 | Secondary text (dates, hints, captions) | 4.7:1 on cream, 5.0:1 on white. **Don't use it on peach** (3.9:1). |
| `plumSoft` | #5E505C | Secondary text **on glass, on the wash, on peach or hairline fills** (disabled labels, time chips) | `plumMuted` drops to 3.3-4.2:1 there. Plum Soft is 4.9:1 on the worst glass, 5.6:1 on the strongest wash colour, 5.7:1 on hairline. Added 2026-11-28. |
| `iris` | #6E4F80 | Links, text buttons, focus rings, switch-on track, ovulation fill | Lavender fails as text (2.9:1). Iris is 6.5:1 on cream. |
| `surface` | #FFFFFF | Cards, sheets, dialogs, nav bar | |
| `hairline` | #EADCD6 | Card borders, dividers | Decorative only |
| `outline` | #B9A6AE | Input borders, unselected chip borders | |
| `success` | #3F6B4E (Moss) | "Saved", positive confirmations | 5.8:1 on cream |
| `error` | #A63A3A (Clay red) | Errors and destructive actions | 6.1:1 on cream. Clearly different from period Rosehip. |

### Phase colors

Each phase has a **fill** and a fixed **on-fill text color**. All pairs pass WCAG AA (4.5:1) for 15px day numbers.

| Phase | Token | Fill | Text on fill | Contrast |
|---|---|---|---|---|
| Menstruation (logged) | `phaseMenstruation` "Rosehip" | #B4485F | white | 5.2:1 |
| Predicted period | `phasePredicted` "Blush" | #F5B8B5 | plum | 6.1:1 |
| Follicular | `phaseFollicular` "Apricot" | #F6C9A0 | plum | 6.7:1 |
| Fertile window (estimate) | `phaseFertile` "Lilac" | #D9C6E3 | plum | 6.4:1 |
| Ovulation (estimate) | `phaseOvulation` "Iris" | #6E4F80 | white | 6.8:1 |
| Luteal | `phaseLuteal` "Sage" | #C9D8C5 | plum | 6.9:1 |

Rules:
- Logged period and ovulation estimate are the two **strong** fills (white text). Everything else is a pastel with plum text. This gives the calendar a clear order: what happened, then the peak estimate, then background phases.
- Never show information by color alone. Logged period is a solid circle. Predicted period is a dashed Rosehip outline on a Blush tint. Fertile days are a Lilac tint. The ovulation estimate is a solid Iris circle with a small petal mark. Every view with phase colors has a text legend.
- Pastel petals on cream are below 3:1, so the ring is never the only carrier of information. The same facts always appear as text next to it.

---

## 3. Type

Fonts are referenced by family name ('Manrope', 'Inter') in `AppText`; the TTF files are bundled as assets (section 10), no `google_fonts` package. Headings use **Manrope**: rounded terminals, friendly without looking childish, and good tabular numerals. Body and UI text use **Inter** for small-size legibility (the brief requires it). Inter never appears in headings, so the pair reads as two voices.

| Token | Font | Size / line | Weight | Use |
|---|---|---|---|---|
| `display` | Manrope | 56 / 60 | 700, tabular, -1.0 tracking | Cycle day number in the ring |
| `headline` | Manrope | 28 / 34 | 700, -0.4 | Screen titles, onboarding questions |
| `title` | Manrope | 22 / 28 | 700, -0.2 | Home status line ("Period in 6 days"), sheet titles |
| `titleSmall` | Manrope | 17 / 22 | 600 | Card titles, section headers |
| `stat` | Manrope | 32 / 36 | 700, tabular | Insights numbers (29 days) |
| `body` | Inter | 16 / 24 | 400 | Paragraphs, chat |
| `bodySmall` | Inter | 14 / 20 | 400 | Hints, secondary lines (plumMuted) |
| `label` | Inter | 16 / 20 | 600 | Buttons |
| `labelSmall` | Inter | 14 / 18 | 500 | Chips, list trailing values |
| `caption` | Inter | 12 / 16 | 500 | Nav labels, legend, disclaimers |

- Sentence case everywhere. No ALL-CAPS labels or eyebrows.
- All numbers that change (day counts, dates in stats, cycle lengths) use tabular figures so they don't jitter.
- Release builds bundle the font files (see the dependencies note at the end) so text never waits on the network.

---

## 4. Shape

### Spacing (`AppSpacing`)
`xs 4 · sm 8 · md 12 · lg 16 · xl 24 · xxl 32 · xxxl 48`. Screen side padding = `screen` 20. Space between sections = 32. Space inside a card = 20.

### Radius changes with hierarchy (`AppRadii`)

| Token | Value | Used for |
|---|---|---|
| `sheet` | 32 | Bottom sheets (top corners), onboarding question panel |
| `card` | 24 | Top-level cards on a screen |
| `popover` | 20 | Glass popovers (floating, smaller than a sheet) |
| `tile` | 16 | Elements nested inside a card (stat tiles, chat bubbles, notification preview) |
| `button` | 16 | Primary and secondary buttons (per the brief) |
| `input` | 14 | Text fields, note box |
| `tag` | 8 | Small badges ("Estimate") |
| `pill` | 999 | Chips, nav indicator, segmented controls |

Rule: an element inside another uses the next smaller radius. A 24 card holds 16 tiles, never 24 inside 24.

### Elevation, shadow and glass (changed 2026-11-28, see section 9)
- Content cards on the page have **no shadow**. They are flat white with a 1px `hairline` border. They stay opaque so numbers and legends are always readable.
- Elements that **float above content** are **glass** (section 4.1) and get the one shadow, `AppShadows.float` (plum-tinted, 8% opacity, blur 24, y 8): the bottom nav pill, the Today dock, bottom sheets, popovers and the reminder time picker. Glass + shadow both mean "this sits on top".
- Gradients: allowed in exactly one place, the static background wash (section 4.1) that the glass blurs. Nowhere else: not on buttons, cards, the ring or charts.

### 4.1 Glass system

**Rule: glass only on layers that float over content. Never on a card in the page flow, never on a full screen, never two glass layers stacked on each other** (the Today dock and the nav pill are separate pills with a gap, not overlapping).

| Tier | Used for | Blur sigma | Fill | Radius |
|---|---|---|---|---|
| `bar` | Nav pill, Today dock, popovers | 20 | white 72% (`#B8FFFFFF`) | pill (999); popover 20 |
| `panel` | Bottom sheets (day sheet), reminder time picker | 28 | white 88% (`#E0FFFFFF`) | 32 top corners |

Shared tokens (`AppGlass` in app_theme.dart):
- **Outer edge:** 1px plum 8% (`#14493D48`). On a light screen a white glass edge disappears, so the edge is dark and faint.
- **Inner highlight:** 1px white 65% (`#A6FFFFFF`) just inside the edge, the "light on the rim" that makes it read as glass.
- **Shadow:** `AppShadows.float` (plum 8%, blur 24, y 8).
- **Selected item inside glass:** solid `peach` pill (not transparent), so selection never depends on the blur behind it.
- **Text on glass:** `plum` for primary, **`plumSoft` (#5E505C) for secondary. Never `plumMuted` on glass or on the wash.** Icons plum.

Contrast, checked (WCAG 2.x) over the worst case, a fully saturated Iris `#6E4F80` cell directly behind the glass (the darkest thing the calendar can put under the nav pill):

| Text | On `bar` over Iris | On `panel` over Iris | On `bar` over plain white |
|---|---|---|---|
| `plum` #493D48 | 6.7:1 | 9.0:1 | 9.3:1 |
| `plumSoft` #5E505C | 4.9:1 | 6.4:1 | 6.8:1 |
| `plumMuted` #7A6B78 | 3.3:1 (fails) | 4.2:1 (fails) | 5.0:1 |

Both tiers keep plum and plumSoft at 4.5:1 or better. The sheet barrier (plum 28%) darkens the backdrop a little more; the numbers above still hold within 0.3.

**The wash (what the glass blurs).** `GlassWash`: cream base plus three static radial blobs, painted once and cached, never animated.
1. Top right, 440px: the phase pastel (`washTint(phase)`: Blush on period or unknown, Apricot follicular, Lilac fertile/ovulation, Sage luteal), peak alpha 0.55.
2. Left middle, 400px: Lilac, peak alpha 0.45.
3. Bottom right, 440px: Apricot, peak alpha 0.40.
It sits behind every tab root (3 today, 5 planned; one wash in the Shell, so the nav pill always has something to blur). Pushed screens (Settings, Reminders) and onboarding use plain cream. Text printed straight on the wash (greeting, status line, date) uses `plumSoft`: worst case 5.6:1 on the strongest blob. The wash is why gradients are allowed here: without colour behind it, glass is just a white bar. It follows the phase so it carries a little meaning instead of being decoration, and it is pastel only, so it never looks more certain than the estimate.

**Fallback (one rule, three triggers).** Glass is replaced by a solid layer (`solidBar` white, `solidPanel` #FFFBF8, 1px `hairline` edge, same shadow, no BackdropFilter) when:
1. `MediaQuery.highContrast` is true (iOS Increase Contrast, Android high-contrast text). In high contrast the edge becomes `outline` (#B9A6AE).
2. The user turns on **Reduce transparency** in Settings (a switch we add, carried by `GlassScope`). Flutter does not expose iOS "Reduce Transparency" directly, so this switch is the honest fix. It is also the escape hatch for slow Android phones.
3. Optional later: auto-switch when frame times are slow on a device. Not in v1.

The wash stays in every case (it is only colour). Only the blur and the translucency go away. The solid fallback has the same size, radius and layout, so no screen needs a second layout.

**Flutter implementation notes** (all inside `GlassSurface` in app_theme.dart, so screens never write a BackdropFilter):
- Order: `RepaintBoundary` > `DecoratedBox` (shadow) > `ClipRRect` > `BackdropFilter(ImageFilter.blur)` > `Container` (fill + edge). The ClipRRect is required, otherwise the blur covers the whole screen.
- The Container with the fill goes **inside** the BackdropFilter. A blur with no translucent fill looks like fog.
- Keep blurred areas small: nav pill about 350x64, dock about 350x52, sheet only as tall as its content. Cost grows with area and sigma; on Android a full-screen BackdropFilter over a scrolling list drops frames. Never blur a whole screen or a list item.
- Use at most 2 BackdropFilters on screen at once (nav + dock), 3 while a sheet is open (the sheet replaces the dock's visibility under the barrier, so it is still 2 in practice).
- Wrap the wash in `RepaintBoundary` (it does not change while scrolling) and give scrollables `AppDims.bottomReserve(context, dock: true)` bottom padding so the last card clears the floating chrome.
- Shadows in Flutter also paint under translucent fills (no inner clip), which tints the glass about 2-3% greyer. Accepted at 8% plum. If it ever shows, switch to a `ClipPath` with an even-odd hole; not needed now.
- Chrome/web: BackdropFilter works with CanvasKit, so `flutter run -d chrome` shows the real glass. Test the fallback by setting `highContrast` in Chrome DevTools or via the Settings switch.
- Light theme only. No dark mode yet.

### Icons
Update 2026-11-30: use the regular weight from Phosphor Icons for app-authored UI icons, with existing sizing and semantic labels. `phosphor_icons` is used because the installed Flutter SDK requires the compatible package. System-provided control icons may remain platform defaults.
Rounded Material icons (`Icons.*_rounded` / `*_outlined`), 24px, `plum`. No emoji anywhere: no mood faces, no 👋. Mood and symptoms use words on chips.

---

## 5. Components

**Card (`LumaCard`).** White, radius 24, hairline border, padding 20, no shadow. Highlighted variant (today's insight only): `peach` fill, no border. At most one highlighted card per screen.

**Primary button.** `coral` fill, `plumInk` label (Inter 16/600), height 56, radius 16, full width. Pressed: overlay plumInk 8%. Disabled: `hairline` fill, `plumSoft` label (plumMuted on hairline is only 3.8:1). Loading: label swapped for an 18px plumInk spinner, width kept. One per screen.

**Secondary button.** Tonal: `peach` fill, `plum` label, height 56, radius 16, no border.

**Text button.** `iris` label, no fill. Used for "Skip", "Edit", "See all".

**Destructive button.** `error` label on white with a 1.5px `error` border. Only in Profile and confirm dialogs.

Flutter mapping: primary = `FilledButton`. Secondary = `OutlinedButton`, which the theme styles as tonal peach. Text = `TextButton`. Destructive = `OutlinedButton(style: AppButtonStyles.destructive)`. Don't use `FilledButton.tonal`, because it inherits the coral theme.

**Chip (log choices).** Pill, height 40, horizontal padding 16. Unselected: white, 1px `outline`, plum label. Selected: `lilac` fill, 1.5px `iris` border, plum label, leading check icon. Multi-select for symptoms, single-select for mood, flow and energy. Flow chips also show 1 to 4 small drops before the label, so the levels don't rely on color.

**Petal ring (`PetalRing`).** The signature visual. See section 6.

**Phase badge.** Pill, phase fill, phase on-fill text, caption type: "Luteal phase". Predictions carry a small `tag`-radius "Estimate" badge (white, hairline border, plumMuted caption).

**Bottom nav (glass, `bar` tier).** A floating pill, not a full-width bar: 20 from each side, 12 above the safe area, height 64, radius 999, `GlassSurface`. Indicator: solid `peach` pill (48 high) behind the active tab. Icons plum (outlined when inactive, filled when active). Labels: caption in `plumSoft`, active label in plum; always visible. Scrolling content passes under it; scrollables reserve `AppDims.bottomReserve(context)`.
Tabs today: **Today · Calendar · Insights** (what the app has). Planned: **Today · Calendar · Log · Ask · Profile** (brief: Home, Calendar, Log, AI, Profile). "Today" and "Ask" say what you do there. "AI" names the technology, not the action.

**Today dock (glass, `bar` tier).** Today only. A pill 52 high, 8 above the nav pill, same side margins. Left: the words "Log how today feels" (label, plum). Right: a 40px round coral button with a plumInk plus icon. The whole pill opens the day sheet for today. It replaces the old outlined "Log symptoms & mood" button, so Today gains no element.

**Bottom sheet (glass, `panel` tier).** Top radius 32, drag handle 36x4 in `outline`, `GlassSurface` with `floatShadow`, barrier plum 28%. Content padding 20. The sheet is only as tall as its content (keeps the blurred area small). Fallback: solid #FFFBF8.

**Time chip.** Pill, height 36, horizontal padding 14, `peach` fill, plum tabular label ("9:00 AM"). When its row is off: `hairline` fill, `plumSoft` label. Tapping opens the time picker (8.8).

**Week cell.** Today's week strip. Tall pill 44x64, radius 999. Weekday letter (caption) over the date number (`calendarDay`), phase style from section 2 as the fill (same solid/dashed/tint rules as the Calendar), today = 2px plum ring, logged = 4px dot under the number. Selected is not a separate state: tapping opens the day sheet.

**Snackbar.** Floating, `plum` background, `cream` text, radius 14. Copy says what happened: "Saved for Tue 12 Nov."

**States (every screen):**
- *Loading.* Local data is fast, so no spinner under 300ms. After that, show the layout with `peach` placeholder blocks (static, no shimmer). Network (AI only): three lavender dots that pulse at 1.2s. That's the only looping animation in the app.
- *Empty.* One line explaining what's missing plus one button that fixes it. No illustration bigger than 96px.
- *Error.* What went wrong, what to do, one "Try again" button. Text in `plum`, a 20px `error` icon. Never a full red screen.

---

## 6. Signature moment: the petal ring blooms

**The cycle is drawn as a ring of petals, one per day. When you open Today, the petals open one by one up to today's petal, which lifts out with a light haptic.**

Geometry (`PetalRing`, CustomPainter, Home size 280x280):
- Petal count = the user's average cycle length (clamped 21 to 45). Day 1 sits at 12 o'clock and the petals run clockwise.
- Each petal is a teardrop path from inner radius 0.58R to outer radius 0.92R, 2px gap between petals.
- **Past days:** solid phase fill. Logged period days use Rosehip.
- **Future days:** phase fill at 40% opacity, so the future looks fainter and less certain. Predicted period petals use Blush with a dashed Rosehip outline.
- **Today:** reaches out to 1.0R, full phase fill, 2px `plum` outline.
- **Centre:** "Day" (bodySmall, plumMuted), the number (`display`, plum), then the phase name (titleSmall).
- Days with a saved log get a 3px plum dot at the petal's inner tip. The ring doubles as a log history.
- The ring sits on a flat white `surface` disc (diameter 296, 1px `hairline`), so the pastel wash never muddies the petals. Until `PetalRing` exists, the current arc ring gets the same disc.

Motion (the only orchestrated animation in the app):
1. Plays on the first Today view of each calendar day, after "Log period start", and at the end of onboarding (the user's own ring is revealed).
2. Future petals appear at once in their faint state.
3. Past petals scale from 0 to 1 from their inner tip, clockwise, staggered 18ms, each 240ms easeOutCubic. Total length is capped at 900ms (the stagger shrinks for long cycles).
4. Today's petal then grows to 1.0R (220ms, easeOutBack) and fires `HapticFeedback.lightImpact()`. After "Log period start", fire `HapticFeedback.mediumImpact()` instead.
5. If `MediaQuery.disableAnimations` is true, draw the final state and still fire the haptic.

It's built in code, not Rive or Lottie, because the petals must match the user's real data (cycle length, logged days, phases), which a pre-made file can't do. Nothing else in the app has entrance animations except the launch bloom (8.0), which uses the same petal language. Screens appear without fade or slide-in, and state changes use 150ms crossfades.

---

## 6b. iOS feel on every platform (added 2026-12-01)

The user asked for an iOS-native feel everywhere, Android included. These rules live in the theme and the shared components, so screens never set them:
- **No ink ripples.** `splashFactory: NoSplash`. Pressed feedback is `LumaPressable`: scale to 0.97 and opacity 0.85 over 120ms, back on release.
- **Pages** slide in from the right with swipe-back (`CupertinoPageTransitionsBuilder` on all platforms).
- **Scrolling** bounces (`LumaScrollBehavior`: `BouncingScrollPhysics`), mouse drag allowed on web.
- **Continuous corners.** Buttons, glass and new cards use `RoundedSuperellipseBorder` / `ClipRSuperellipse` (Apple's squircle), same radius tokens.
- **Spinners** are `CupertinoActivityIndicator`, never the Material circle.
- **Buttons** are `LumaButton` (primary / secondary / text), built on `LumaPressable`. New screens use it instead of `FilledButton`; old screens move over when they are redone.
- **Icons:** Phosphor regular, 24px, plum (see Icons). No Material icons in new code.
- Shared design-system code lives in `lib/core/design_system/`; features live in `lib/features/<name>/presentation/`.

---

## 7. Copy voice

- Plain, second person, short. "Your period may start in 6 days," not "Get ready, queen!"
- Every prediction says it's an estimate: "Estimated," "may," "likely." Never "You are ovulating."
- Buttons name the action: "Log period start", "Save today", "Ask a question", "Export my data". Never "Continue", "Get started" or "Submit".
- Errors: what happened + what to do. "Couldn't save. Your phone may be out of storage. Free some space and try again."
- Fertility estimates always come with: "Not a method of contraception."
- No emoji in UI copy.

---

## 8. Screens

Shared layout: cream scaffold (tab roots draw the `GlassWash` on top of it, see 4.1), side padding 20, no default AppBar on tab roots, bottom padding `AppDims.bottomReserve` so content clears the floating glass nav. The title is a `headline` in the scroll content, top padding 16. Pushed screens use the themed AppBar (cream, left title, rounded back icon).

### 8.0 Launch (splash), added 2026-12-01

Pattern borrowed from the team's nodo app (the native screen is blank and the animated logo plays in Flutter while startup runs). The mark and the motion are LUMA's.

- **Native launch screen:** a plain `cream` colour, no image (Android 12 gets a transparent icon). The Flutter overlay starts on the same colour, so there is no jump.
- **Overlay** (`LaunchGate`): `GlassWash` fades in behind a centred **LUMA mark**: six teardrop petals drawn in code (`LumaMark`), with peach, coral and blush petals and one lavender petal that lifts with a soft shadow. Under it is the wordmark "LUMA" (Manrope 700, 32, tracking 6) and the tagline "Your cycle, explained." (bodySmall, plumSoft).
- **Motion, 1.7s total:**
  - The wash fades in over 0–700ms.
  - The mark turns from -40° to 0° over 0–1000ms, easeOutCubic.
  - The petals grow from the centre one by one: 90ms apart, 420ms each, easeOutBack.
  - The lavender petal lifts over 950–1250ms.
  - The wordmark fades and rises 14px over 700–1250ms while its tracking settles from 14 to 6.
  - The tagline fades in over 900–1450ms.
- **Hand-off:** local data loads while the bloom plays. When both are done, the app is already built underneath and the overlay fades out over 450ms.
- **Reduce motion:** draw the final frame and hand off as soon as data is loaded.
- **Error** (data could not be read, or startup took over 15s): a glass `panel` card under the mark says "Couldn't open LUMA" / "Your entries are still saved on this phone. Try again, and if it keeps happening, restart your phone." with the primary button "Try again".
- The mark colours are illustration colours, private to `LumaMark`: peach #F7C3B6, lavender #B89AD6, coral #EE9B93, light blush #F6BDB4, deep rose #E07F84 and coral #F0A097.

### 8.0.1 Launch v2: Petaly mark on cream (2026-12-10, replaces the motion and colours above)

The mark is now the app icon's: one tilted petal and a dot (`LumaMark`, drawn from `assets/brand/petaly_mark.svg`). A wine background was tried first; the owner found it too heavy and chose a light one.

- **Background:**
  - The native launch screen and the overlay are cream `#FFF7F9` (`SplashBloom.background`, `flutter_native_splash`), so there is no jump.
  - A blush `#F9DCE6` radial glow breathes in behind the mark.
  - The status bar icons are dark.
- **Motion, 1.7 s:**
  - The glow fades in over 0–900 ms.
  - The petal grows from its base over 120–820 ms (easeOutBack) while it turns from -28° to 0° (easeOutCubic, 120–900 ms).
  - The dot fades in over 640–900 ms and drops one dot-diameter onto its place with bounceOut (640–1180 ms).
  - "Petaly" (Newsreader Medium 40, wine) fades and rises 14 px over 880–1350 ms while its tracking settles.
  - The tagline (bodySmall, wine at 60 %) fades in over 1080–1550 ms.
- **Colours:** the mark is a wine `#5A1F3D` petal with a deep rose `#E07A98` dot. `LumaMark.onWine` (rose on wine) is kept for dark surfaces.
- Hand-off, reduce motion and the error card are unchanged.

### 8.1 Onboarding (rebuilt 2026-12-01, `lib/features/onboarding/`)

Decided with the user on 2026-12-01. It follows Flo's structure (goal first, then dates, first log, then a personal result) with LUMA's own look, words and art. It leaves out the things that risk App Store review or trust: fake-urgency offers, "#1 app" claims, testimonials without a source, ad tracking, and community features.

**Layout.** Plain cream. Top row: a 44px round back button, a 6px progress bar in berry, and "Skip" (iris text) on optional steps. Then a `headline` question and a `bodySmall` hint, which rise in (`StaggerIn`, 70ms apart). The answers rise in after them. The primary `LumaButton` is pinned at the bottom, with an optional text button under it. A new page slides in 8% from the side it came from and fades (380ms). Android back goes to the previous step. Nothing is saved until "Open Today".

| Step | Headline | Input | Button / notes |
|---|---|---|---|
| Welcome | "Know where you are in your cycle" | A sample `PetalRing` (day 12 of 28) blooms on the `GlassWash`. Two glass notes float beside it ("Period in ~16 days", "Energy often rises now") for 3 slow rounds, then rest. "Sample shown." | "Set up my cycle" |
| Privacy | "Your data, your phone" | Shield badge. Three rows: stored on this phone; nothing shared unless you ask the assistant (we ask first); delete everything in Settings. A required check tile: "I understand. Predictions are estimates, not medical advice or a method of contraception." | "I agree", disabled until checked |
| Name | "What should we call you?" | Text field (Manrope title size). Optional. | "Next" / Skip |
| Goal | "What brings you to LUMA?" | 2x2 cards with duotone badges: Track my cycle · Understand my body (stored as `Understand my energy`) · Trying to conceive · Follow my pregnancy. | "Next", disabled until one is picked |
| Trying only | "How do you feel about trying?" / "When would you like to conceive?" / "How long have you been trying?" | Choice tiles | All optional |
| Pregnancy only | "When is your due date?" | `LumaMonthCalendar`, today-35 to today+310 | Optional |
| Regularity | "Is your cycle regular?" | Regular / Irregular / No periods right now, each with a sub-line | "No periods right now" skips the date steps |
| Last period | "When did your last period start?" | `LumaMonthCalendar`, past year. Picking a day also tints the next days blush, previewing the period ("We drew a 5-day period…"). | "Next" + "I don't remember" |
| Period length | "How many days does your period last?" | `LumaNumberWheel` 2–10 | "Next" |
| Cycle length | "How long is your cycle, usually?" | `LumaNumberWheel` 21–45 | "Next" + "I'm not sure" (sets 28) |
| Feel | "{Name}, how do you feel today?" | 3-column grid of symptom cards (duotone badges), multi-select, plus "I feel good today" | "Next" / Skip. The picks become today's log |
| Ready | "Building your cycle" for 1.9s: the mark turns, and 3 lines tick with a selection haptic. Then the user's real `PetalRing` blooms with a summary card ("Next period (estimate)", "Fertile window (estimate)") and the caption "Estimates only. Not a method of contraception." With no date or an irregular cycle: "Let's learn your rhythm". Pregnancy: "Your journal is ready". | "Open Today" (spinner while saving; error snackbar "Couldn't save your answers. Try again.") |

Irregular cycles or no date start in "energy mode" (no estimates), as before. Reduce motion: no stagger, no float, no building pause.

**Later steps, not built yet** (each needs a package or service first):
- A soft notification ask (`flutter_local_notifications`).
- The paywall (RevenueCat): dismissible, full price and period, Restore, Privacy and Terms.
- An optional account to save and sync (Supabase). It must offer Sign in with Apple, and never be required to use the app.

### 8.2 Today (Home)

Reference review, 2026-11-30: [Flo's Today screen](https://mobbin.com/screens/a9b24b05-811b-4a77-9cef-91beb6a51b84) and [calendar](https://mobbin.com/screens/bb8fe7ef-35a5-4235-8313-f266beea2659) were inspected on Mobbin as iOS screenshots. Their useful interaction patterns are an immediately visible cycle estimate, a week overview and quick logging actions. LUMA keeps its own type, phase colours, wording, navigation and illustrations. Put the estimate above the cycle-day disc so the primary answer is visible sooner; use a compact solid peach disc for the cycle day. These choices are LUMA adaptations, not extracted Flo tokens. The reference images do not establish Android layouts or interactions.

Updated direction, 2026-11-30: the user requested closer visual fidelity to the Flo references. The Today week strip now places weekday labels above circular day markers, with a small dot below for logged days. Retain accessible text and the existing cycle data behaviour. The visible screenshots do not establish Flo's underlying algorithms or all application states.

Chrome (glass restyle, 2026-11-28): the Shell draws `GlassWash` behind the page, the glass nav pill floats at the bottom, and the glass dock floats 8 above it. The scroll area reserves `AppDims.bottomReserve(context, dock: true)`.

Top to bottom:
1. Row: greeting `title` "Good morning" / "Good afternoon" / "Good evening" (no name, since we don't collect one) and date in bodySmall, colour `plumSoft` (it sits on the wash) ("Thursday, 28 November"). Right side: a 44px round settings icon button (rounded Material icon, plum) opening Settings, until the Profile tab exists, then the right side is empty. Changed: today the date is `titleMedium` with a stock gear.
2. **Week strip**: 7 week cells (Monday first, the current week), spaced evenly across the width, 16 above the ring. Tap = day sheet for that day (future days: the section 8.3 snackbar). Shows at a glance which days were period / predicted / fertile this week. (Pill-cell pattern borrowed from Bevel; the content and shape rules are ours.)
2b. **Petal ring**, 280px, centred, 24 above and below, on its white disc (section 6).
3. Status line in `title`, centred: "Period may start in 6 days" / "Period may start tomorrow" / "Period expected today" / "Period is 3 days later than estimated" / on period: "Period day 2". Under it in bodySmall plumSoft: the date ("Estimated for Wed 4 Dec") + "Estimate" badge.
4. Primary button, contextual: not on period: "Log period start". On period: "Log period end".
5. **Today's insight**, the highlighted peach card: phase badge + 2 lines. Examples: luteal: "Energy often dips in the days before a period. Earlier nights can help." Follicular: "Many people feel more energy now as estrogen rises." Text button "Ask about this" opens Ask with the question prefilled.
6. **Quick log** = the glass dock (section 5), "Log how today feels". It opens the day sheet, whose first block is the mood chips (Calm, Happy, Low, Irritable, Anxious), then symptom chips. Changed: the quick-log card with chip rows is gone from the page; the same chips live one tap away in the sheet. Saved: snackbar "Saved for today."
7. Row of 2 stat tiles inside one card (radius 16 tiles, one hairline between them, not two separate cards): "Fertile window (est.)" "Nov 29 – Dec 5", "Ovulation (est.)" "Dec 4". Under it in caption: "Estimates only. Not a method of contraception." Today the code shows two separate Cards with a coloured dot and the title "Ovulation" / "Fertile window": add "(est.)".
8. Row link "Cycle history" with a chevron, which opens Insights.

Removed from the current code: the outlined "Log symptoms & mood" button (the dock does it), the `Colors.black54` text, the stock `ListTile` phase card (replaced by the peach highlighted `LumaCard` with a phase badge and `phaseHint`), and the "Chances of getting pregnant are higher" / "Peak fertility today" copy (breaks section 7; use `phase_copy.dart`).

States: **Empty** (no period yet): ring drawn with all petals in `peach` outline, centre "Day –". Status "Add your last period to see your cycle", button "Log period start" (opens the date picker). Insight and stat tiles hidden. **Error** (prefs unreadable): card "Couldn't load your entries. They are still saved on this phone." + "Try again".

### 8.3 Calendar

1. `headline` "Calendar" + right-aligned text button "Today" (jumps to the current month).
2. Month header: Manrope titleSmall "November 2026", rounded chevron buttons. Weekday row in caption plumMuted (M T W T F S S, Monday first).
3. Grid cells 44x44, number `calendarDay` (Inter 15/600), styles as in section 2 (solid / dashed / tint / Iris). Today: 2px plum ring outside whatever fill. Logged day: 4px dot under the number. Future days beyond the prediction: plum at 100%, no fill. Days outside the month: 35% opacity. **The month header, weekday row, grid and legend sit together in ONE flat white `LumaCard`** (changed: they used to sit straight on the background). Reason: the wash is coloured, and the pastel cells (Blush, Lilac) would lose their edge on a Blush or Lilac blob. White behind the cells keeps the phase colours exact.
4. Legend: four rows with a cell sample + caption inside the same card, under a hairline: "Period", "Predicted period", "Fertile window (estimate)", "Ovulation (estimate)".
5. Caption: "Tap a day to edit it. Future days can't be logged yet."

Tapping a past day or today opens the day sheet (glass `panel`, section 5): title "Thursday, 14 November" (`title`). Order: mood chips (when opened from the dock), the switch "Period started this day", flow chips (None, Light, Medium, Heavy: the app stores 0 to 3), symptom chips, note field, then the primary "Save day". Changes from the current sheet: emoji removed from mood chips (words only; `moods` in app_state.dart must drop its emoji values), `SegmentedButton` replaced by chips, stock `SwitchListTile` replaced by the themed switch (iris track), default drag handle replaced by the 36x4 handle on the glass. Tapping a future day shows the snackbar "You can log today or earlier days."
States: no data, legend still shown, caption above the grid: "Log your last period to see predictions." with the text button "Log period start".

### 8.4 Log (today, full)

1. `headline` "Today's log", date in bodySmall plumMuted, and a text button "Change day" (date picker, past only).
2. Sections, each a card with a titleSmall header, in this order: **Flow** (None, Spotting, Light, Medium, Heavy), **Mood** (Calm, Happy, Low, Irritable, Anxious, Sensitive), **Energy** (Low, Steady, High), **Sleep** (stepper "7 h", 0 to 14 in 0.5 steps, `stat` type), **Pain** (Cramps, Headache, Back pain, Breast tenderness), **Skin** (Clear, Oily, Dry, Breakout), **Discharge** (None, Sticky, Creamy, Egg-white, Watery), **Activity** (Rest, Walk, Workout, Yoga), **Notes** (multiline field, placeholder "Anything else about today?").
3. Pinned primary button: "Save today" (for another day: "Save Thu 14 Nov").

States: unsaved changes + back shows a dialog "Leave without saving?" with "Keep editing" / "Discard". Saved: snackbar "Saved for today." Error: snackbar "Couldn't save. Try again."

### 8.5 Ask (AI assistant)

**Consent gate** (first open, and after consent is withdrawn): centred card. Headline "Ask about your cycle". Body: "To answer, LUMA sends your question and, if you allow it, a summary of your recent logs to our AI service. It isn't stored with your name. Answers are general health information, not a diagnosis." Toggle: "Include my cycle summary". Primary "Allow and ask", text button "Not now".

Chat layout:
1. Pushed-style header: `title` "Ask", text button "Clear".
2. Pinned top note (caption, plumMuted, hairline bottom border): "General information only. For pain, heavy bleeding or anything urgent, contact a doctor."
3. Empty chat: bodySmall "Try asking:" + 4 suggestion chips: "Why am I tired before my period?" / "What happens in the luteal phase?" / "Is a 35-day cycle normal?" / "What do my mood logs show?"
4. Messages: user message right-aligned in a `peach` bubble (radius 16, bottom-right 4), plum text. Assistant reply has **no bubble**: plain body text on cream, led by a 16px lavender petal mark. Long answers read like a page, not a chat toy.
5. Input bar (white, float shadow): field "Ask a question" + round coral send button with a plumInk arrow (48px).
6. **Urgent symptoms reply** (decided on the server): a card with `error` 1.5px border, title "This could need care now", the body from the server, and the primary button "Find emergency numbers" (opens the local emergency info). No other card uses a red border.

States: thinking, three pulsing lavender dots in the reply position. Offline: inline "You're offline. Connect to the internet to ask a question." Server error: "Couldn't get an answer. Try again." with a text button "Try again" under the failed message.

### 8.6 Insights (from Today › Cycle history, and Profile)

While Insights is a tab (today): `headline` "Insights" in the scroll content, no AppBar. When it becomes a pushed screen from Today, the AppBar title is "Your cycles". Glass chrome (wash, nav pill) is the same as Today; cards are flat white.
1. Title as described above.
2. **One** stat card with a 2x2 grid of tiles separated by hairlines (changed: four identical separate cards today): "Average cycle" **29** days, "Average period" **5** days, "Cycles logged" **6**, "Regularity" Fairly regular. Value in `stat` (the sentence-length regularity value in `title`), label in bodySmall, tabular.
3. Card "Your cycles" (replaces the "Last cycles" bar chart): one row per cycle, newest first, borrowed from the WHOOP history-row pattern. Row = `titleSmall` "29 days" + bodySmall date range "26 Oct – 23 Nov" on the left, and under them a strip with **one 6px-tall rounded dash per day** (width fills the card, same dash width in every row so a longer cycle is a longer strip). Period days are Rosehip, all other days `hairline`; the current cycle ends in a Blush dashed outline dash for "today". Caption under the card: "Each dash is one day. Dark pink dashes are period days." Fewer than 6 rows show; "See all" text button after 6. The average is stated in the stat card, not drawn as a line. This removes the separate bar chart (same information, one element less).
4. Card "Period length" (only when 2 or more periods have logged flow): a single row, "Your periods last 5 days on average", with the same dash style for the last 3 periods. If measured data is missing, the stat card says "Period length (setting)" as today.
5. Card "Mood and symptoms by phase": rows = top 4 logged items, columns = 4 phases (with phase badges as headers), cells = circles sized by how often each item was logged. Caption under it: "Based on {n} logged days."

States: fewer than 2 cycles: empty card "Log 2 periods to see your cycle length." with "Open calendar". No mood logs: "Log your mood for a few days to see patterns."

### 8.7a Settings (exists today, pushed from the Today header gear)

Pushed screen, plain cream, themed AppBar title "Settings". No glass here except sheets. List-row pattern from 8.7 (row height 56, hairline dividers, trailing value in labelSmall plumSoft, rounded chevron), in grouped flat cards, 16 apart:
1. **Cycle** card: "Default cycle length" with the value in `stat`-sized text on the right ("28 days") and the coral slider under it (21 to 45); then "Period length" the same way (2 to 10). Caption: "Used until you have logged 2 or more cycles. Then your real average is used." Changed: bare sliders with `titleMedium` labels today.
2. **Notifications** card: one row "Reminders" with the trailing value "2 on" / "Off" / "Blocked" (plumSoft) and a chevron, opening 8.8.
3. **Appearance** card: one switch row "Reduce transparency" with sub-line "Turns off the frosted look. Helps on older phones." Drives `GlassScope`. (Also automatic when the phone's high contrast is on.)
4. **Privacy** card: lock icon row "Your data stays on this phone" / "Nothing is uploaded or shared."
5. Separate card with the destructive button "Delete all my data" (`AppButtonStyles.destructive`). Dialog as in 8.7.
6. Footer caption: "LUMA 1.0.0 · Your entries are stored on this device."
Changes versus the code: AppBar and sliders stay, but everything is grouped in cards, text styles come from `AppText`, the delete button uses the destructive style (stock red outline today), and the dialog uses the themed AlertDialog with "Cancel" / "Delete everything" (error colour).

### 8.7 Profile

`headline` "Profile", then grouped cards with list rows (row height 56, hairline dividers, trailing value in labelSmall plumMuted, rounded chevron):
1. **Cycle**: "Cycle length" 28 days · "Period length" 5 days · "Regularity" It varies.
1b. **Notifications**: "Reminders" (opens 8.8) · "Reduce transparency" (switch).
2. **Premium**: placeholder row "LUMA Premium" (hidden until prices are set).
3. **Privacy**: "AI assistant access" (switch, mirrors consent) · "Export my data" (shares a JSON file, snackbar "Export ready.") · "Privacy policy" · "Terms of use".
4. **Danger zone**, no header word, just a separate card: destructive button "Delete all data". Dialog: title "Delete everything?", body "This removes all periods, logs and settings from this phone. It can't be undone.", buttons "Cancel" / "Delete everything" (error colour).
5. Footer caption: "LUMA 1.0.0 · Your entries are stored on this device."

### 8.8 Reminders

**Purpose.** Let her choose which nudges LUMA sends, when, and how much they reveal on a lock screen. **Reached from** Settings › Notifications › "Reminders" (today) and Profile › Notifications (later). Pushed screen, plain cream, themed AppBar title "Reminders". No glass except the time picker sheet. Notifications are local: scheduled on the phone, no server, nothing leaves the device.

**Layout, top to bottom** (side padding 20, 16 between cards):
1. **Permission banner** (only when notifications are not allowed, see states below).
2. **Reminders card**, one flat white `LumaCard`, 4 rows with hairline dividers (the row pattern, time chip + switch in one card, is borrowed from Cal AI's reminders list). Each row, min height 56: left, title (`label`) + sub-line (bodySmall, plumMuted on white); right, **time chip** then **switch**, 12 apart.
   - Row 1 "Period coming soon", sub "Before your estimated start". When on, a second line inside the row shows a single-select group of 3 pill chips: "1 day", "2 days", "3 days" (default 2) with the label "Remind me" in bodySmall before them. Default: ON, 9:00 AM.
   - Row 2 "Period expected today", sub "Plus one check if it's late". Default: ON, 9:00 AM.
   - Row 3 "Daily log", sub "A nudge to log how you feel". Default: OFF, 9:00 PM. (A daily nudge is the easiest one to resent, so it is opt-in.)
   - Row 4 "Fertile window (estimate)", sub "Estimate only. Not a method of contraception." Default: **OFF**, 9:00 AM.
   Turning a row off dims its chip (hairline fill, plumSoft label) and hides row 1's day chips.
3. **Discreet card**, flat white `LumaCard`: row "Discreet notifications" with switch, default **ON**; sub-line "The lock screen shows only “LUMA” and a neutral line. No health words." Below, 12 down: caption "Preview" and a **notification preview tile** (radius 16, cream fill, 1px hairline, padding 12): top line "LUMA" (caption, plumSoft) + "now" right-aligned; then title (label) and body (bodySmall) in the current mode, using the first enabled reminder (row 1 if none are on). Switching the mode crossfades the tile in 150ms. Pattern (a notification preview next to the time) borrowed from stoic.; our tile is flat, not a phone mock-up.
4. Text button "Send a test notification" (only when allowed). Fires in 5 seconds using the current mode and the first enabled reminder's copy. Snackbar: "Test sent. Lock your phone to see it."
5. Caption (plumMuted): "Reminders are scheduled on this phone. Dates move when you log a period. Estimates only."

**Time picker (glass `panel` sheet).** Opens from any time chip. Drag handle, title "Remind me at" (`title`), two wheels (hours, minutes) 192 high, 12 or 24 hour to match the phone. The centre row sits on a solid `peach` band (radius 16); centre text `title` in plum, other rows plumSoft (they are on glass). Each wheel tick: `HapticFeedback.selectionClick()`. Primary "Save time", text button "Cancel". After save: snackbar "Reminder set for 9:00 AM." Fallback: solid panel.

**Permission states** (checked on open and on every app resume):

| State | What shows |
|---|---|
| Checking (over 300ms) | A static `peach` block, 72 high, where the banner goes. Rows in the disabled look. |
| Not asked yet | Banner = the screen's one highlighted `peach` card: title "Allow notifications to get reminders", body "LUMA sends reminders from this phone. Nothing leaves it.", primary button "Allow notifications" (opens the system prompt). Rows are shown in the disabled look (outline switch track, hairline chips). Tapping any row also opens the prompt; if she allows, that row's change applies. Nothing is scheduled before she allows. We never ask on launch or in onboarding. |
| Allowed | No banner. Rows are live. On the first allow, rows 1 and 2 turn on with their defaults and the snackbar says "Reminders are on." |
| Denied | Banner (white card, 20px `error` icon, plum text): title "Notifications are blocked for LUMA", body "Turn them on in your phone's settings to get reminders.", secondary button "Open phone settings". Rows in the disabled look. On return to the app the status is re-checked and the banner disappears if she allowed it. |

**Other states.**
- *Empty* (no period logged yet): rows 1, 2 and 4 are disabled, with an inline note under the card: "Add your last period to turn on period reminders." and a text button "Log period start". Rows 3 and the discreet switch still work.
- *Error* (scheduling failed): the switch snaps back and the snackbar says "Couldn't set this reminder. Check that notifications are allowed for LUMA, then try again." Same message for a failed time change.
- *Loading*: see "Checking" above. The screen otherwise opens at once, since the settings are stored on the phone.

**Notification copy.** All estimates, "may", no emoji, never "you are ovulating". Fertility copy never claims contraception and carries the disclaimer. Dates use the phone's short date format ("Wed 4 Dec"); `{n}` is 2 or 3 (1 reads "tomorrow").

| Type | Normal title | Normal body |
|---|---|---|
| Period coming soon | "Period may start in {n} days" / "Period may start tomorrow" | "Estimated for {date}. Cycles vary by a few days." |
| Period expected today | "Period may start today" | "This is an estimate. Tap to log it when it starts." |
| Late check (once, 2 days after the estimate, only if no period is logged by then) | "Period may be running late" | "No period logged yet. Cycles often shift by a few days. Tap to log it when it starts." |
| Daily log | "How was today?" | "Take a minute to log your mood and symptoms." |
| Fertile window | "Fertile window may start soon" | "Estimated to start around {date}. This is an estimate, not a method of contraception." |

**Discreet mode** (default ON). Title is always "LUMA". No health word anywhere on the lock screen: no period, cycle, fertile, ovulation, pregnant, flow, symptoms, and no date.

| Type | Discreet body |
|---|---|
| Period coming soon | "Your week ahead is ready." |
| Period expected today | "Today's note is ready." |
| Late check | "You have an update in LUMA." |
| Daily log | "Take a minute for your daily note." |
| Fertile window | "You have an update in LUMA." |

Discreet rules for the build: the notification channel is named "Reminders" (that name shows in Android settings); the small icon is the plain app mark, not a drop or flower; on Android the lock-screen visibility is `private` with the same generic text as the public version; no badge count; tapping any notification opens Today (never a health screen). The in-app screen may use health words because the app itself is behind the phone's own lock.

**Scheduling rules** (what the coder must make true; the logic is the coder's):
- Notification ids are fixed per type, so a change replaces the old one.
- Everything is rescheduled when a toggle, time or "days before" changes, when a period start is added or removed, when cycle settings change, and on app start. Dates in the past are never scheduled.
- Daily log: schedule the next 14 days one by one; cancel today's once today is logged.
- The late check is cancelled the moment a period start is logged.
- Android: inexact scheduling is enough (daily resolution); do not request the exact-alarm permission.
- Needs packages that are not in pubspec yet: `flutter_local_notifications` and `timezone` (+ `flutter_timezone`), plus a way to open system settings (`app_settings` or `permission_handler`). Ask the user before adding them.
- French and Arabic copy will follow; keep every string in one `ReminderCopy` class so discreet mode stays a one-line switch per language.

---

## 9. Defaults we checked and changed

| Default | What we did | Why |
|---|---|---|
| Identical rounded cards with a soft grey shadow | Cards are flat with a hairline. Only floating layers get a plum-tinted shadow. Radius goes down by nesting level (32/24/16). | Shadow should mean "on top", and grey shadows turn muddy on cream. |
| Gradient washes (**changed 2026-11-28**: was "no gradients anywhere") | One static background wash of three radial pastel blobs, behind the tab roots only (3 today, 5 planned). Its top blob follows the phase. Still no gradients on buttons, cards, the ring or charts. | The user asked for a frosted-glass look, and glass needs colour behind it to blur; over flat cream it is just a white bar. The wash is functional (it is what the glass blurs), static, pastel-only (it can't look more certain than the estimate) and kept out of every data surface. Ring and calendar cells sit on white so phase colours stay exact. |
| Flat cards, shadow only on floating layers (**changed 2026-11-28**: was "no glass, cards flat") | Glass is allowed, but only on layers that float over content: nav pill, Today dock, sheets, popovers, time picker. Content cards stay flat white with a hairline. | Glass everywhere would put text and numbers on moving, coloured backgrounds. Limiting it to floating chrome keeps the app readable and calm, and the blurred areas small (Android performance). |
| Frosted-glass cliché (white blur bar on a gradient) | Glass tokens have a contrast budget (plumSoft on glass, never plumMuted), a dark 8% outer edge so it reads on a light screen, a solid fallback, and a Reduce transparency switch. | Glass trends fail accessibility first. The numbers are in 4.1. |
| Emoji as icons (mood faces, the old "Welcome 👋") | Word chips + rounded line icons. | Emoji render differently per OS and read as childish. The brief says "never childish". |
| ALL-CAPS eyebrows | Sentence case everywhere. | |
| One accent-coloured word in a headline | Headlines are all plum. | Coral is reserved for actions. |
| Fade/slide on everything | Only the petal bloom moves. | One signature moment, the rest quiet. |
| Cream + terracotta | The cream background is required by the brief. To keep it from feeling like the cliché: sans-serif only (Manrope/Inter), coral leans pink not brick, and the phase palette (apricot, lilac, sage, rosehip) brings the botanical world. | The brief is fixed. The difference comes from the type and the petal system. |
| Stock Material | Custom ColorScheme, tonal secondary buttons, coral buttons with dark labels (not white), floating glass nav pill with a peach indicator (not `NavigationBar`), iris switches, no AppBar on tab roots. | The old theme was `ColorScheme.fromSeed` with stock components. |
| Reminders as a stock settings list | Time chip + switch rows in one card, a live preview of the lock-screen text, and discreet mode ON by default. | In Morocco and the Gulf a visible "period" notification can out someone. Privacy is the product feature here, not a footnote. |

### Mobbin references (patterns borrowed, never layouts, assets or copy)

| Source | Pattern we took | What is ours |
|---|---|---|
| Bevel, cycle home (mobbin.com/screens/837cf9c8-00d6-422c-9394-a191efb41c36) | Week strip of tall pill day cells; soft pink/lavender wash behind content; floating glass nav + bar | Cell content and states (our phase styles), phase-tinted wash, the dock's purpose and copy, the petal ring |
| Bevel, log past periods (mobbin.com/screens/4e7f7d11-be57-4657-83db-962cb8faf4b3) | Pill-shaped day cells and a rounded sheet for editing days | Day sheet content; calendar grid stays circles |
| WHOOP, your cycles (mobbin.com/screens/2785564f-9ef2-4d18-a81d-96ae5d12142b) | History rows with one small dash per day | Light theme, only period days coloured, text legend |
| WHOOP, cycle calendar (mobbin.com/screens/053a3980-d67a-4f93-a8f6-0ad18d6f66fb) | Translucent popover for day actions; phase legend | Popover is the glass `bar` tier, reserved for later; legend is inside the calendar card |
| Alan (mobbin.com/screens/1d8e8577-abc5-4234-8d8e-ebdfd43eae92) | Frosted floating pill tab bar on a warm light screen | Tab set, peach indicator, edge and contrast tokens |
| Breathwrk (mobbin.com/screens/6e621f11-8e81-4a8a-9379-ed1382943699) | Translucent calendar card, and a pill nav | We keep the calendar card opaque for legibility |
| Cal AI, tracking reminders (mobbin.com/screens/6d5fa266-0c37-4046-8f09-5f66ba2ad8db) | Rows with time chip + toggle in one card | Four cycle-specific reminders, days-before chips, discreet preview |
| stoic. (mobbin.com/screens/96c48da3-a75f-4fd7-a7a3-d312ea6b2222) | Time wheel with a notification preview | Glass sheet, flat preview tile |
| Lifesum (mobbin.com/screens/8959f225-4794-4ac1-9d93-e1330194af09), TIDE (mobbin.com/screens/3a6e3571-22fe-4659-80ac-7249374e4947), Calm (mobbin.com/screens/be27f2a0-c79f-4e78-b917-0e7ed2e50db0) | Cited by the user, not opened by the designer (no local image); nothing is taken from them | n/a |
| Stock period-tracker big-circle home | Discrete petals, one per day, with log dots. Not a smooth progress arc. | Recognisable and specific to LUMA. Doesn't copy another tracker. |
| Generic copy ("Get started", "Continue") | Every button names its action ("Set up my cycle", "Draw my cycle", "Log period start"). | |

---

## 10. Dependencies

- **Fonts: bundled, no `google_fonts` package** (changed 2026-11-28). Download the Manrope and Inter TTFs into `assets/fonts/` and declare both families under `flutter: fonts:` in pubspec.yaml (weights 400, 500, 600, 700). `AppText` already uses the family names 'Manrope' and 'Inter'. Why: it works offline, never contacts a font server (important for a privacy-first health app), and adds no dependency. Until the files are added, the phone's system font shows.
- Reminders (not installed yet, ask the user first): `flutter_local_notifications`, `timezone`, `flutter_timezone`, and `app_settings` or `permission_handler` to open system settings.
- Haptics come from `flutter/services.dart` (no package).
- No Rive or Lottie: the signature animation is a CustomPainter + AnimationController.

---

## 11. Visual v2 (2026-12-01): richer, editorial, less "template"

The user found v1 too plain. v2 borrows layout and craft from two Dribbble references the user supplied (Alma onboarding by Raw UX, and a pregnancy-tracker splash by Sadekur Rahman Siam) and from the Flo video. Palette, words, mark and art stay LUMA's. These rules override older ones where they conflict.

- **Aurora background** (`AuroraBackground`): cream base, 3–4 large soft blobs (blush, apricot, lilac, a little berry), plus a fine paper grain (static noise, about 3% plum). Full strength on Welcome and the Ready reveal. On question pages it shows only as a soft glow at the top that fades into cream. It never sits behind data cards. Drifts slowly for 2 rounds on Welcome, then holds still.
- **Headlines**: Manrope 700, 32/36, -0.8 tracking, left aligned, plum. Hint under it: Inter 15/22, plumMuted.
- **Eyebrow labels** (changed: small caps are now allowed here only): Inter 600, 12, +1.2 tracking, uppercase, berry. Used for the section name above a question ("YOUR CYCLE") and for field labels inside cards ("PERIOD LENGTH").
- **Segmented progress**: one pill per section (About you · Your goal · Your cycle · Today). Done sections are berry, the current one fills in berry as you go, future ones are hairline. 5px high, 6px gaps.
- **Primary button**: a 58px pill with a berry vertical gradient (#C25670 → #A63F57), a white label, a trailing arrow, and a soft berry glow shadow (30%, blur 20, y 8). Disabled is the same pill at 35% opacity (stays on brand, no grey). Secondary is a white pill with a hairline. Text buttons stay iris.
- **Choice cards**: the icon sits in a 40px rounded-square tile with a pastel tint. A round check badge sits top right (empty hairline ring, or filled berry with a white tick). Selected cards get a primarySoft fill and a 1.5px berry border. **Single-choice answers can expand** to show a short educational line under the label (`AnimatedSize`, 220ms), as in the Flo video.
- **Ruler picker** (`LumaRulerPicker`) replaces the wheel for lengths. A white card holds an eyebrow, a big Manrope number with its unit, and a horizontal ruler. Every 5th tick is tall and labelled. A berry centre needle shows the value, and each tick gives a selection haptic.
- **Tip card** (`LumaTipCard`): a dark plum card with a sparkle tile and white text, at most one per screen, for an encouraging fact.
- **Ready**: a % ring (0 to 100) "Building your cycle", then the reveal. That shows the petal ring, the summary rows, a "Your first week" plan card (a day label, an icon tile, a title and an eyebrow sub-line for each row), and a tip card.
- **Greeting**: after a name is entered, a full-screen "Nice to meet you, {name}" on the aurora moves on by itself after 1.6s (tap to skip). Back skips over it.
- Illustrations: the duotone badges stay for now. Character illustrations (as in the references) need an image-generation tool; see the note to the user. No stock or copied art.
- **Today v2** (2026-12-01): an aurora top glow; header discs (avatar initial, calendar); the user's real `PetalRing` (248, logged days dotted) above the status line in hero type (26); round 58px quick actions (the first is the berry gradient disc, the rest white with a hairline); insight cards with duotone tiles in place of the PNG art; the phase insight as a primarySoft card with a sparkle tile. `LumaCard` everywhere now has continuous corners and a very soft shadow. Copy and behaviour are unchanged (section 8.2).
- **Skills installed for this project** (`.claude/skills/`, reviewed before install): ui-ux-pro-max (original, MIT, local data), frontend-design (Anthropic), the official Flutter team skills (architecture, layout, responsive, widget tests, localization), motion-principles, mobile-principles and ios-hig-design.

---

## 12. Visual v3 (2026-12-01): warmer, Flo-like, fewer "AI tells"

The user still found v2 plain and asked for new fonts, colourful illustrated icons and more of Flo's feel. Direction set with the `frontend-design` and `ui-ux-pro-max` skills. These rules override sections 3, 9 and 11 where they conflict.

- **Type**: headings are **Fraunces** 600, a soft optical serif whose rounded, organic forms echo petals; it is used for questions and hero lines, centred. UI and body text are **Plus Jakarta Sans** 400–700. Both are bundled (SIL OFL), Latin with French accents. Manrope and Inter are no longer used.
- **Background**: "petal white" `#FFFAFA` (no longer cream, which reads as a generated default) with the rose aurora at the top. Native splash matches.
- **Illustrated icons**: Microsoft **Fluent Emoji 3D** (MIT, `assets/emoji/`, licence included) via `LumaEmoji`, for goals, feelings, regularity, symptoms and privacy. They are bundled PNGs, so they look the same on every platform (the old "no emoji" rule was about system emoji fonts). Line icons stay Phosphor.
- **Answers (Flo pattern)**: soft blush-grey tiles (`tile` #F7F0F2), no border. A single-choice answer turns solid berry with white text and opens a short explanation. Multi-choice answers tint and show a check.
- **Goal grid**: white cards with a big 3D emoji in a pastel disc and a centred label; selected cards get a 2px berry border and a check.
- **Symptoms**: 3 columns of 76px pastel discs with a 3D emoji and the label underneath; selected discs get a berry ring and a check.
- **Removed** (generated-design tells): capital-letter eyebrow labels (labels are now sentence case), the arrow on buttons, the gradient and glow on the primary button (it is now solid berry with no shadow), and the section label above each question.

---

## 13. Visual v4 (2026-12-01): the user's LUMA mockup

The user supplied a six-screen LUMA onboarding mockup (blush backgrounds, wine buttons, centred wine titles, 3D pink illustrations, frosted fields, page dots, "You're all set!"). The user's reference wins over the generic-design cautions in section 12 (the arrow on buttons is back). This section overrides earlier ones where they conflict.

- **Colour**: the primary is **wine** `#7A2E52` (buttons, slider, selected states; white text on it is about 8:1). Titles and big numbers use `wine` `#6A2045`. `primarySoft` is `#F9E4EC`. Onboarding sits on `BlushBackground` (a blush gradient with soft white petal-wave shapes).
- **Type**: titles are Plus Jakarta Sans 700, 28, centred, in wine. Fraunces is kept for the LUMA wordmark and display numbers.
- **Primary button**: a 58px wine pill with a soft vertical gradient (#8B3A62 to #6A2045), a white label with an arrow, and a soft wine shadow. **Page dots** sit under it: the current dot is an 18px pill, the others 7px faded dots, one per section.
- **Illustrations**: Fluent 3D emoji via `LumaArt` (big, on a white glow, with an optional badge, e.g. calendar + drop). Blue or yellow objects (calendar, bell, shield) are recoloured to rose/wine with `pink: true`, which keeps their shading. `LumaFlowerBed` closes the flow.
- **Fields**: frosted white surfaces (`lumaFrost`). The date is a pill (calendar icon, date, chevron) that opens a sheet with the month calendar and "Done". Lengths use `LumaSliderCard`: a big "28 days", a wine slider and its range labels. `LumaSwitchCard` is used for reminders.
- **Flow**: Welcome ("LUMA" wordmark, "Know your body. Love your journey.", the sample ring among 3D flowers, "Get started") → privacy → name → "Nice to meet you" → goal → (trying / due date) → regularity → last period → period length → cycle length → feel → **reminders** (opt-in saved as `remindersOptIn`; the phone is asked later) → building % → **"You're all set!"** (check disc, welcome line, estimate cards, flower bed, "Go to my dashboard"). Buttons say "Continue".
- **Not built from the mockup**: "Already have an account? Sign in" (no accounts yet, so it would be a dead link) and the illustrated woman (that needs an image generator such as OpenArt).
- **Illustration motion** (`art_motion.dart`):
  - Every `LumaArt` pops in (scale 0.82 to 1, easeOutBack, 560ms), then floats gently for 3 rounds.
  - The bell swings, like it is ringing.
  - The drop badge falls onto the calendar with a bounce.
  - The "You're all set!" check pulses twice under a one-shot petal burst.
  - The flower bed sways twice.

  Every loop ends on its own, and with reduce motion everything is static.
- **Whole app on v4** (2026-12-01):
  - The Shell draws `BlushBackground` behind every tab.
  - `LumaTabBar`, a frosted pill, replaces the Material `BottomNavigationBar`. The active tab sits on a primarySoft pill with a filled wine Phosphor icon, and labels are always shown.
  - Screen titles (`headline`, `title`, `titleSmall`) are Plus Jakarta Sans, with headline and title in wine. Fraunces stays only for the wordmark and display/stat numbers.

---

## 14. Liquid Glass (2026-12-01, from the nodo app)

LUMA now uses real iOS 26-style Liquid Glass through **g1455** (PlugFox, MIT). It is the same stack as the team's nodo app, and it needs **Flutter 3.47.5** (`.fvmrc`).

- There is one `GlassHost` above the navigator (`CycleApp.builder`, backdrop `#FCEAF0`, half-resolution capture, `regularLight` finish).
- `LumaGlass` (renamed from our old `GlassSurface`, because g1455 has its own) uses g1455's `GlassSurface`, which refracts and blurs the live backdrop, with per-tier finishes:
  - `bar` is 62% white.
  - `panel` is 84%.
  - `clear` is liquid, for round buttons.

  On top sits `GlassRimPainter`, adapted from nodo's `GlassEdgePainter`: a white rim lit top-left and bottom-right, lifted for a light backdrop. A soft wine shadow sits under it. Without a host (splash, tests) or in high contrast, it falls back to the old blur or solid version.
- Components:
  - the tab bar is `GlassTabBar` (its selection lifts into a draggable glass drop)
  - reminders use `GlassSwitch`
  - lengths use `GlassSlider`
  - the date picker opens in `showGlassSheet`
  - back and header buttons are clear glass discs
  - date, slider and switch cards are `LumaGlass` panels
- The rules from 4.1 still hold: glass only floats (bars, buttons, sheets, field cards), never on long content lists.

## 15. Onboarding v5 (reference: design/reference_onboarding_v5.png)

- Eight screens: welcome, last period, cycle length (stepper + 21–45 slider), health goals (2x2 multi-select), reminders (switch off by default; no permission prompt until the user turns it on), focus (one choice), AI intro, all set.
- Code: `lib/features/onboarding/presentation/steps/reference_kit.dart` (RefColors, RefText, RefArt, RefTopBar, RefDots, RefOptionCard, RefStepper, RefToggleCard, RefAskBubble, RefSkipLink) and `reference_screens.dart`.
- Text: titles Plus Jakarta 29/700 #5A1F3D; body 16.5/400 #654A5A; cards white 70% with #F1D4DE hairline, selected #F9DCE5 + rose #E07A98 border and rose check badge.
- Art: `assets/illustrations/ref_*.png` are cut from the reference (low resolution). RefArt fades each crop's edges so it melts into the blush page. Replace them with high-res art in the same style when an image generator is available; keep the file names.
- "Already have an account? Sign In" is left out until accounts exist (no dead links).

### 15.1 Branching logic (v6, from the Flo onboarding studied on Mobbin)

Order: welcome → privacy (two required agreements, "Accept all", button "I agree") → name (optional) → "Nice to meet you, {name}!" (only with a name, auto-advances after 1.6 s, skipped when going back) → focus → goals (not for pregnancy) → trying questions ×3 (only when goals include "Pregnancy planning") → due date (pregnancy) or regularity → last period, period length, cycle length (not when "No periods right now") → how you feel today (first log) → reminders → AI intro → all set.
- Logic lives in `OnboardingDraft.steps`; the counter "n / total" counts the current path, so the total changes when an answer opens or closes a branch. Dots show the 4 sections (About you, Goal, Cycle, Today).
- Quiet link labels: "I don't remember" (last period), "I'm not sure" (cycle length, keeps 28), "I feel good today" (feel), else "Skip for now". No link on privacy and regularity (an answer is needed).
- Screens without reference art use `RefEmojiArt` (Fluent 3D emoji on a rose halo) until matching illustrations exist.
- Left out on purpose: ranking or doctor claims (we can't prove them), partner code (no partner feature), year of birth (nothing uses it yet; collect only what we use), ad-tracking consent (no ad SDKs).

## 17. Daily log (logic from Flo's "Logging symptoms" flow on Mobbin, LUMA look)

- Glass sheet, 90% of the screen: header "‹ Today / Cycle day N ›" (› is disabled on today; changing day saves the edits of the current day first), a search field that filters every chip ("Nothing matches … Try another word." when empty), category cards, and a fixed "Save day" button.
- Cards, in order: Period (flow chips with drops + "Period started this day" GlassSwitch), Mood (several), Symptoms (16; "Everything is fine" is exclusive), Vaginal discharge (one), Sex and sex drive ("Didn't have sex" exclusive), Physical activity ("Didn't exercise" exclusive), Tests (ovulation + pregnancy), Birth control pill, Water (− / + glasses of 250 ml, goal 8, progress bar), Weight and Basal temperature (iOS CupertinoPicker wheels in a glass sheet; stored metric, the card also shows lb / °F), Notes. `moodFirst` / `testFirst` move those cards to the top.
- Chips (`LogChip`): 40 high pill, white 80%, hairline #EBD3DC; selected = #F9DCE5 fill, 1.5 rose border and a rose check badge that pops in (easeOutBack); press scale 0.94 + selection haptic. Cards: `lumaFrost(radius: 22)` with a rose disc icon.
- Data: `DayLog` gained moods (set), discharge, sex, activity, pill, pregnancyTest, water, weightKg, temperatureC. Old saved logs (one `mood`) still load; `mood` is still written for older versions.
- "Categories · Edit" opens a glass sheet: drag handles to reorder, a GlassSwitch per category to hide it ("Period" is always on). Saved in `logOrder` / `logHidden`; new categories are appended (`resolveLogOrder`). The Today shortcuts (mood, tests) still put their card first.
- Pills card: birth control (one choice) + "Other pills": the user's own pills as chips (`customPills`), managed in an "Other pills" sheet (add by name, remove).
- Units: the weight / temperature wheels have an iOS segmented control (kg | lb, °C | °F); the choice is remembered (`imperialUnits`, also in Settings → Units). Values are always stored metric.
- Supabase: `day_logs` and `profiles` have the v2 columns (migration `day_log_v2`).

## 16. Articles library (2026-12-01, Advice tab)

The Advice tab is an offline library of short, original articles. The logic is borrowed from content libraries such as Flo's (categories, a featured read, a reader, related reads, search, reading time). The words, art and layout are LUMA's own.

- **Code**: `lib/features/advice/`
  - `data/article.dart`: the `Article` model and `ArticleCategory` (label, Fluent 3D emoji, pastel tint).
  - `data/articles.dart`: the content.
  - `data/saved_articles.dart`: bookmarks in shared_preferences, under the key `advice_saved_articles`.
  - `presentation/`: the library, the reader and the shared cards.
- **Library** (tab root, on `BlushBackground`):
  - "Daily advice" headline, with a one-line lead under it.
  - A frosted pill search field (`lumaFrost`) with a clear button.
  - A row of 40px pill chips: All, Saved, then each category with its emoji. Selected chips are solid wine with white text; unselected ones are white at 80% with a hairline.
  - The default view shows the featured card (a blush gradient card with the art floating for 3 rounds and a small wine "Read" pill), then "Getting started" (the app guides), then one horizontal row of 188x212 cards per category, each with "See all".
  - A category, Saved or a search switches to a list of full-width rows (72px art tile, title, 2-line summary, reading time) under a count line ("Periods · 4 articles").
- **Search** looks at the title, the summary and the category name, ignoring case.
- **Empty states** use plain words, a 72px emoji and at most one action:
  - No search results: `No articles match "x".` with "Clear search".
  - Nothing saved yet: a hint that points to the bookmark.
- **Reader** (pushed with a `CupertinoPageRoute`, so swipe-back works; plain cream background):
  - Clear-glass back and bookmark discs at the top.
  - A 188px tinted hero with the art.
  - The category eyebrow, the reading time, the title (headline) and the summary (lead).
  - Sections with 19px wine headings, body text at 1.6 line height, and rose dot bullets.
  - A primarySoft "When to see a doctor" callout with a stethoscope tile.
  - A "Sources" card that names the organisation and the page title, with no URLs, so there are no dead links.
  - The "Education only, not medical advice" note.
  - A "Keep reading" row.
- Card and chip rows run to the screen edges (their own 20px inset), so cards stay tappable while scrolling. Other blocks keep the 20px screen padding.
- **Motion**: `StaggerIn` on the first blocks and on list rows, and `GentleFloat` (3 rounds) on the featured and hero art. Everything ends, and with reduce motion nothing moves.
- **Reading time** is the word count divided by 200, rounded up, with a minimum of 1.
- **Content rules**:
  - Education only. No diagnosis, no dosing, and no invented experts or claims.
  - Every health article ends with a doctor note and 1 to 3 named sources.
  - Fertility text repeats that estimates are not contraception.

## 18. Next period as a window (answer to Flo pain point #6)

- Engine: `CycleEngine.nextWindow` → `PeriodWindow` (likely, earliest, latest, confidence, cycles, shortest/longest). Last 6 cycles; spread = their standard deviation, at least ± 3 days with fewer than 3 cycles, capped at ± 7. Confidence: Learning (no full cycle), Low (1–2 cycles or SD > 4), Good (SD ≤ 4), High (SD ≤ 2). `varies` = cycles more than 9 days apart.
- Today: a "Next period" card under the shortcuts: range in Plus Jakarta 28/700, "Most likely …", an animated timeline (the window grows from the likely day; the likely day is a white dot with a wine ring; today a wine tick), one sentence on why, and "How we estimate" (glass sheet, plain words, "Estimates only"). Confidence is a pill with 4 signal bars + a word: never colour alone. Shown in energy mode too (with a note), never in pregnancy mode.
- Headline: cycles that vary → "Period may start in 7–21 days"; past the likely day but inside the window → "Period may start any day now"; past the window → "Period is N days later than estimated" + a calm note about stress, travel, illness or a pregnancy test.
- "Log period start" uses the glass month calendar (no Material date picker) and then says how far the period was from the estimate: "Saved. It came 2 days earlier than estimated. Predictions updated."

## 19. Calendar v2 (references: SimpleInnovation, Luna Flow, Applighter, two Dribbble shots; LUMA theme)

- Header: "Calendar" + a glass "Today" pill; an iOS segmented control Month | Year (white thumb on #F9DCE5).
- Month card (`LumaCard`): glass ‹ month year › discs, single-letter weekdays, 52 px rows, swipe between months.
- Days are drawn as bands that join across the week row into one capsule (`_BandPainter`): logged period = rose #E07A98 fill, white bold number; predicted period = blush fill with a dashed rose outline (top, bottom and the rounded ends only); fertile window = lilac #EDE3F7, iris number; ovulation = iris disc (radial gradient) with a soft halo over the fertile band; "May start" = dotted outline on the other days of a wide window (low confidence, future days only). Today = 2 px wine ring; the chosen day = wine disc, grows 36 → 38 with easeOutBack and a soft shadow. A dot under the number = the day has a log. Outside days at 35%.
- Legend: two columns of small capsule swatches with the same shapes, so it never relies on colour alone.
- Day card (glass): "Today" or "Tue, December 30", date · cycle day, the phase badge, logged entries as chips (flow, moods, symptoms, tests, water, weight in the chosen unit), the note in italics, and "Log this day" / "Edit this day" (LumaButton). Future days: the estimate chip and "You can log this day when it comes." It cross-fades and slides 4% when the day changes.
- Stats: "Period days logged" and "Cycles tracked" tiles.
- Year view: 3 × 4 frosted month tiles, a rose dot on months with a logged period, the current month highlighted.
- Not yet: Flo's "Edit period" mode (tap days to mark the period on the grid). Today it goes through the day sheet and "Log period start".

## 20. Reminders (answer to Flo pain point #7)

- Everything is off by default. The phone is asked for permission only when the user turns a reminder on (Settings → Reminders, or "Enable Notifications" in onboarding, asked when onboarding finishes). If the phone says no, nothing turns on and a plain notice explains where to allow it.
- Types: Period coming soon (1–5 days before; before the first day of a wide window), Did your period start? (likely day), Fertile window (not in energy mode), Daily check-in, Pill reminder. Cycle reminders share one time; daily ones have their own. Pregnancy pauses cycle reminders.
- Discreet text (on by default): the lock screen says "LUMA · A gentle reminder from LUMA." and never names periods, fertility or pills. A live lock-screen preview under the switch shows what will appear.
- Logic: `planReminders` (pure, tested) → `ReminderSync` (listens to AppState, debounced, re-plans when a period is logged) → `LocalReminderScheduler` (flutter_local_notifications 22, local only, inexact alarms on Android: no exact-alarm permission).
- Screen: blush page, glass back disc, grouped frosted sections (YOUR CYCLE / EVERY DAY / PRIVACY), rows with a rose icon disc and a GlassSwitch, time chips that open an iOS time wheel, a days-before stepper that slides in.

## 21. Premium (2026-12-01, honest paywall)

Logic from Flo's iOS paywalls on Mobbin, LUMA look. References inspected:
[plan selection](https://mobbin.com/screens/517f6841-6396-424f-b9f0-d285e5d3736a),
[trial selection sheet](https://mobbin.com/screens/fbc11554-9438-45f6-84b3-994350c4606b),
[no-trial selection](https://mobbin.com/screens/7400674a-9772-48bc-a56c-471ce1fabc2e).
These show full annual prices beside monthly equivalents, radio selection,
restore access and a primary action below the plans. LUMA puts both plans
and the trial terms on one page; no extra sheet is needed to find the price.
The owner's onboarding mockup remains the visual reference.

- Presentation: an explicit Premium entry opens a dismissible page over
  `BlushBackground`. A fixed safe-area header keeps the glass close disc
  visible while the body scrolls. No automatic onboarding interruption;
  never block the daily log. Any automatic offer is limited to once per
  app session. No countdowns, ratings, testimonials or popularity claims.
- Layout: 20 px side gutters, readable centred column on tablets. A small
  rose-soft sparkles disc, a wine Plus Jakarta headline, a short lead, then
  three left-aligned benefits: more assistant questions, advanced insights,
  weekly reports. Until these exist, describe them as planned Premium
  features and keep purchasing unavailable. Do not sell unfinished access.
- Plans: two stacked rounded frosted choice cards, annual then monthly,
  with full-row tap targets. The annual card shows `$39.99/year` and
  `approximately $3.33/month`; the monthly card shows `$7.99/month`.
  Selected means a rose-soft fill, wine outline and checked radio, with
  explicit selected semantics. Allow labels and prices to wrap at large
  text sizes; do not fix card heights. Use localised store prices when
  live offers exist. Static decided USD prices are preview information,
  never a substitute for the store's purchase terms.
- Terms: next to the action, for an eligible annual trial:
  `7-day free trial, then $39.99/year. Cancel anytime in Settings.`
  Use the actual offer's price and duration in production; do not promise
  a trial to an ineligible customer. Monthly copy states its monthly price
  and automatic renewal without claiming a trial unless one exists.
- Action: wine-gradient `LumaButton`, 58 px, labelled for the selected
  purchase (`Start 7-day free trial` or `Subscribe monthly`). Keep it and
  the close control reachable on small phones. Let the page scroll as one
  column when large text leaves insufficient space for a fixed footer.
  Restore purchases, Terms and Privacy remain reachable with 44 px touch
  areas. Missing legal URLs, store configuration or unfinished benefits
  disable purchasing with a plain explanation; never install dummy links.
- States: loading offers has a labelled progress indicator; unavailable
  offers explain that subscriptions are not available yet; errors offer
  retry without losing the chosen plan; a cancelled purchase returns to
  the page without an error; restore reports restored access or no active
  subscription. An active member sees their status and subscription
  management instead of another acquisition prompt.
- Settings: Premium status, Restore purchases and Manage subscription.
  Store management opens the current platform's subscription management
  page. Free tracking, predictions, logging, calendar, articles, reminders,
  export and basic insights stay available regardless of entitlement.
- Motion: reuse `LumaPressable`; radio feedback is 150–220 ms and respects
  reduced motion. A selection haptic confirms a plan change. No looping
  decoration. Reuse existing `AppColors`, `AppText`, `lumaFrost` and
  `LumaIconButton`; no theme changes are needed for this screen.
- Review gate: render real fonts at small phone and standard phone sizes,
  large text, loading/unavailable, selected annual/monthly and active
  membership states. Verify contrast, no overflow, complete price terms,
  fixed close visibility and restoration feedback. Real glass, store
  purchases and iOS accessibility still require a device pass.

## 22. Calendar: Edit period (2026-12-01)

Logic from Flo's iOS [Logging a period flow](https://mobbin.com/flows/4fd3dc50-a056-4b32-bb5c-3f156759a645?tab=screens),
including the inspected full-size [period editing grid](https://mobbin.com/screens/8cc6078f-35fe-4765-b4b9-4d4c9de9c57e):
dates above round check controls, solid checks for recorded days and
explicit save/cancel actions. LUMA keeps its own month card, palette,
typography and glass controls. Future dates cannot be logged.

- Entry: a wine-labelled `Edit period` pill inside the calendar card,
  available in Month view, including when no period has been recorded.
  Entering copies the recorded period days into a local draft. Nothing is
  persisted by a tap. Period days from older start-plus-length data must
  already appear selected, so saving unchanged dates preserves history.
- Editing grid: keep the current month header, 52 px rows and full-cell
  hit targets. Each date shows its number with an 18 px round check below:
  rose fill and white check for a period day, outlined circle otherwise.
  A date is the control, rather than a tiny independent checkbox. Expose
  its full date and checked state to accessibility services. Keep the today
  marker; suppress the normal selected wine disc, logged-data dot and
  predicted/fertile/ovulation bands so estimates cannot look like saved
  period days. Future dates are muted, disabled and announced unavailable.
- Taps toggle the draft with a selection haptic. No automatic range fill:
  the user chooses actual days, including gaps or one-day entries. Retain
  flow strength when a day remains selected; adding a day uses a sensible
  non-zero default, and removing one clears only period flow. Other logged
  moods, symptoms, notes and measurements remain intact.
- Context: replace the legend with `Tap the days you had your period.` and
  a selected-day count. Hide the ordinary day card and stats while editing.
  Keep previous/next month and Today navigation without clearing the draft;
  hold Month view until editing ends. The month paging controls should not
  navigate into future-only months while editing.
- Actions: a primary `Done` pill below the grid and a reachable `Cancel`
  text action, both inside the calendar card. Keep them in the page's
  scroll flow to avoid covering rows at large text sizes. `Done` writes all
  draft changes together, derives period starts from contiguous selected
  days, exits editing and shows `Predictions updated`. Disable repeated
  saves while writing. A failed save keeps the draft and explains how to
  retry. `Cancel` discards the draft without updating predictions or data.
- Styling: reuse existing calendar colors, `AppText`, `LumaPressable`,
  `LumaButton` and frosted surfaces; no new theme tokens. Checked state is
  expressed with a mark and semantics, never just rose color. Selections
  use the existing short ease-out feedback and respect reduced motion.
- Review gate: check empty history, migrated history, a range crossing
  month boundaries, toggling a gap to merge ranges, removing the first day,
  cancelling changes, saving and re-opening, disabled future days, small
  phone and large text. Render the edit state with real bundled fonts.

## 21. Languages (2026-12-02)

- 7 languages: English, French (vous), Spanish, German, Italian, Norwegian Bokmål (tu/du), Arabic (RTL, feminine address, Latin digits). The app follows the phone language (no/nn → nb, unknown → English); Settings → Language lets the user pick one (sheet listing "Phone language" + each language in its own name), saved in AppState.localeCode.
- 621 interface keys in `lib/l10n/parts/*.json` → `tool/build_l10n.dart` → ARB → `flutter gen-l10n`. Stored values (symptoms, moods, goals, answers) stay English; `lib/l10n/labels.dart` translates them for display.
- 24 articles translated per language (`lib/features/advice/data/articles_<code>.dart`, `articlesFor(code)` falls back to English if a file is incomplete).
- Notifications are planned in the app language (lookupAppLocalizations), discreet text checked in all 7 languages. Dates use locale-aware `DateFormat` skeletons; `Intl.defaultLocale` follows the app.
- RTL: directional paddings, mirrored calendar capsules, timeline, tab bar and speech bubble; Phosphor icons mirror themselves.
- Long words (German) shrink to fit in option cards instead of breaking.

## 22. Settings and Profile v2 (logic from Flo's settings on Mobbin, LUMA look)

- Settings (from the Today avatar): blush page, glass back disc (with the standard Back tooltip), large title. Profile header: 92 px avatar (chosen Fluent art or the initial) with a wine pencil badge, name or "Add your name", Premium badge when active, "View profile" frosted pill.
- "Your LUMA experience": 2 × 2 mode cards (Track my cycle / Trying to conceive / Follow my pregnancy / Understand my energy) using RefOptionCard; switching to pregnancy offers an optional due-date calendar sheet; a snackbar confirms "Now: …".
- Premium card: wine → rose gradient, whole card opens Premium, white "See Premium" pill, sparkles art.
- Grouped frosted sections (upper-case caption titles, hairline dividers inset 58 px, rows with a rose icon disc and a chevron): Your cycle (Cycle and ovulation, Reminders) · App (Language, Units with GlassSwitch) · Privacy & data (Privacy page, Export) · Subscription (Restore, Manage) · Help & about (About LUMA).
- "Your data is protected" card with a pink shield and "Learn more" (opens Privacy), then Privacy policy · Terms links and the version line.
- Sub-pages share `SettingsPage` / `SettingsSection` / `SettingsRow` (settings_kit.dart): Profile (avatar picker: initial + 8 art avatars, name field saved on Done/blur, Lifestyle: time to move and food chips), Cycle and ovulation (RefStepper for cycle 21–45 and period 2–10, Energy mode switch), Privacy & data (facts card, Export, Delete all → glass confirm sheet with a red pill), About (logo, version, education-only disclaimer, licenses).
- Not built (no dead rows): report for a doctor, app lock, help centre, account/log out (come with their features).

## 23. Messages and Ask LUMA (2026-12-02)

- Messages tab: large title and date, then the **Ask LUMA card** (white → blush gradient, 26 radius, white rim, soft wine shadow): sparkles art, title, "Why do you feel like this today? Answers based on your own logs.", chevron; two frosted suggestion pills (sparkle icon, wine label); "Education only, not medical advice." Below: one frosted section with the 3 shortcuts (daily check-in / calendar / guides) using `SettingsRow`.
- Ask screen: blush page, glass back disc, centred title, "new conversation" disc on the right once there are messages. Empty state: sparkles art, intro, education line, 4 suggestion pills. Her bubbles: wine fill, white text, tail at the bottom end. LUMA bubbles: 86 % white, plum text, soft shadow, tail at the bottom start, a small sparkles disc beside them; text is selectable. "LUMA is thinking…" frosted pill with a rose spinner. Errors: one centred line in the error colour, in plain words (not ready / busy / offline / failed), not counted.
- Composer: frosted 28-radius pill, multi-line field (500 characters max), 44 px wine send disc with an up arrow (dimmed when empty or busy). Under it: "N free questions left today · This conversation is not saved." (Premium hides the count).
- Consent (once, before the first question): glass sheet with the shield art, "Before your first question", what is sent (cycle day, phase, symptoms, moods, never the name or notes), to NVIDIA, nothing stored, education only; "I agree" / "Not now".
- Free: 3 questions a day (`freeAsksPerDay`), counted only when answered; at the limit the composer becomes a frosted card ("You've used today's free questions…") with "See Premium". Premium: no daily limit.
- The chat lives in memory only. The Edge Function stores nothing.

## 24. Today v2 (Flo's Today logic on Mobbin, LUMA look, 2026-12-02)

- Order: header · week strip · ring + status · **Ask LUMA bubble** · shortcuts · **My daily insights** · next period · daily plan · phase card · estimates · **My cycles** · Cycle history.
- Ask LUMA bubble (Flo's mascot bubble): 40 px rose disc with the sparkles art + a white speech bubble (tail at the bottom start), wine label, rose chevron. The text follows the day: a symptom logged today ("Cramps today? Ask LUMA why"), else the period day ("Day 3 of your period? Ask LUMA what helps"), else "Why do you feel like this today?". Tap opens Ask with the matching question.
- My daily insights: 120 × 156 cards, 22 radius. 1) "Log your symptoms" (white, wine + disc), which becomes "Logged today" with the logged symptoms' 3D art stacked. 2) "Symptoms to expect" for the phase (white → phase tint, phase art). 3) "Chance of pregnancy today" with Low / Medium / High (period and other days low, fertile medium, ovulation high; hidden in energy mode and pregnancy). 4) Daily guides and My patterns links. An unseen story has a 3 px rose ring that turns hairline once seen (for the day, in memory).
- Story viewer: full screen, phase tint → cream; segment bars (wine done, white to come); label + close disc; big art, Fraunces 30 title, lead body. Tap the end two thirds for next and the start third for previous (mirrored in RTL). The last slide shows "Ask LUMA about it", which replaces the story with Ask. Fertile and ovulation stories always end with "Only an estimate… LUMA is not a form of contraception"; period and luteal stories end with "When to see a doctor".
- My cycles: "Previous cycle length" and "Previous period length" (last finished period with logged flow), big number + "NORMAL" (success, check) or "OUTSIDE THE USUAL RANGE" (wine, info). Usual ranges are 21–35 and 2–7 days, stated under the card with "Education only, not a diagnosis". "See all" opens Insights. With fewer than 2 periods: "Log two periods…" + "Log past periods" (opens Calendar).
- Not cloned on purpose: Flo's PCOS "symptom checker" (diagnosis-like), sleep, the partner and secret chats.

## 25. Daily log v2 and symptom patterns (Flo on Mobbin, LUMA look, 2026-12-02)

- Daily log: already matched Flo (‹ › day arrows + cycle day, search, edit/hide categories, water, weight, temperature, notes, pills). Added:
  - **Other** category (movable like the others): Stress, Poor sleep, Travel, Illness or injury, Alcohol, Meditation, Breathing exercises, Journaling, Pelvic floor exercises. Stored in English in `DayLog.other`, exported as an `other` CSV column.
  - **View chart** row under Weight and Basal temperature (hairline, label, chevron) opens the chart page.
  - Chip labels shrink with "…" rather than overflow (long German words, large text).
- Chart page (`SettingsPage`): title, "Last 90 days"; a frosted card with the latest value (Fraunces 34 + unit + date), a 200 px chart (3 grid lines with values, start/middle/today dates, period days as blush bands, wine 2 px line, rose dots with a white ring; time runs left to right in every language), a "Period days" legend; then a note card: weight changes from water around the period; the temperature shift after ovulation is "not a form of contraception". Fewer than 2 values: "Log at least 2 days…".
- My symptom patterns (Today, after My cycles; hidden in energy mode): one symptom at a time (top 3 of the last 3 cycles; swipe or ‹ 1 of 2 ›). Each shows the symptom art in a rose disc and its name, then one sentence. It names the moment it came back in at least 2 cycles: "during your period", "in the days after your period", "around your fertile window" or "between your fertile window and your next period"; otherwise "Logged N times so far. Log it in 2 cycles to spot a pattern". Below: one dot row per cycle (newest first, label date + Current / N days; a 35-day cycle fills the width; period rosehip, predicted blush, fertile lilac, ovulation iris, other days pale; logged days as a wine ring dot; mirrored in RTL), the legend, and "Ask LUMA about this" (secondary) instead of Flo's doctor comment. Empty: "Track your symptoms to:" with 3 checks + "Log your symptoms".

## 26. Insights v2 and the doctor report (Flo on Mobbin, LUMA look, 2026-12-02)

- Order: title + "Based on N cycles you logged" · My cycles · Cycle trends · Your cycles (history) · Period length · My symptom patterns · Most logged symptoms · Most logged moods · Report for a doctor · Questions about your cycle? (Ask LUMA).
- My cycles: three rows, each with a label, a Fraunces value and a `RangeMark` ("✓ NORMAL" / "✓ REGULAR" in success, "ⓘ OUTSIDE THE USUAL RANGE" / "IRREGULAR" in wine), and an ⓘ that opens a glass sheet with a plain-word explanation and "Got it". Before 2 periods the values come from the settings ("Cycle length (setting)"), with no mark. Variation = longest minus shortest of the last 6 complete cycles (needs 3; regular ≤ 7 days).
- Cycle trends: one sentence ("Your last N complete cycles were within the usual range" / "X of your last N cycles were outside… if it keeps happening, talk to a doctor"). Chart: 170 px, the 21–35 band in rose-soft, the line in wine at 50 %, dots rose (wine when outside), values above and start dates below; it always runs left to right.
- Your cycles: Last 3 / All segmented pill (rose-soft track, white thumb); legend Period / Fertile days / Ovulation; one 8 px dash per day, tinted by day type, sharing one scale; today is an outlined dash; mirrored in RTL.
- Period length: average + mark, then one rounded gradient bar per period (rosehip → rose, 10 days = full width) with "N days".
- Ranked lists: a 6 px rose bar under each row, proportional to the top item.
- Report for a doctor and Ask LUMA: white → blush action cards with 3D art and a full-width wine button.
- Report preview: A4 sheets (595 × 842, white, soft shadow) scaled to the screen; header (mark, LUMA, created date, "Cycle report", name, covered dates); page 1 has the summary tiles, trend chart and cycles table (lengths outside the range in wine with •); page 2 has the most logged symptoms and moods with bars and "N times · cycle days a–b" (10th–90th percentile); each page has a footer disclaimer and "1 of 2". "Share PDF" renders each page at 2.5× and builds an A4 PDF (the `pdf` package) through the share sheet, so every language prints as shown. The page ignores the phone's text size.

## 27. Toasts (2026-12-02)

- One component for every confirmation or warning: `showLumaToast(context, text, kind:)` (or `LumaToaster.of(context)` captured before an `await`). There are no Material snackbars.
- A frosted pill (white 90 %, blur 20, white rim, wine shadow, radius 22) drops in under the status bar, above sheets, at most 520 wide. On the leading side is a 30 px tinted disc with a Phosphor fill icon: success = check in the success green, info = ⓘ in wine, error = warning in the error red. The label is wine, at most 3 lines.
- It enters by sliding down with a fade (340 ms easeOutCubic; fade only with reduced motion) and leaves after 2.6 s + 0.12 s per word (6 s max), on tap, or on an upward swipe. A new toast replaces the current one. Haptics: light for success, selection for info, medium for error. It is announced as a live region.

### 27.1 Compact capsule (2026-12-10)

Replaces the full-width frosted pill. Mobbin references: Lyft, Alta and Replika (short top toasts).
- A white capsule (94 %, blur 24, hairline wine rim 10 %) **hugs its text** and is centred under the status bar, at most 420 wide. Text is 15 / w600 wine, at most 2 lines.
- Shadow: wine 12 % blur 30 y 12, plus a 6 % contact shadow at blur 3 y 1.
- A 30 px solid disc sits on the leading side:
  - success: rose `#F5AFC5` with a wine check (21);
  - info: blush `#F8E3EA` with a serif wine "i";
  - error: the error red with a serif white "!".
  - It never shows a circle inside a circle.
- Motion: 420 ms. It slides 28 px down and scales from 0.86 to 1 with easeOutBack (a small spring), and fades in over the first 60 %. With reduced motion it only fades. The exit, timing, haptics and live region are unchanged.

## 28. Pregnancy mode (Flo's week by week, LUMA look, 2026-12-03)

- The convention is completed weeks + days ("Week 12, day 3" = 12+3), counted from the due date (day 280). The trimesters are < 14, < 28 and 28+.
- Today: a 248 px disc (white → blush radial, wine shadow) with an 8 px 40-week ring (rose-soft track, rose → wine sweep, animated 900 ms; instant with reduced motion). Inside it: the size fruit (system emoji), "Week N, day D" (Fraunces 22) and the trimester. Under it: "About the size of {fruit}" (with the article in each language), "about X cm · Y g/kg", frosted pills "N days to go" and "Due {date}", "See this week" (primary) and "Change week or due date" (text). With no due date, a card ("Follow your pregnancy week by week" + "Add week or due date"). After week 42, a gentle "due date has passed" card.
- Week wheel (glass sheet): "Select your pregnancy week", a CupertinoPicker 1–42 with a rose-soft selection band, Save; "I know my due date" opens the date picker.
- Week page (`SettingsPage`): a 4–42 strip of 48 px circles (selected = wine, the current week = wine ring); a size card; frosted sections Your baby / Your body / Tip for this week with 3D art; a red-tinted "When to call for help" card; "Ask LUMA" with the week's question. The texts are grouped in 11 stages (weeks 0–5, 6–8, 9–12, 13–16, 17–20, 21–24, 25–28, 29–32, 33–36, 37–40, 41+). Sizes are approximate, commonly cited figures.
- The "This week" story (baby, body, tip, when to call) leads the daily insights in pregnancy. The AI context gets `pregnancyWeek`.

## 29. Trying to conceive (2026-12-03)

- Today (TTC goal, not in energy mode): one white → lilac card under the shortcuts, with 3D art, a title, a body and one button, following the cycle: "Fertile window in N days" → "Your fertile window is open" (with the ovulation tests count, or "Positive on {date}: ovulation within 1–2 days (estimate)") → "Time for a pregnancy test in N days" (reliable from the day the period is due) → "You can take a pregnancy test now". A positive or faint pregnancy test this cycle shows "A positive pregnancy test?" + "Switch to pregnancy mode" (sets the goal, opens the week wheel).
- Strip reader (glass sheet from the Tests card, "Read my strip"): a drawn strip (rose handle, a test line whose opacity follows the slider, a fixed wine control line, always LTR), a slider, and a live sentence: < 0.4 negative, < 0.85 "almost as dark: surge may be starting" (stored as Unclear), ≥ 0.85 positive (24–36 h). Done fills the ovulation result.

## 30. LUMA's own conversations in Messages (2026-12-03)

- "FROM LUMA" (a `SettingsSection` between the Ask card and the shortcuts): threads built locally from the data, with no AI call. They are: the current phase (dated when it began), check-ins for symptoms logged today or yesterday (8 core symptoms, one each), the pregnancy week, and "test now" in TTC. A row has a 44 px rose disc with 3D art, the title (heavier when unread), the date (Today / Yesterday / date), a 2-line preview and a rose unread dot. Read state is saved per thread id (`readThreads`, the last 200).
- Thread page: back disc, art disc and title (titleSmall); LUMA bubbles arrive one by one every 750 ms with a "LUMA is typing…" pill (all at once with reduced motion). Symptom check-ins ask "How strong is it today?" with Mild / Strong / Very strong outline pills; the answer echoes as her wine bubble, then LUMA replies (very strong = contact a doctor; otherwise a tip for that symptom). It ends with "Ask LUMA more" (opens Ask with the matching question) and "Thanks".
- The g1455 glass tab bar has no badge, so the unread dot lives in the list only.

## 31. Notifications centre (2026-12-03)

- Today's header: avatar · "December 3" (MMMMd, so four controls fit) · bell · calendar. The bell is a 42 px clear-glass disc. When something is new, an 11 px rose dot with a white rim sits at its top-end corner, and the tooltip / VoiceOver label reads "Notifications, N new".
- The page (`SettingsPage` "Notifications") lists:
  - NEW and EARLIER: LUMA's conversations (same art and titles as Messages) plus today's notices, in full words because the in-app list is private. The notices are: period may start soon (1–3 days), has your period started? (due or late, not on a period), fertile window starts today, how do you feel today? (check-in reminder on, its time passed, nothing logged), pill reminder (on, time passed, no pill logged). Each row has a 44 px rose art disc, the title (heavier when new), the date, a 3-line body and a rose dot.
  - COMING UP: next period (estimate), fertile window start, reminder times, and "Reminder settings".
- Taps: conversation → thread; period soon / fertile → Calendar tab; has it started → period start picker; check-in → day sheet (mood first); pill → day sheet.
- Notices are saved as read once the page has been seen (they still show as NEW during that visit); conversations are read when opened. Empty: pink bell art + "You're all caught up."

## 32. Account & backup (2026-12-03)

- Optional. LUMA works fully without an account; the phone stays the source of truth. Entry point: Settings → Privacy & data → "Account & backup" (subtitle: "Back up your data" or "Signed in as …").
- Signed out: a white → blush hero (rose shield art, "Keep your data safe", why, and "Only your account can read your backup…"). Then "Continue with Apple" (black pill, iOS, only when `APPLE_SIGN_IN=true`) and "Continue with Google" (white pill, only when `GOOGLE_WEB_CLIENT_ID` is set), an "or" divider, a frosted email field and "Email me a sign-in link". Sent state: "Check your email" + the address, "Send again" with a 60 s countdown, "Use another email". The link (`lumaapp://auth-callback`) opens the app and signs in. The free Supabase plan can't change email templates, so the app uses the default magic-link email, not a code.
- Signed in: an account card ("Signed in as …"), then a BACKUP section (status: "Last backup: Dec 3 10:42" / "Backing up…" / failed in red; an automatic backup switch, on by default, a few seconds after each change; "Back up now"; "Restore from backup" with a confirmation sheet), then "Sign out" ("Your data stays on this phone") and "Delete account" (red; a confirmation sheet; deletes the account and its backup; the phone keeps its data).
- At sign-in: with no backup, this phone is backed up. With a backup and an empty phone, it is restored. When both have data, a glass sheet asks: "Use the backup" / "Keep this phone's data" (the backup will be replaced).
- Backend: `public.backups` (one row per user, jsonb snapshot of every saved key with its type, format, updated_at; RLS: own row only; 2 MB cap). `public.delete_my_account()` is SECURITY DEFINER, only for `authenticated`, and deletes the caller from the JWT (cascade). A test fails if a new saved key is missing from `backupKeys`. The older `profiles` / `period_starts` / `day_logs` tables are unused (empty).

## 33. Home-screen widget (2026-12-03)

- Small and medium widgets (iOS WidgetKit, Android AppWidget) on a wine → rose diagonal gradient, corner radius 24 on Android (the system radius on iOS). Content: "LUMA" (11 pt, letter-spaced, blush), then the big line (serif bold 26/32, white: "Day 18", or "Week 12, day 3" in pregnancy), the phase (blush, up to 2 lines) and the next-period line (white bold: "Period in 10 days" / "Period may start today" / "Period · day 2" / "Period 3 days late"). Pregnancy adds the size fruit emoji at the top end. A tap opens the app.
- The app writes the next 14 days, already translated, into `luma_widget` (iOS App Group `group.com.example.cycleApp`, Android home_widget prefs). The widget picks today's entry and moves to the next one at midnight. Days past the estimated period start are not guessed: after the last known day it shows "Open LUMA to update". With no data: "Open LUMA to log your period".
- Discreet (the reminders' "discreet" setting, on by default): no phase and never the word period ("Next in 10 days").
- iOS: target `LumaWidget` (Swift, iOS 15+, version from Flutter's Generated.xcconfig, App Group entitlement in both targets, embedded before "Thin Binary"). Android: `LumaWidgetProvider` + `res/layout/luma_widget.xml`, refreshed hourly so midnight is picked up.

## 34. Symptom heads-up and check-in from the notification (2026-12-03)

- Heads-up: a symptom with a pattern (it came back at the same moment in at least 2 cycles; see section 25) gets a gentle notice the morning that moment starts again: period → the estimated start, before period → 4 days before it, fertile → the window start, after period → the end of the period. The push is a new reminder, "Symptom heads-up" (Reminders → cycle section, off by default like every reminder, at the cycle time, one at a time, id 13): "{symptom} may come back today" + "You often log it at this point in your cycle. Plan something gentle for yourself today." In discreet mode the title is "LUMA" and the body the gentle line. The notifications centre always shows it on the day (sparkles art), and a tap opens the day sheet.
- Check-in from the notification: the daily check-in reminder carries three buttons, "😊 Good · 😐 Okay · 😔 Low" (translated; iOS category `checkin`, Android actions). A tap adds happy / calm / sad to today's moods without opening LUMA (background isolate, `checkInInBackground`), keeping the period and everything else. When LUMA is open it logs live with a light haptic. The app reloads saved data when it comes back to the foreground.

## 35. Cycle in review (2026-12-03)

- For the first 10 days of a new cycle, the first card in "My daily insights" is "Your last cycle in review" (party art, apricot tint). It opens a Wrapped-style story with these slides: the cycle lasted N days (within the usual 21–35, or outside with "if it repeats, talk to a doctor"); the period lasted N days (only with flow logged); you logged N days; most logged symptom (with a count and an Ask LUMA nudge); most common mood; "Ready for a new cycle". The last slide offers Ask LUMA.

## 36. 7-day programs (2026-12-03)

- Two programs, "Sleep better before your period" (moon) and "Ease PMS naturally" (herb), each with 7 small steps. Advice shows "7-day programs" at the top while browsing: frosted tiles with a rose art disc, the name, and the description or "Day N of 7".
- Program page (`SettingsPage`): big art, 7-step progress bars, then step rows: done = wine disc with a check, today = white card with a rose border and the body text, later = locked. Buttons: Start the program / Mark today as done / Done for today / Program complete 🎉 + Start again, and Stop the program.
- On Today, while a program runs, a frosted card sits before the daily insights: the program name, "Day N of 7", progress bars, today's step and "Mark today as done" (a toast confirms). It's one step per calendar day; a missed day never resets the program. Saved and backed up (`programId`, `programDone`).

## 37. Weekly AI report (Premium, 2026-12-03)

- An Insights card before "Report for a doctor": sparkles art, "Your weekly report" and a wine → rose "Premium" pill. Free users see what it does and "See Premium". Premium users get "Write my report" (AI consent first, a spinner while writing), then the report (selectable, "Week of {Monday}", "Written by AI from your logs… not medical advice", "Update the report"). It is kept for the current week only. With fewer than 2 logged days: "Log at least 2 days this week…". Errors are shown in plain words.
- The `ask` Edge Function has a `weekly` mode with its own prompt (90–160 words: an opening, what stood out linked to the phase, one tip, red flags) and a week block. Only counts and stored names are sent (logged days, period days, symptom and mood counts, average water), never notes.

## 38. Apple Health / Health Connect (2026-12-03)

- Read only: sleep (last night, from 6 pm), today's steps, and weight. Settings → Privacy & data → "Apple Health" / "Health Connect" (subtitle "Sleep, steps and weight" or "Connected"). The page shows a heart art with why, then "Connect"; once connected: Connected, sleep, steps, Disconnect (red) and "To remove access completely, open your phone's Health settings". Unavailable or denied are explained in plain words.
- When connected, Today shows a frosted "From your health data" card ("7 h 12 min sleep · 5,230 steps"). Weights from the last 14 days are added to the daily log on days that have none (the user's own values are never overwritten; values outside 20–250 kg are ignored). It refreshes at launch and on resume. Device-only (not backed up).
- Native: iOS HealthKit entitlement + NSHealthShare/UpdateUsageDescription; Android Health Connect read permissions, rationale intent, permission-usage alias, `FlutterFragmentActivity`, minSdk 26. `health` is pinned to 13.2.1 and `share_plus` to 12 (see LESSONS.md).

## 39. Paywall v2 (2026-12-03)
Reference: Mobbin "How your free trial works" screens (Headspace, Blinkist, Structured, Strava). Petaly look, not copied.
- Top: only a close button (end side). Emblem, headline, "tracking stays free" line.
- When the store confirms a free trial: headline "Try Petaly Premium free for N days" and a 3-step timeline in a frost card: Today (full access, free) → Any time (cancel in the App Store settings) → Day N (subscription starts at the real price). Petaly sends no trial reminder, so none is promised. No confirmed trial = no timeline, no "free" wording.
- Then "What's included" (3 benefits) and two plan cards; yearly carries a "Best value" pill.
- Bottom bar pinned (CTA, "No payment due today" only with a trial, one-line terms, Restore · Terms · Privacy). On screens shorter than 700 pt or with large text (above 1.3x) the bar scrolls with the page instead of pinning, so content is never squeezed out.

## 37. Advice editorial photography (2026-12-07)

Advice uses locally bundled, photorealistic editorial images in a warm blush,
cream and wine palette. Articles and guides select artwork by their stable ID,
so translated versions show the same subject. The featured card, article rows,
carousel and reader share the same image; the two seven-day programs use
matching sleep and self-care photography on Advice, Today and their detail
pages. Compact category filters use Phosphor icons. Images are decorative; article
and program labels remain the accessible names and their behavior is unchanged.

## 38. Calendar polish (2026-12-07)

Calendar uses a frosted month surface, a clearly labelled 44-point edit
period pill, and a compact header icon. The selected-day card remains directly
below the grid; when cycle estimates are available, a blush botanical summary
shows the next-period window and confidence before the existing statistics.
Pregnancy and energy modes do not show this prediction. Calendar bands,
selection, editing, accessibility labels and prediction calculations stay as
specified in section 19.

## 40. Direction v3: "editorial warmth + smart dashboard" (2026-12-08)

Chosen by the user: A (editorial: Bloom, 5 Minute Journal, Oura) + B (smart
dashboard with an AI coach: Google Health "Ask Coach", Bevel, Apple Health
Summary). References are from outside period trackers on purpose, so Petaly
never reads as a Flo clone. Wine/blush palette, Fraunces + Plus Jakarta Sans
and the petal ring stay: they are Petaly's identity.

Rules for every screen redesigned under v3:
- One hero card per screen (white frosted `LumaCard`, radius 24), then
  quieter cards. No more than one highlighted (blush) card on screen.
- Headlines: Fraunces via `AppText.editorial` (28) and `editorialSmall`
  (22). Eyebrows: `AppText.eyebrow` (sentence case, DESIGN.md 12). Body:
  Plus Jakarta. No emoji in new UI: Phosphor icons (Regular, Fill for the
  active state) or illustrations from `assets/illustrations`.
- The AI is a voice, not a widget: "Petaly's note" cards speak in one or two
  calm sentences and end with one action ("Ask Petaly").
- Actions: one primary (wine gradient), others secondary. Round icon actions
  are 56 pt with a caption under them.
- Motion: a screen's first frame rises in with `StaggerIn` (hero 0, note 1,
  actions 2), 420 ms ease-out, 70 ms stagger, never on rebuilds, off with
  reduce motion. Presses use `LumaPressable` (scale 0.96).

### 40.1 Today v3
Top to bottom: greeting header (date eyebrow, Fraunces "Good evening, Sara",
avatar, bell, calendar), week strip, **cycle hero card** (petal ring 216 pt,
status in `editorialSmall`, estimate line + badge, the day's actions in a row
inside the card), **Petaly's note** (sparkle eyebrow + phase badge, the phase
hint in `AppText.lead`, one full-width secondary button with the day's
question that opens Ask), then the rest as before (programs, daily insights,
next period, plan, estimates, my cycles, patterns). Pregnancy keeps its own
hero; energy mode shows the note without a phase.

### 40.2 Icons: integrated duotone glyphs

- No 3D emoji or glossy sticker art. `LumaEmoji(key)` draws a Phosphor Duotone glyph in wine (#5A1F3D family) with a rose duotone layer, on a soft blush disc at 32 pt and up, bare below that.
- Onboarding hero marks (`RefEmojiArt`, glyph-mapped `RefArt`) use the same glyph inside fading rings with one small sparkle.
- New keys go in `LumaEmoji.glyphs`; unknown keys fall back to `sparkle`.

### 40.3 Painted scenes

- Soft gouache scenes of the same Petaly woman (character reference `assets/illustrations/ref_woman.png`), palette wine/rose/blush/cream, no outlines, no 3D.
- Files: `assets/illustrations/scene_<name>.webp` (today, ask, premium, empty, insights), 1024 px max, with an elliptical alpha fade baked in so they melt into the page. Sources live in `design/scenes_src/` (not in git).
- Use `LumaScene(name, height:)`. Never wrap scenes in `ShaderMask`: it makes `pumpAndSettle` time out in widget tests.
- Placements: Today Petaly's note (96x120, still), Premium hero (210), Ask empty state (170), Insights not-enough-data card (150), Notifications empty (150).

## 41. Today v4 (2026-12-08)

References (Mobbin): Stardust and Ultrahuman (hero ring on the page, serif countdown), Clue (status under the ring), Oura (cycle-day insight with an Ask button), 5 Minute Journal (one-tap mood faces), Bevel (persistent "Ask anything" field). No Flo patterns.

Order, top to bottom:
1. Header: date eyebrow + Fraunces greeting on the start side; bell, calendar, avatar (last) as 46 pt round buttons on the end side.
2. Week strip: today is a filled wine disc with white number.
3. Hero, no card: PetalRing 248, status in Fraunces 25, sub + Estimate badge, then the three round shortcuts, then the phase track (4 short labels, today's bar lit and taller).
4. Insight card: eyebrow "Cycle day N", phase hint in lead style, small `scene_today`, secondary button "Ask Petaly why" (asks the day's question). No phase badge here: the track already names it.
5. "How do you feel today?" card: five faces (happy, calm, low, anxious, irritable), 48 pt discs; one tap toggles the mood for today, "Saved for today" appears; the day sheet still holds the full list.
6. The rest as before (daily insights, next period, plan, cycles, patterns).
7. "Ask Petaly anything" pill floats 8 pt above the tab bar on Today, with a blush fade under it; the list reserves dockHeight + lg at the bottom.

## 42. Calendar v3 (2026-12-09)

References (Mobbin): Apple Health cycle (clean white month card, estimates read lighter), Amie and Joi (month title on the start side with the year lighter, round chevrons on the end side), Stardust and Fitbit (a selected-day panel with "Cycle day N" and one clear log action), Ultrahuman (one compact legend line). No Flo patterns.

Same language as Today v4: Fraunces for the one line that matters, white `LumaCard` surfaces, 46 pt round buttons, no frosted "ledge" shadows.

Order, top to bottom:
1. Header: eyebrow "Cycle day N · phase" (or nothing without data) and the Fraunces title "Calendar" on the start side; a compact Month / Year segmented control on the end side. No icon disc, no "Today" pill.
2. Month card (`LumaCard`): month name in Fraunces 22 with the year in plum-soft, then "Today" (only when another month or day is shown) and the previous / next round buttons. Then the grid (bands unchanged: period capsule, dashed predicted, lilac fertile, iris ovulation, wine ring today, wine disc selected). Under a hairline, the legend as one wrapping line of short labels (Period, Predicted, Fertile, Ovulation, May start) and one caption saying these are estimates.
3. Selected-day panel (`LumaCard`): eyebrow with the date ("Today · Wed, Dec 9"), Fraunces "Cycle day N" (or the date when there is no cycle day), phase badge on the end side, logged chips or "Nothing logged", then one row of actions: "Log this day" / "Edit this day" (primary, filled) and "Edit period" (secondary, tinted). Future days show only "Edit period".
4. Next period (`LumaCard`): rose disc with a drop, "Next period" eyebrow, range in Fraunces, confidence caption.
5. Stats: two `LumaCard` tiles, values in Fraunces.
6. Footer hint.
Edit-period mode keeps its current flow (tap days, Done / Cancel) inside the month card.

## 43. Icons v2: Iconsax SVG (2026-12-09)

Same family as the developer's other apps (Nodo, Doxygene): Iconsax, as SVG files.

- Files: `assets/icons/{linear,bold,bulk}/<name>.svg`, 24 x 24, black, tinted at draw time. Source and licence (Iconsax free, MIT) in `assets/icons/README.md`; regenerate with `tool/export_icons.py`.
- Health icons Iconsax free lacks are drawn for Petaly on the same grid (stroke 1.5, round ends): flower, pill, test tube, baby, bandaid, walk, bed, thermometer, leaf, waves, cookie, scale, fork and knife, anxious and angry faces. Linear and bulk only; `bold` falls back to bulk.
- Code: `LumaIcon(Ix.calendar, size:, color:)` behaves like `Icon` (IconTheme defaults, keeps its size inside a bigger box). `Ix.bold('drop')` / `icon.asBold` for selected states, `Ix.bulk('drop')` / `icon.asBulk` for marks on soft discs. Chevrons and arrows mirror in RTL.
- Styles: linear everywhere by default; the tab bar shows the selected tab in bold; filled drops (period) use bold.
- Tabs: Today = home, Calendar = calendar, Insights = trend_up, Advice = book, Messages = message.
- Every screen is on Iconsax (2026-12-09); `phosphor_icons` is removed. Shared components (`LumaButton`, `LumaIconButton`, `LumaIconBadge`, `LumaEmoji`) take `icon: Ix`. Credits: "Icons: Iconsax (MIT)" plus original Petaly icons.
- More icons drawn for Petaly (symptoms): brain, spiral, fire, toilet, wine, bike; `notification_slash` is the Iconsax bell with a slash. Constants in `Ix` are generated from the files.

## 44. Today: body cards in "My daily insights" (2026-12-09)

The row now tells you something about your own day instead of linking out.

- Order: Logged today, last-cycle recap (when there is one), then **Energy**, **Sleep**, **Mood**, then the phase stories. Guides/Patterns link cards show only when there is no story at all.
- Body card (138 wide, same as every card in the row): diagonal gradient from the card's tint (energy peach `#F6C9A8`, sleep lilac `#D9CCF0`, mood rose `#F6C6D6`), white 36pt disc with a 20pt bulk icon, label in caption plumSoft, value in `editorialSmall` 18, then a 5-pill level bar (energy and sleep). Mood has no bar; a 13pt spacer keeps the value on the same line as its neighbours.
- Value: from today's log first (energetic mood → energy 5; Fatigue → 1; Insomnia → sleep 1; Poor sleep → 2; first logged mood other than energetic → mood), with a check icon top right and "from your log" in the screen-reader label. Otherwise the typical value for the phase (period, follicular, fertile/ovulation, luteal), worded as "many people…" in the story.
- Tap opens a two-slide story (what it means + "this is an estimate") with an Ask Petaly question. Ids `body-<key>-<phase group>`, so the unseen rose ring comes back when the phase changes.
- Mood card header: "Saved for today" sits under the title with a small check, never beside it (French and German titles need the full width).
- Badges (`LumaIconBadge`) draw the linear icon in plum; bulk icons read as dark blobs at 24pt.

## 45. Insights v3 (2026-12-09)

References (Mobbin, never Flo): Bevel's trend rows (one big number + a plain status), WHOOP's "Your typical cycle" stat strip, 5 Minute Journal and Bloom for an editorial, calm stats page. Goal: shorter, more personal, fewer big buttons.

Order:
1. **Header** like Calendar v3: eyebrow "Based on N cycles you logged" (caption, plumSoft), title "Insights" in `AppText.editorial`.
2. **Your typical cycle** (hero LumaCard):
   - Three equal tiles in an `IntrinsicHeight` row (Cycle / Period / Variation). Each tile: short label (caption), number in `AppText.editorial` + unit in caption ("28 days", "±2 days"), RangeMark under it, small info icon top end. Tapping a tile opens the same explanation sheet (full label as title). Variation with fewer than 3 cycles shows "—" and "Needs 3 cycles".
   - Phase ribbon "Your cycle at a glance": one 14pt bar split by days (period rosehip, follicular apricot, fertile lilac, ovulation day iris, luteal sage), 2pt gaps, start-day numbers under each part and the last day at the end, a plum "Today" pin above the current cycle day. Time runs left to right in every language. Legend below. Caption: from your average cycle; fertile days and ovulation are estimates.
   - Ranges note caption at the end.
3. Empty state (fewer than 2 periods) as before.
4. **Cycle trends** and **Your cycles** history, unchanged.
5. **How you feel across your cycle** (new, free): one row per phase (period, follicular, ovulation window, luteal): colour dot + phase name, the most logged mood with its icon in a rose disc, and the most logged symptom under it in caption. Counted from the user's own logs, phase of each logged day worked out from the real starts. Empty until 3 logged days have a mood or symptom, then rows with no data say "Nothing logged yet". Text button "Ask Petaly about my pattern".
6. Period length, symptom patterns (Premium), unchanged.
7. **Most logged**: one card, segmented Symptoms | Moods, top 5 with bars (replaces two cards).
8. Weekly report card, unchanged.
9. **Go further**: one LumaCard with two list rows (icon badge, title, one-line body, chevron): Report for a doctor (Premium pill, opens the paywall when locked) and Ask Petaly. Replaces two tall CTA cards.

## 46. Insights charts (2026-12-09)

References (Mobbin): Clue "Your typical cycle" feeling strips, WHOOP "Your symptoms" ticks across cycles, Visible trend bars, Bloom / 5 Minute Journal mood curve, Cleo blurred chart under a lock. Code: `widgets/insight_charts.dart`, data `domain/services/chart_data.dart`.

- **Cycle trends (free)**: one rounded bar per complete cycle (oldest first), length on top, start date under it, usual range 21–35 as a soft rose band with its limits on the start side. Latest bar wine, earlier ones rose, outside the range iris.
- **Mood over time (free)**: last 30 days. Each logged mood scored 1–5 (bright 5, calm 4, sensitive 3, mixed/anxious/irritable 2, low 1); each logged day drawn at the average of the days within ±2 so the line shows the trend; wine 2.5pt line, rose fill fading down, dashed guides with happy / calm / low icons on the start side, the day's phase as a thin strip under it, first date and "Today" below. Shows nothing but a plain sentence until 3 days have a mood.
- **When your feelings show up (Premium)**: Clue-like. The average cycle as a thin phase strip (axis 1 … cycle day … N), then the 4 most logged moods/symptoms, each a row of day cells from pale rose (rarely) to wine (often), with "N logs". Legend Rarely → Often.
- **Your symptoms, cycle by cycle (Premium)**: WHOOP-like. The last 3 cycles joined left to right (dates, "Now" for the current one), day-type strip, then the 4 most logged symptoms as a dotted baseline with a wine tick on each logged day and a faint line at each cycle start.
- **Locked**: `PremiumLock` blurs the user's own chart (sigma 6, decal) and centres one `LumaButton` "See with Premium" (unlock icon) that opens the paywall. The card title keeps a Premium pill. With no data the card shows its empty sentence instead (nothing to blur).
- Charts run left to right in every language (RTL included). Each chart has one screen-reader summary.
- The "My symptom patterns" card stays on Today only; on Insights the two Premium charts replace it.
- Every button on these screens is a `LumaButton` (Open calendar, plan Done, See all included).

## 47. Style v5: "quiet journal" (2026-12-09, not committed yet)

Reference: 5 Minute Journal on Mobbin (home, entry, onboarding, settings). We take its **language**, not its assets: a calm editorial serif, small letter-spaced overlines, flat pill buttons, white soft cards, white pill answers with a radio. Petaly keeps its own palette (wine, blush, petal white), its icons and its copy. Their serif is commercial, so titles use **Newsreader** (SIL OFL, Production Type), bundled as static instances (opsz 36 for titles, 72 for display).

Type (`AppText`):
- `display` NewsreaderDisplay 56 / 400, tracking -1.2. `bigNumber` same family 64 / 400.
- `hero` NewsreaderDisplay 32 / 500, line 38, tracking -0.7, wine. `headline`, `editorial` NewsreaderDisplay 30 / 500, tracking -0.6, wine. `stat` NewsreaderDisplay 34 / 500.
- `title` Newsreader 22 / 500, tracking -0.3, wine. `editorialSmall` Newsreader 22 / 500. `titleSmall` (card titles) Newsreader 19 / 500, line 24, tracking -0.2.
- New `overline`: Plus Jakarta Sans 11.5 / 600, tracking 1.1, plumMuted, always written in capitals (`toUpperCase()`); for the small label above a screen title or a list section ("TUESDAY 9 DECEMBER", "BASED ON 4 CYCLES").
- Body, labels and captions stay Plus Jakarta Sans. Arabic falls back to the system font, as before.

Buttons (`LumaButton`):
- Primary: flat wine pill (`AppColors.primary`, no gradient, no rim), 56 tall, white semibold label, a barely-there shadow (wine 16 %, blur 16, y 6, spread -6). No trailing arrow by default (`arrow: true` only where the button moves forward through a flow and the arrow helps).
- Secondary: soft blush-grey fill (`AppColors.tile`), no border, plum label.
- Text: wine label, no fill.
- Press: scale 0.97 and 85 % opacity (LumaPressable), as before.

Icon buttons (`LumaIconButton`): solid white 44 disc with a soft shadow (wine 10 %, blur 14, y 4), wine icon.

Cards (`LumaCard`): white, continuous corners 24, **no hairline**, one soft wide shadow (wine 6 %, blur 30, y 10, spread -4). Highlighted cards keep the primarySoft fill.

Answers (`LumaChoiceTile`): white rounded tile (radius 22, min 60), soft shadow, leading icon or art, label in Plus Jakarta Sans 16 / 500, a trailing radio (single) or check (multi). Selected: 1.5 wine border and a filled wine radio with a white check; the tile stays white (no berry fill, no white text).

Segmented controls: blush-grey track, white thumb with a soft shadow.

Screen headers: overline (capitals) above an editorial title, left aligned (Today greeting, Calendar, Insights, Advice, Messages where they have one).

Motion: unchanged timings; selection radios scale in with easeOutBack; press feedback on every tappable.

## 48. Style v6: "native calm" (2026-12-09, decided with the user)

Goal: the quality iOS users expect from a premium app. Petaly keeps its identity (wine, blush, petal ring, Newsreader, the 3D pink art); everything around it becomes calmer and more native. Decisions by the user: calm background with pink accents, SF Pro + Newsreader, dark mode that follows the iPhone, foundation first then screen by screen.

### 48.1 Colour: calm surfaces, colour only where it means something
- Background: warm off-white `#FAF7F7` (light) on every tab, no blush wash or gradient behind content. The wash stays only on onboarding, the splash and the paywall (moments, not daily screens).
- Cards: white, radius 22 (continuous), no border, one soft shadow (wine 5 %, blur 24, y 8, spread -6). One style everywhere.
- Colour is reserved for: cycle data (phase colours, period days, the ring), the one primary button of a screen, selected states, and illustrations. Chips, secondary buttons and segmented tracks use neutral fills (`tile`), not pink.
- At most one tinted "highlight" card per screen (`primarySoft`).

### 48.2 Dark mode (follows the system setting)
- Background `#151014` (deep plum black), cards `#221A20`, raised `#2C2229`, separators `#3A2E36`.
- Text: primary `#F6EEF2`, secondary `#BDAEB8`, muted `#9C8C97` (all ≥ 4.5:1 on cards).
- Wine becomes a lighter rose-wine for text and icons (`#E79BBB`); the primary button keeps a wine fill `#9A3D67` with white text (≥ 4.5:1).
- Phase fills keep their hue, slightly deeper and less bright; on-fill text colours are checked per fill.
- Illustrations keep their own background tile so they never float on black.
- Every colour comes from `AppColors`; no `Color(0x…)`, `Colors.white` or `Colors.black` in screens.

### 48.3 Type: SF Pro for reading, Newsreader for moments
- Body, labels, buttons, lists, captions: the system font (SF Pro on iPhone, Roboto on Android), so Dynamic Type and the native feel work as users expect.
- Newsreader stays for: screen large titles, the greeting, the big numbers (cycle day, stats, dates in cards) and card titles.
- Sizes follow iOS text styles: body 17, callout 16, subhead 15, footnote 13, caption 12; large title 34.

### 48.4 Navigation and structure (screen pass)
- Every tab: an iOS large title (Newsreader 34) that collapses into a small centred title in a translucent bar while scrolling.
- The floating "Ask Petaly" bar lives on Today only, inside the page flow, never covering content.
- Today gets shorter: ring + status + primary action, then at most 4 cards.
- Sheets: iOS detents with a grabber; haptics on selection and on saving.

### 48.5 Order of work
1. Colour and text tokens become switchable (no visual change). 2. Light v6 tokens, cards, SF Pro. 3. Dark palette, every hard-coded colour moved into `AppColors`. 4. Screens: Today, Calendar, Insights, Advice, Messages, day log, Ask, Settings, onboarding. Screenshots in light and dark after each step.

## 49. Style v7: back to pink (2026-12-09)

The owner rejected the calm off-white of §48 and reconfirmed the pink mockups
as the source of truth. §48 keeps only its code structure (AppPalette getters,
SF Pro body on iOS); its colours and flat cards are replaced by this section.

- Background: `BlushBackground` (pink gradient with soft blobs) behind every
  main screen, including the tab shell.
- Cards (`LumaCard`, `lumaFrost`): frosted white `AppShadows.frostFill`
  (0xD9FFFFFF), white rim `frostRim` (0xE6FFFFFF), soft pink glow
  (0x147A2E52, blur 24, y 10).
- Cream 0xFFFFFAFA, tile 0xFFF7F0F2.
- Flowers: pink flowering branches in the screen corners (`FlowerCorners`,
  part of `BlushBackground`; chat screens pass `flowers: false`), plus
  `FlowerDecor('<name>')` for card sprigs, bouquet, lotus and dividers. Files
  in `assets/decor/`, prompts in `codex-task/11_FLOWER_DECOR_PROMPTS.md`.
  A flower shows only once its name is in `LumaDecor.available`.

### 49.1 Where each flower goes (2026-12-10)

- `corner_top_right`, `corner_bottom_left`: `BlushBackground` (all main screens, not chat).
- `card_sprig`: `LumaCard(sprig:)` on Today's Next period card and Insights' Your typical cycle.
- `card_sprig_small`: Petaly's note on Today.
- `lotus`: the selected-day card on Calendar.
- `single_bloom`: the Today link rows (Cycle history).
- `bouquet`: Advice empty states (replaces the icon).
- `petals_scatter`: Premium screen, over the wash.
- `branch_divider` (`FlowerDivider`): end of Insights, Settings footer.

At most one card sprig per screen region; never on chat bubbles or inputs.

### 49.2 Premium buttons (2026-12-10)

- Primary `LumaButton`: glossy wine pill (gradient #9C4A73 → #7A2E52 → #65203F), thin white rim at 20%, top sheen (`LumaGloss.sheen`), wine + rose glow (`LumaGloss.wineGlow`). Label: `AppText.button` (Newsreader, see 49.3).
- Secondary: pearl pill (`LumaGloss.pearl`, white → #FCEEF3), white rim, pink glow, wine label.
- Today action discs: the day's action is a glossy wine disc; the others are pearl discs with a 1.5 white rim, pink glow and a wine icon.

### 49.3 Buttons and chips in Newsreader (owner decision, 2026-12-10)

The owner compared SF Pro and Newsreader side by side and chose Newsreader for every button and chip, so a screen reads in the same voice as its dates and titles.
- `AppText.button`: Newsreader 500, 19, even leading (LumaButton primary and secondary).
- `AppText.chip`: Newsreader 500, 16.5 (LumaButton.text, LogChip at 16, ChoiceChip theme, AdviceChip at 15.5).
- Today plan rows keep `AppText.titleSmall` (Newsreader).
- Sentences, explanations and captions stay in SF Pro (`AppText.body`) for reading.

### 49.4 Owner changes (2026-12-10)

- Corner flowers stay on the background (owner asked to keep them; the request was about button colour).
- Secondary `LumaButton` looks like the Ask suggestions: frosted fill, white rim, card shadow, corners 18, icon in a rose circle (`LumaGloss.roseSoft`), wine label (#5A1F3D) in Newsreader. The primary button stays glossy wine so the main action stands out.

### 49.5 Flat pink buttons (owner decision, 2026-12-10)

Replaces the glossy wine of 49.2 and the frosted secondary of 49.4. Reference shown by the owner: clean modern flat pills (AllTrails "Back / Apply"), in Petaly's pinks, nothing dark.
- Primary: flat `LumaGloss.rose` #F5AFC5, wine ink `LumaGloss.ink` #5A1F3D, stadium, no shadow, no gloss.
- Secondary: flat `LumaGloss.blush` #F8E3EA, wine ink.
- Today action discs: rose for the day's action, blush for the others, wine icons.
- Also rose: "Read" pill, selected Advice chip, the Ask send buttons (blush when empty).
- Labels stay Newsreader (49.3).
- Today week strip: today = rose disc with a 1.5 wine ring, period days = soft pink #F9D3DD, wine numbers (no dark fills).

## 50. Confirm dialog (2026-12-10)

`showLumaConfirm(context:, title:, body:, action:, cancel:, destructive:, icon:)` returns a `Future<bool>`. It is the only way to ask "are you sure?". Reference: AllTrails "Are you sure?", in Petaly colours.

- The page behind blurs (8) and is tinted wine `#3A1428` at 28 %.
- Card:
  - centred, 28 px from the edges, at most 380 wide;
  - radius 34, white 90 %, blur 30, white rim;
  - wine shadow at 20 %, blur 50, y 24.
- Content, from top to bottom:
  - A 58 px icon disc, tinted at 12 % (trash in the error red when destructive, otherwise the given icon in wine). It springs in after the card with elasticOut.
  - The title in Newsreader hero 26, wine, centred.
  - The body in body style, muted, centred.
- Buttons:
  - **Destructive:** Cancel is the rose primary pill and the action is a red Newsreader text button under it, so a quick tap never erases anything.
  - **Not destructive:** the action is the pill and Cancel is the wine text button.
- Motion (380 ms): fades in and pops from 0.88 to 1 with easeOutBack. With reduced motion it only fades.
- Dismissing: a tap outside or the back gesture means Cancel.
- Haptics: medium when a destructive dialog opens, heavy when the destructive action is confirmed.
- Used for: deleting all data, deleting the account, and restoring a backup.

## 51. Paywall v3 (2026-12-10)

The layout follows the best Mobbin paywalls: Headspace (plan toggle), 5 Minute Journal and Buddy (trial timeline on a coloured track), Monarch and Blinkist (price clarity). The colours, words and art are Petaly's. Prices and plans are unchanged.

- The big illustration is gone, so the toggle, the price and the start of the timeline show on the first screen at 852 pt.
- Order, from top to bottom:
  - a "Petaly Premium" pill badge with `LumaMark`;
  - the headline (Newsreader hero 31, wine);
  - "Your cycle tracking stays free. Always.";
  - the Yearly / Monthly segmented pill. A rose thumb slides between the two (280 ms). Yearly carries a "BEST VALUE" tag. The labels scale down for large text;
  - the price line. The billed price is large (Newsreader 24) and "about $x/month" is small under it, as App Review 3.1.2 requires. It cross-fades and slides when the plan changes;
  - the trial timeline: one 34 px rose track from deep rose `#E07A98` to blush that fades out, with white icons on it and Newsreader step titles. The steps are the same honest three, with no reminder promised;
  - "What's included", with icons on blush squircle tiles.
- The sections rise in with `StaggerIn`.
- The bottom bar is pinned and frosted (blur 24, cream 85 %). It shows "No payment due today", the button, the small print, and Restore / Terms / Privacy.
- With no store plans it shows the retry and no price. Without a confirmed trial, no trial is promised. Both are as before.
