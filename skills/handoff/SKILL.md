---
name: handoff
description: Sync a standalone project session back to project memory and Obsidian ACTIVE.md so the HQ Coordinator picks up seamlessly without losing context. Use whenever finishing or pausing work in a single-project Claude session.
---

# Session Handoff

Use this before closing or switching away from a standalone project session.

## Steps

1. **Summarize the delta** in 3–5 bullets:
   - What was completed (with branch/commit or file paths)
   - What was verified (exact check run)
   - What is still open, blocked, or awaiting a decision
   - Recommended next step

2. **Update project memory (only if a durable fact/gotcha emerged):**
   - Re-read `~/.claude/projects/<encoded-repo>/memory/MEMORY.md` first.
   - Append durable gotchas to `<project>-ops.md` + 1-line index in `MEMORY.md`. Skip if nothing durable changed.

3. **Update Obsidian `Work-Hub/ACTIVE.md`:**
   - Re-read `ACTIVE.md` right before editing (another session may have edited it).
   - Move or update this project's bullet under the right bucket (**Ready to review / Needs my decision / In progress / Not started**) with date + 1-line status + pointer.

4. **Confirm in 3 lines:** tell the user what was updated in `ACTIVE.md` (and project memory, if any) so they can switch back to HQ cleanly.
