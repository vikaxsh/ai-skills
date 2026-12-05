#!/usr/bin/env bash
# Symlink every skill in ./skills into ~/.claude/skills so Claude Code loads them
# without the plugin marketplace. Re-run after adding a skill.
# Use either this script or the plugin install, not both, or skills load twice.
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

mkdir -p "$target_dir"

for skill in "$repo_dir"/skills/*/; do
  [ -f "$skill/SKILL.md" ] || continue
  name="$(basename "$skill")"
  link="$target_dir/$name"
  if [ -e "$link" ] && [ ! -L "$link" ]; then
    echo "skip  $name: $link exists and is not a symlink"
    continue
  fi
  ln -sfn "${skill%/}" "$link"
  echo "link  $name -> $link"
done
