# codex-task: continue LUMA with Codex

This folder lets any coding agent (Codex, Claude, another one) continue the
LUMA app exactly where we stopped on **2026-12-01**, branch
`codex-continue-work`.

## How to use it (the owner)

0. Once per computer: connect Mobbin in Codex (`~/.codex/config.toml`, see
   [`06_TOOLS_AND_SKILLS.md`](06_TOOLS_AND_SKILLS.md)). Already done on the
   office Mac.
1. Open the `LUMA` repository in Codex, on branch `codex-continue-work`.
2. Copy everything inside the box in [`00_START_PROMPT.md`](00_START_PROMPT.md)
   and send it as the first message.
3. After that, just write **"continue"** (or "kmel"). Codex picks the next task
   from [`02_NEXT_TASKS.md`](02_NEXT_TASKS.md) and ticks it off when it is done.
4. For pictures (illustrations, avatars, app icon), open
   [`04_IMAGE_PROMPTS.md`](04_IMAGE_PROMPTS.md) and paste each prompt into
   the image tool you use. Save each result with the exact file name given.
5. Some choices are yours only (AI provider, app name, privacy policy URL…).
   They are listed in [`05_OWNER_DECISIONS.md`](05_OWNER_DECISIONS.md).
   Codex must stop and ask you before acting on them.

## Files

| File | What it is |
|---|---|
| `00_START_PROMPT.md` | The first message to give the agent |
| `01_STATE.md` | What is built, where we stopped, the architecture, the commands |
| `02_NEXT_TASKS.md` | The ordered to-do list, with "done when" checks |
| `03_DESIGN_RULES.md` | How every screen must look and move (LUMA style) |
| `04_IMAGE_PROMPTS.md` | Ready prompts for every illustration, avatar and the icon |
| `05_OWNER_DECISIONS.md` | Decisions the agent must ask the owner about |
| `06_TOOLS_AND_SKILLS.md` | Mobbin (how to connect and use it), the project skills, other MCPs, the visual standard |
| `07_PRODUCT_SPEC.md` | All the logic agreed so far: onboarding branches, predictions, log, calendar, reminders, data, money |

The long-form references stay where they are: `CLAUDE.md` (project rules),
`design/DESIGN.md` (full design system, sections 1–20), `LESSONS.md`
(mistakes not to repeat), `design/FLO_PAIN_POINTS.md` (what users dislike in
Flo and our answer).
