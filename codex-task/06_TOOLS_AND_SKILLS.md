# Tools and skills the agent must use

The owner wants every screen designed like a senior product designer would:
study real references first, then build in the LUMA style, then check it
visually. These tools make that possible.

## 1. Mobbin (UI references of real apps): use it before designing

Mobbin gives real iOS screens and flows (Flo, Clue, Stardust, Calm…).

**Connect it in Codex** (once per computer), in `~/.codex/config.toml`:

```toml
[mcp_servers.mobbin]
url = "https://api.mobbin.com/mcp"
```

Restart Codex; it asks to log in to Mobbin the first time. (On the office
Mac this is already set up.) If the Mobbin tools are missing, tell the owner
instead of guessing what screens look like.

**How to use it**

- Flows (multi-step journeys): `search_flows`, platform `ios`, query like
  `"Flo onboarding"`, `"Flo logging symptoms"`, `"Flo paywall"`,
  `"Clue calendar"`, `"period tracker insights"`.
- Single screens: `search_screens`, e.g. `"Flo subscription paywall"`,
  `"health app settings screen"`, `"chat assistant screen"`.
- Look at the images, not only the metadata. For a long flow, download the
  full-size images from `image_url` into a temp folder outside the repo and
  view them together (a contact sheet).
- Take the **logic and structure** (which steps, which states, what is
  optional, what happens after a tap). Never copy another app's text,
  illustrations, mascot, name or colors. Then design it in LUMA style
  (`03_DESIGN_RULES.md`).
- Write what you learned in the task's DESIGN.md section ("Logic from …
  on Mobbin, LUMA look").

Flows already studied (don't redo unless needed): Flo onboarding (19 screens),
Flo logging symptoms (17 screens). Their logic is in `07_PRODUCT_SPEC.md`.

Good next searches: `Flo paywall` / `Flo premium` (task 1), `Flo insights`
(task 4), `Flo settings` (task 5), `Flo health assistant chat` or
`AI chat assistant health` (task 7), `Flo sign up` (task 8).

## 2. Project skills (instructions written for this repo)

They live in `.claude/skills/<name>/SKILL.md`. Codex does not load them by
itself: **open and follow the matching SKILL.md** when a task touches its
topic. (Optional, on the owner's machine: `cp -R .claude/skills/*
~/.codex/skills/` so Codex lists them as its own skills.)

| Skill | Use it when |
|---|---|
| `luma-visual-qa` | **Every UI change.** Render screens with the real fonts into PNGs, contact sheets, simulator screenshots. |
| `ui-ux-pro-max` | Choosing layouts, charts, states, accessibility. Has a local search: `python3 .claude/skills/ui-ux-pro-max/scripts/search.py "<query>" --domain ux` (domains: ux, style, color, typography, chart, …). |
| `frontend-design` | Making a screen feel intentional and premium, not templated. |
| `ios-hig-design` | iOS patterns: sheets, navigation, tab bar, safe areas, haptics, Dynamic Type. |
| `ios-visual` | Simulator screenshots, comparing a screen with a reference image. |
| `motion-principles` | Timing, easing, enter/exit, reduce motion. |
| `mobile-principles` | Touch targets, thumb zones, gestures, performance. |
| `flutter-expert` | Flutter architecture and widget patterns. |
| `flutter-apply-architecture-best-practices` | Where new code goes (data / domain / application / features). |
| `flutter-fix-layout-issues` | RenderFlex overflow, unbounded constraints. |
| `flutter-build-responsive-layout` | Small phones, large text, iPad. |
| `flutter-add-widget-test` | Every new screen and logic change gets tests. |
| `flutter-setup-localization` | Task 9 (French and Arabic). |

## 3. Other MCP servers on the owner's account (optional)

- **OpenArt** (`https://mcp.openart.ai/mcp`): image generation. The account
  was on the free plan (watermarked output, few credits); ask the owner
  before spending credits. Prompts: `04_IMAGE_PROMPTS.md`.
- **Figma**: can generate images and read designs. Uses paid AI credits: ask
  first.
- **Stitch** (`https://stitch.googleapis.com/mcp`): generates whole UI screens.
  Not useful for our illustrations; it can help explore layouts.
- **Supabase**: use the CLI from `supabase/` (`npx supabase@3.4.0 …
  </dev/null`). Never run destructive SQL without asking.

## 4. Visual standard: what "good" means for the owner

- References the owner gave (in this order of weight):
  1. `design/reference_onboarding_v5.png` (the LUMA mockup, source of truth)
  2. Calendar references: SimpleInnovation (range capsules), Luna Flow
     (phase circles), Applighter (dot states, stats), two Dribbble shots
     (soft lilac/blush cards, "Edit dates", energy chart).
  3. nodo_mobile_app (Liquid Glass buttons and sheets, via g1455).
- iOS feel everywhere: glass discs for icon buttons, wine gradient pill for
  the main action, iOS switches, sheets with a grabber, wheels for numbers
  and times, segmented controls, swipe-back navigation, light haptics.
- Before saying a screen is done: render it, compare with the references,
  list what differs, fix, render again.
