#!/usr/bin/env bash
# Set up (or update) this playbook for Vibe: global AGENTS.md and guides
# into ~/.vibe. Safe to re-run. Needs bash (Git Bash on Windows).
#
#   global/install-vibe.sh            install / update
#   global/install-vibe.sh --dry-run  show what would change, touch nothing
#
# Everything it overwrites is first copied to ~/.vibe/backups/<timestamp>/.
# Line endings are a separate one-time step: git/setup-line-endings.sh.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo=$(dirname "$here")
dest="${VIBE_HOME:-$HOME/.vibe}"
dry=0; [ "${1:-}" = "--dry-run" ] && dry=1

files=(
  "global/AGENTS.md:AGENTS.md"
)
for g in "$repo"/guides/vibe/*.md; do files+=("guides/vibe/$(basename "$g"):guides/$(basename "$g")"); done

stamp=$(date +%Y-%m-%d-%H%M%S)
backup="$dest/backups/$stamp-before-install"

for pair in "${files[@]}"; do
  src="$repo/${pair%%:*}"; dst="$dest/${pair#*:}"
  if [ -f "$dst" ] && cmp -s "$src" "$dst"; then echo "same     ${pair#*:}"; continue; fi
  echo "update   ${pair#*:}"
  [ $dry = 1 ] && continue
  if [ -f "$dst" ]; then mkdir -p "$(dirname "$backup/${pair#*:}")"; cp "$dst" "$backup/${pair#*:}"; fi
  mkdir -p "$(dirname "$dst")"; cp "$src" "$dst"
done

[ $dry = 1 ] && echo "(dry run - nothing changed)"
[ -d "$backup" ] && echo "Backup of replaced files: $backup"
echo "Done. New Vibe sessions pick this up; run /reload in open ones."
