# 3-Layer Memory Spec (Portable Edition)

Reference doc (not auto-loaded every turn). Read when reorganizing memory files or pruning bloat.

## The Three Layers

1. **Global (`~/.claude/CLAUDE.md` + `~/.claude/me/`)**
   - Who you are at work, how you want agents to collaborate, global safety/verification rules, and skill routing.
   - **Budget:** Keep auto-loaded global files lean (< 8–10 KB total). If a rule only applies to one trigger (e.g., handoff, retro, code review), move it into `~/.claude/skills/<name>/SKILL.md` and keep a 1-line pointer in `CLAUDE.md`.

2. **Project (`<repo>/CLAUDE.md` + `~/.claude/projects/<repo>/memory/`)**
   - `<repo>/CLAUDE.md`: durable repo architecture, build/test commands, coding conventions (checked into git or local).
   - `memory/MEMORY.md`: 1-line-per-topic index pointing to topic files (e.g., `<project>-ops.md`).
   - **Avoid file sprawl:** accumulate operational gotchas as dated sections inside `<project>-ops.md` rather than creating one file per gotcha.

3. **Cross-Project Operational State (`<Obsidian>/Work-Hub/ACTIVE.md` + Daily Notes)**
   - `ACTIVE.md`: the live 4-bucket board that replaces an external issue tracker or coordinator database.
   - `Daily Notes`: your raw day-to-day stream. Agents read recent notes for context and only write when explicitly asked.
   - **Archive rule:** once an item is done for > 1 week, move it out of `ACTIVE.md` into `Work-Hub/Archive.md` (or delete it if git/Daily Note already records it) so `ACTIVE.md` stays fast to scan.

## Anti-Patterns to Avoid
- Copying repo-specific rules into global `preferences.md`.
- Storing raw secrets, API tokens, or `.env` values in any memory or Obsidian file.
- Letting `ACTIVE.md` turn into a 500-line log instead of a 1-screen active board.
- Editing a shared memory file without re-reading it first.
