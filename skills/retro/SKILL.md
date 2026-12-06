---
name: retro
description: Review the current conversation for uncaptured corrections, preferences, decisions, or operational gotchas, and route each durable learning to the right memory layer without duplication.
---

# Retro — Learning Capture

When invoked, scan the conversation from top to bottom and extract only **durable** learnings (corrections, working preferences, architecture decisions, tooling/deploy gotchas). Skip transient task details already captured in git history.

## Routing Rules

1. **Applies across all projects (working style, reply format, safety rules)**
   → Append to `~/.claude/me/preferences.md` (keep it short, include the *why*).
2. **Applies to one project (build/test quirks, architecture rules, env gotchas)**
   → Hard rule for anyone in that repo: `<repo>/CLAUDE.md`.
   → Operational gotcha: `~/.claude/projects/<encoded-repo>/memory/<project>-ops.md` + 1-line index in `MEMORY.md`.
3. **Cross-project status, roadmap, or open decision**
   → Obsidian `Work-Hub/ACTIVE.md` or a dated decision note in `Work-Hub/`.

## Discipline
- Re-read any target file before editing.
- Never duplicate a global rule into project memory.
- Never save secrets, tokens, or `.env` values.
- End with a short table of what was saved where (or say "nothing durable to save").
