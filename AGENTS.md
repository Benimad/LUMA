# Agent instructions (Codex and other agents)

Read `CLAUDE.md` first: its rules apply to every agent working on this repo
(order of work, decisions that belong to the owner, design rules, checks
after every change).

To continue the work, start from `codex-task/README.md` and the prompt in
`codex-task/00_START_PROMPT.md`. The task list is
`codex-task/02_NEXT_TASKS.md`.

Essentials:
- Flutter 3.47.5 (`fvm flutter …`). After every change: `flutter analyze`
  (clean) and `flutter test` (all pass).
- Work on the branch `codex-continue-work`. Never push to `main` or
  force-push. Commit after each finished task.
- Never commit secrets. The app only reads `env/dev.json` (gitignored):
  `SUPABASE_URL`, `SUPABASE_PUBLISHABLE_KEY`.
- Design is the priority: follow `codex-task/03_DESIGN_RULES.md` and
  `design/DESIGN.md`, reuse `lib/core/design_system/`, and check every UI
  change visually.
- Add one line to `LESSONS.md` after any bug or failed test.
- Study references with the Mobbin MCP before designing, and follow the
  project skills in `.claude/skills/` (see `codex-task/06_TOOLS_AND_SKILLS.md`).
  The agreed logic is in `codex-task/07_PRODUCT_SPEC.md`.
