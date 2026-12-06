---
name: reorient
description: Reconstruct where all active work stands across projects and Obsidian when context feels scattered, threads pile up, or a fresh HQ session starts after a break.
---

# Reorient — "You Are Here"

Use this when the user asks "where are we?", feels overwhelmed by open threads, or starts a fresh HQ session after days away.

## Steps

1. **Read current state (read-only first):**
   - `~/work-hq/PROJECTS.md`
   - `<Obsidian>/Work-Hub/ACTIVE.md`
   - The 3 most recent Daily Notes in `<Obsidian>/Daily/`
   - Optional: quick `git status -sb` / recent commits across active project folders listed in `ACTIVE.md` (delegate to `researcher` subagent if > 2 repos).

2. **Reconcile drift:**
   - Spot items in `ACTIVE.md` that already shipped, stalled, or were superseded in Daily Notes.
   - Spot loose ideas/tasks in recent Daily Notes that never made it onto `ACTIVE.md`.

3. **Present a crisp 4-bucket overview:**
   - **Ready to review**
   - **Needs my decision**
   - **In progress**
   - **Not started**
   Plus 1–2 proposed cleanups (e.g., archive stale items, promote a Daily Note item to active).

4. **Update `ACTIVE.md`** once the user confirms any ambiguous status changes.
