# claude-hq-kit

A lightweight **Coordinator + 3-Layer Memory** starter kit for machines where you only have **Claude** (Claude Desktop and/or Claude Code), multiple project folders, and an **Obsidian** vault for day-to-day notes.

## The Problem It Solves

When you open separate Claude sessions inside each project folder:
- Sessions cannot see each other.
- **You** become the human router, copying context back and forth between folders and chats.
- When you close a chat or hit context limits, cross-project state evaporates.

## The Architecture: One HQ + Specialist Subagents + Shared File Memory

Instead of starting in individual project folders, you work through **one HQ Coordinator** backed by three plain-Markdown memory layers that both **Claude Desktop** and **Claude Code** read and write:

```
You
 └── HQ Coordinator (Claude Desktop HQ Project OR Claude Code in ~/work-hq)
       ├── Reads/writes Obsidian ACTIVE.md (cross-project board) + Daily Notes
       ├── Dispatches specialist subagents (repo-worker / researcher / reviewer)
       │     └── Each subagent reads the target repo's CLAUDE.md + project memory
       └── Keeps main chat context thin (decisions & routing only, not raw diffs)
```

### Three Memory Layers

| Layer | Location | What Lives Here | Loaded When |
|---|---|---|---|
| **1. Global** | `~/.claude/CLAUDE.md` + `~/.claude/me/` | Working style, verification rules, learning-capture routing, reply format | Every Claude Code session (and mirrored in Desktop Project Instructions) |
| **2. Project** | `<repo>/CLAUDE.md` + `~/.claude/projects/<repo>/memory/` | Repo-specific conventions, commands, operational gotchas (`<project>-ops.md`) | Whenever working inside that repo |
| **3. Cross-Project State** | `<Obsidian>/Work-Hub/ACTIVE.md` + Daily Notes | Live 4-bucket status board, open decisions, daily stream | Start of HQ session, after any handoff, and morning triage |

---

## Quick Start

### 1. Clone and inspect

```bash
git clone https://github.com/hjl1045/claude-hq-kit.git
cd claude-hq-kit
```

### 2. Preview or run the safe installer (never overwrites existing files)

```bash
# Preview what will be copied
bash scripts/install.sh --dry-run

# Install into ~/.claude/ and ~/work-hq/ (and optionally copy Obsidian templates)
bash scripts/install.sh --obsidian-dir "/path/to/YourVault/Work-Hub"
```

### 3. Fill in your local paths
- Edit `~/work-hq/PROJECTS.md` with your actual project folders and one-line descriptions.
- Edit `~/work-hq/CLAUDE.md` to point to your Obsidian vault path.

### 4. Set up Claude Desktop (if Desktop UI is your primary interface)
Read [`obsidian/Desktop-Setup-Guide.md`](obsidian/Desktop-Setup-Guide.md) for the exact 5-minute setup using **Claude Desktop Projects + Cowork / Local Folder Access (or Filesystem MCP)** so Desktop and Claude Code share the exact same memory files.

---

## Daily Workflow

1. **Morning (1 prompt in HQ):**
   > *"Read `ACTIVE.md` and my last 2 Daily Notes. Give me today's 4-bucket overview and flag anything that needs my decision."*
2. **During the day (stay in HQ):**
   - Ask HQ to investigate, draft, or change things across projects.
   - In Claude Code, HQ dispatches `repo-worker`, `researcher`, or `reviewer` subagents in parallel so your main conversation stays clean.
   - In Claude Desktop, HQ reads/writes files across your granted workspace + Obsidian folders directly, or hands heavy multi-file coding off to a focused Claude Code session.
3. **When you DO open a standalone session in a single project folder:**
   - Do your deep pair-programming there.
   - Before closing, say **`handoff`** (triggers `skills/handoff/SKILL.md`): it writes a 5-line delta into that project's memory and updates `ACTIVE.md`. Your HQ picks it up automatically next turn.
4. **When you correct Claude or discover a reusable rule:**
   - Say **`retro`** (triggers `skills/retro/SKILL.md`): routes each learning to Global vs. Project vs. Obsidian without duplicating.

---

## Repository Contents

- [`hq/CLAUDE.md`](hq/CLAUDE.md) — Coordinator instructions (for `~/work-hq/` and Claude Desktop HQ Project)
- [`hq/PROJECTS.md`](hq/PROJECTS.md) — Project directory map template
- [`global/CLAUDE.md`](global/CLAUDE.md) — Slim global router for `~/.claude/CLAUDE.md`
- [`global/me/preferences.md`](global/me/preferences.md) — Core working rules (verify before claiming, lean MVP, 4-bucket replies, learning capture)
- [`global/me/memory-spec.md`](global/me/memory-spec.md) — Memory layering & byte-budget discipline
- [`agents/`](agents/) — Subagent definitions (`repo-worker.md`, `researcher.md`, `reviewer.md`)
- [`skills/`](skills/) — Portable skills (`handoff`, `retro`, `reorient`)
- [`obsidian/`](obsidian/) — `ACTIVE.md` status board, Daily Note template, and Claude Desktop setup guide
- [`scripts/install.sh`](scripts/install.sh) — Non-destructive installer
