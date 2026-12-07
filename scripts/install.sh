#!/usr/bin/env bash
set -euo pipefail

# Non-destructive installer for claude-hq-kit.
# Copies starter files into ~/.claude, ~/work-hq, and optionally an Obsidian Work-Hub folder.
# Never overwrites existing files.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

DRY_RUN=false
HQ_DIR="$HOME/work-hq"
CLAUDE_DIR="$HOME/.claude"
OBSIDIAN_DIR=""

usage() {
  cat <<EOF
Usage: bash scripts/install.sh [options]

Options:
  --dry-run                Preview actions without writing any files
  --hq-dir <path>          Coordinator directory (default: ~/work-hq)
  --claude-dir <path>      Claude config directory (default: ~/.claude)
  --obsidian-dir <path>    Obsidian Work-Hub folder (optional, e.g. ~/Obsidian/Work/Work-Hub)
  -h, --help               Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    --hq-dir|--claude-dir|--obsidian-dir)
      if [[ -z "${2:-}" || "$2" == -* ]]; then
        printf 'Error: %s requires a non-empty path.\n' "$1" >&2
        usage >&2
        exit 1
      fi
      case "$1" in
        --hq-dir) HQ_DIR="$2" ;;
        --claude-dir) CLAUDE_DIR="$2" ;;
        --obsidian-dir) OBSIDIAN_DIR="$2" ;;
      esac
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

copy_if_missing() {
  local src="$1"
  local dst="$2"
  if [[ -e "$dst" || -L "$dst" ]]; then
    echo "SKIP (exists): $dst"
    return 0
  fi
  if [[ "$DRY_RUN" == true ]]; then
    echo "WOULD COPY: $src -> $dst"
  else
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "COPIED: $dst"
  fi
}

echo "=== Installing claude-hq-kit (dry-run=$DRY_RUN) ==="

# 1. Global ~/.claude layer
copy_if_missing "$REPO_ROOT/global/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
copy_if_missing "$REPO_ROOT/global/me/preferences.md" "$CLAUDE_DIR/me/preferences.md"
copy_if_missing "$REPO_ROOT/global/me/memory-spec.md" "$CLAUDE_DIR/me/memory-spec.md"

# 2. Subagents
copy_if_missing "$REPO_ROOT/agents/repo-worker.md" "$CLAUDE_DIR/agents/repo-worker.md"
copy_if_missing "$REPO_ROOT/agents/researcher.md" "$CLAUDE_DIR/agents/researcher.md"
copy_if_missing "$REPO_ROOT/agents/reviewer.md" "$CLAUDE_DIR/agents/reviewer.md"

# 3. Portable skills
copy_if_missing "$REPO_ROOT/skills/handoff/SKILL.md" "$CLAUDE_DIR/skills/handoff/SKILL.md"
copy_if_missing "$REPO_ROOT/skills/retro/SKILL.md" "$CLAUDE_DIR/skills/retro/SKILL.md"
copy_if_missing "$REPO_ROOT/skills/reorient/SKILL.md" "$CLAUDE_DIR/skills/reorient/SKILL.md"

# 4. HQ Coordinator folder
copy_if_missing "$REPO_ROOT/hq/CLAUDE.md" "$HQ_DIR/CLAUDE.md"
copy_if_missing "$REPO_ROOT/hq/PROJECTS.md" "$HQ_DIR/PROJECTS.md"

# 5. Obsidian Work-Hub templates (optional)
if [[ -n "$OBSIDIAN_DIR" ]]; then
  copy_if_missing "$REPO_ROOT/obsidian/ACTIVE.md" "$OBSIDIAN_DIR/ACTIVE.md"
  copy_if_missing "$REPO_ROOT/obsidian/Daily-Note-Template.md" "$OBSIDIAN_DIR/Daily-Note-Template.md"
else
  echo "INFO: --obsidian-dir not set; skipped copying obsidian/ACTIVE.md."
  echo "      Re-run with --obsidian-dir '/path/to/YourVault/Work-Hub' or copy obsidian/ACTIVE.md manually."
fi

echo "=== Done ==="
echo "Next steps:"
echo "  1. Edit $HQ_DIR/PROJECTS.md with your local project folders."
echo "  2. Edit $HQ_DIR/CLAUDE.md with your Obsidian vault path."
echo "  3. For Claude Desktop UI setup, read obsidian/Desktop-Setup-Guide.md."
