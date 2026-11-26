#!/usr/bin/env bash
# Copies the folder-structure skill to where Claude Code, Codex and Antigravity
# look for skills.
#   ./install.sh                     for every project on this machine
#   ./install.sh --project <path>    for one project (commit it to share it)
set -euo pipefail

source_dir="$(cd "$(dirname "$0")" && pwd)/skills/folder-structure"

case "${1:-}" in
  "")
    targets=(
      "$HOME/.claude/skills"        # Claude Code
      "$HOME/.agents/skills"        # Codex
      "$HOME/.gemini/config/skills" # Antigravity
    )
    ;;
  --project)
    project="${2:?usage: ./install.sh --project <path>}"
    [ -d "$project" ] || { echo "Not a folder: $project" >&2; exit 1; }
    targets=(
      "$project/.claude/skills" # Claude Code
      "$project/.agents/skills" # Codex and Antigravity
    )
    ;;
  *)
    echo "usage: ./install.sh [--project <path>]" >&2
    exit 1
    ;;
esac

for target in "${targets[@]}"; do
  mkdir -p "$target/folder-structure"
  cp -R "$source_dir/." "$target/folder-structure/"
  echo "Installed to $target/folder-structure"
done
