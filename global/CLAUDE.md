# Global Instructions (All Projects)

This file stays small on purpose. Core working rules live in `~/.claude/me/` and load below; detailed procedures live in `~/.claude/skills/<name>/SKILL.md`.

@~/.claude/me/preferences.md

## Skill Router

Before acting on a matching task, read the corresponding skill file under `~/.claude/skills/`:

- Ending a standalone project session and syncing back to HQ → `handoff/SKILL.md`
- Capturing corrections, preferences, or gotchas ("retro") → `retro/SKILL.md`
- "Where are we?", too many open threads, or losing track across projects → `reorient/SKILL.md`

## Project Memory Rule

- Starting work in any repo: read its `CLAUDE.md` and `~/.claude/projects/<encoded-path>/memory/MEMORY.md` first.
- Learned something durable about that project: append a section to `<project>-ops.md` (or the matching topic file) + one index line in `MEMORY.md`. Re-read before editing in case another session updated it.
- Full memory layering & byte-budget rules: `~/.claude/me/memory-spec.md`.
