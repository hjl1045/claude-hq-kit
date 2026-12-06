# Claude Desktop + Claude Code Dual-Use Setup Guide

This guide shows how to use **Claude Desktop UI** as your primary interface while sharing the exact same 3-layer memory (`~/.claude/`, `<repo>/CLAUDE.md`, and Obsidian `ACTIVE.md`) with **Claude Code**.

---

## Path A (Best Experience): Claude Desktop Local Agent / Cowork Mode

If your Claude Desktop version includes the local workspace / Code tab:

1. Run `bash scripts/install.sh --obsidian-dir "/path/to/YourVault/Work-Hub"` once.
2. Open **`~/work-hq`** as your default workspace in Claude Desktop.
3. Grant folder access to your projects root (e.g. `~/Work`) and your Obsidian vault (e.g. `~/Obsidian/Work`).
4. Because `~/work-hq/CLAUDE.md` and `~/.claude/` are read natively:
   - Your **one HQ chat** automatically loads `PROJECTS.md`, `ACTIVE.md`, and recent Daily Notes.
   - Heavy code/research work is delegated to subagents (`repo-worker`, `researcher`, `reviewer`) so your HQ chat stays clean and fast.
   - Any Claude Code CLI session you open later in a specific project folder reads and writes the exact same files.

---

## Path B (Pure Claude Desktop Chat + Projects + Filesystem MCP)

If your work machine only allows standard Claude Desktop Chat + Projects:

1. **Enable Filesystem MCP** in Claude Desktop (`Settings → Developer → Edit Config`, `claude_desktop_config.json`):
   ```json
   {
     "mcpServers": {
       "filesystem": {
         "command": "npx",
         "args": [
           "-y",
           "@modelcontextprotocol/server-filesystem",
           "/Users/YOUR_USER/Work",
           "/Users/YOUR_USER/Obsidian/Work",
           "/Users/YOUR_USER/work-hq",
           "/Users/YOUR_USER/.claude"
         ]
       }
     }
   }
   ```
   *(If `npx` is blocked on your work machine, check whether Claude Desktop's built-in local folder connector / Cowork extension is enabled instead.)*

2. **Create ONE Claude Project named `Work HQ`:**
   - Paste the contents of [`hq/CLAUDE.md`](../hq/CLAUDE.md) + [`global/me/preferences.md`](../global/me/preferences.md) into **Project Instructions**.
   - Attach `hq/PROJECTS.md` to Project Knowledge (or let Filesystem MCP read it live so you never have to re-upload).

3. **How to avoid losing context across chats in Desktop:**
   - Keep **one active HQ chat per day or per week** inside the `Work HQ` project.
   - Start a fresh chat whenever it gets long — just paste the **Morning Boot Prompt** below; it reads `ACTIVE.md` + your last 2 Daily Notes in 5 seconds.
   - When you need heavy multi-file coding inside one repo, open a dedicated Claude Code session in that repo folder, and type **`handoff`** before closing so `ACTIVE.md` stays synced for Desktop.

---

## Copy-Paste Prompts

### Morning Boot / Fresh HQ Chat
> Read `~/work-hq/PROJECTS.md`, `~/Obsidian/Work/Work-Hub/ACTIVE.md`, and my 2 most recent Daily Notes in `~/Obsidian/Work/Daily/`. Give me a crisp 4-bucket overview (Ready to review / Needs my decision / In progress / Not started) and flag any new items from my Daily Notes that aren't on `ACTIVE.md` yet.

### Cross-Project Dispatch
> Check `<project-a>` for `<issue>` and draft `<deliverable>` for `<project-b>` using today's Daily Note. Delegate repo reading/edits to subagents, update `ACTIVE.md` when done, and give me only the summary and any decisions needed.

### End-of-Session Handoff (in any standalone project chat)
> Run the `handoff` skill: summarize our delta, save any durable gotchas to project memory, and update `ACTIVE.md` so HQ can pick this up next.
