# Project Map

Keep this table short and current. The HQ Coordinator reads it to know which folder owns what.

| Project | Local Path | Purpose | Primary Stack / Notes |
|---|---|---|---|
| `example-app` | `~/Work/example-app` | Core web app | Next.js + Postgres; read its `CLAUDE.md` before editing |
| `example-cli` | `~/Work/example-cli` | Internal CLI tooling | Python / uv; tests via `pytest` |
| `docs-notes` | `~/Obsidian/Work` | Daily notes, meeting logs, cross-project `Work-Hub/ACTIVE.md` | Markdown / Obsidian |

## Adding a Project

Add one row above. If the project has durable gotchas (env setup, deploy quirks, test fixtures), put them in `<project>/CLAUDE.md` or `~/.claude/projects/<project>/memory/<project>-ops.md` rather than bloating this table.
