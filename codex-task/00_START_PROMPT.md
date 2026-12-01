# First message for the agent

Copy everything between the lines and send it as your first message.

---

You are continuing **LUMA**, a premium cycle-tracker app in Flutter (iOS +
Android), on the git branch `codex-continue-work`.

Before you write any code, read these files in this order:

1. `AGENTS.md` and `CLAUDE.md`: the project rules. They override your defaults.
2. `LESSONS.md`: mistakes that already happened. Do not repeat them.
3. `codex-task/01_STATE.md`: what exists and where we stopped.
4. `codex-task/07_PRODUCT_SPEC.md`: all the logic and rules we agreed on.
5. `codex-task/03_DESIGN_RULES.md`: how every screen must look and move.
6. `codex-task/06_TOOLS_AND_SKILLS.md`: Mobbin and the skills you must use.
7. `codex-task/02_NEXT_TASKS.md`: the ordered task list.

Then work like this:

- Take the **first unchecked task** in `codex-task/02_NEXT_TASKS.md`. If it
  needs a decision listed in `codex-task/05_OWNER_DECISIONS.md` that has no
  answer yet, stop and ask me that question in plain words (I read Darija,
  French or English), then move to the next task that does not need it.
- Design like a senior product designer: before building a screen, study
  real references with the **Mobbin** tools (connected as an MCP server; see
  `06_TOOLS_AND_SKILLS.md`), take the logic and structure, never the text or
  art, then design it in LUMA style with iOS buttons, glass, sheets, wheels
  and haptics.
- Use the project skills: open and follow `.claude/skills/<name>/SKILL.md`
  for the topic (always `luma-visual-qa` for UI; `ui-ux-pro-max`,
  `ios-hig-design`, `motion-principles`, `frontend-design` for design;
  `flutter-*` for code and tests).
- Make small changes. After each one run, with Flutter 3.47.5:
  `~/fvm/versions/3.47.5/bin/flutter analyze` (or `fvm flutter analyze`) and
  `flutter test`. Both must be clean before you go on. Add tests for new logic.
- After adding any plugin, also run `flutter build apk --debug` and
  `flutter build ios --simulator --debug`: analyze and tests do not catch
  native build failures.
- Every new screen follows `codex-task/03_DESIGN_RULES.md` and reuses the
  components in `lib/core/design_system/`. No default Material look.
- Check every UI change visually: render it with the real fonts (see "Visual
  check" in `03_DESIGN_RULES.md`), look at the images, fix what is off.
- When a task is done: tick it in `02_NEXT_TASKS.md`, add a short section to
  `design/DESIGN.md` if you added a screen or a pattern, and add one line to
  `LESSONS.md` for any bug or failed test you hit.
- Commit on `codex-continue-work` with a clear message after each finished
  task. Never push to `main`, never force-push, and never delete files without asking me.
- Never put secret keys in the app or in git. The app only gets
  `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` from `env/dev.json`
  (gitignored).
- At the end of each task, tell me in 3–6 short lines: what you did, how you
  checked it, and what is still missing. If something is not verified, say so.

When I say "continue" (or "kmel"), take the next unchecked task.

---
