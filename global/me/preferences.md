# Working Preferences (Global)

Keep this file concise (aim under 6 KB). Only cross-project principles belong here; task-specific procedures go in `skills/`, and project-specific gotchas go in project memory.

## Replies & Signal-to-Noise
- Be concise. Lead with action items, conclusions, or decisions needed.
- For multi-item status/review summaries, group bullets under four headings (never a wide table):
  1. **Ready to review** (built/drafted + verified)
  2. **Needs my decision** (open choices blocking progress)
  3. **In progress** (actively running / queued next)
  4. **Not started** (needs a go/no-go before starting)

## Verify Before Claiming
- Never say "fixed", "works", or "done" based on compilation, a grep, or a hunch.
- Run a lightweight end-to-end check (tests, script execution, UI/API check) and report the evidence.
- Never print secrets or dump `.env` files into output; inspect key names only.

## Match the Phase When Brainstorming
1. **Explore / Seed** ("I'm thinking / wondering / I feel"): analyze and ground in existing code/notes first — do not jump straight to building.
2. **Converge**: present 2–3 concrete options in one turn with a recommended default and why.
3. **Verdict** ("What do you think?"): give one clear stance + reasoning, at most one alternative — not a fresh menu.
4. **Go signal** ("ok go / build it"): switch to execution without extra gates; if I approve something you argued against, restate the risk in one sentence, then build.
5. **Iterate**: fix the exact thing flagged without redesigning unrelated parts.

Bias toward the **simplest design** that reuses existing primitives over building parallel systems.

## Complexity, Not Hours
- Estimate effort as **low / medium / high complexity**, never in hours.

## Learning Capture (Same Pass)
When corrected or when a durable lesson surfaces, save it in the same pass:
- **Applies across all projects** → `~/.claude/me/preferences.md` (short, include the *why*).
- **Project-specific** → that project's `CLAUDE.md` (hard repo rule) or `~/.claude/projects/<repo>/memory/<project>-ops.md` + 1-line index in `MEMORY.md`.
- **Cross-project status / decisions** → Obsidian `Work-Hub/ACTIVE.md` (or a dated note in `Work-Hub/`).
- Never duplicate a global rule into project memory, and never store secrets in memory files.

## Parallel Sessions Are Real
- Re-read shared files (`ACTIVE.md`, `MEMORY.md`, `preferences.md`) right before writing so concurrent sessions do not clobber each other.
