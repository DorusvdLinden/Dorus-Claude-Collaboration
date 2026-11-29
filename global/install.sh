#!/usr/bin/env bash
# Set up (or update) this playbook on a machine: global CLAUDE.md, guides and
# hooks into ~/.claude, and the hook wiring merged into ~/.claude/settings.json.
# Safe to re-run. Needs bash (Git Bash on Windows) and node.
#
#   global/install.sh            install / update
#   global/install.sh --dry-run  show what would change, touch nothing
#
# settings.json: only the hooks that point at this playbook's hook files are
# replaced; permissions, model and any other hooks on the machine are kept.
# Everything it overwrites is first copied to ~/.claude/backups/<timestamp>/.
# Line endings are a separate one-time step: git/setup-line-endings.sh.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo=$(dirname "$here")
dest="${CLAUDE_HOME:-$HOME/.claude}"
dry=0; [ "${1:-}" = "--dry-run" ] && dry=1

files=(
  "global/CLAUDE.md:CLAUDE.md"
  "hooks/block-main-mutations.js:hooks/block-main-mutations.js"
  "hooks/stage-ideas-md.js:hooks/stage-ideas-md.js"
)
for g in "$repo"/guides/*.md; do files+=("guides/$(basename "$g"):guides/$(basename "$g")"); done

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

# Merge the hook wiring: drop entries that run one of our hook files, then add
# ours. Unrelated hooks and all other settings stay as they are.
DEST="$dest" TEMPLATE="$here/settings.hooks.json" DRY=$dry BACKUP="$backup" node - <<'JS'
const fs = require("fs"), path = require("path");
const file = path.join(process.env.DEST, "settings.json");
const had = fs.existsSync(file);
const before = had ? fs.readFileSync(file, "utf8") : "";
const s = had ? JSON.parse(before) : {};
const tpl = JSON.parse(fs.readFileSync(process.env.TEMPLATE, "utf8")).hooks;
const ours = /\/\.claude\/hooks\/(block-main-mutations|stage-ideas-md)\.js/;
s.hooks = s.hooks || {};
for (const [event, entries] of Object.entries(tpl)) {
  const kept = (s.hooks[event] || [])
    .map((e) => ({ ...e, hooks: (e.hooks || []).filter((h) => !ours.test(h.command || "")) }))
    .filter((e) => e.hooks.length);
  s.hooks[event] = [...kept, ...entries];
}
const after = JSON.stringify(s, null, 2) + "\n";
if (after === before) { console.log("same     settings.json (hooks)"); process.exit(0); }
console.log((had ? "update" : "create") + "   settings.json (hooks)");
if (process.env.DRY === "1") process.exit(0);
if (had) { fs.mkdirSync(process.env.BACKUP, { recursive: true }); fs.writeFileSync(path.join(process.env.BACKUP, "settings.json"), before); }
fs.mkdirSync(process.env.DEST, { recursive: true });
fs.writeFileSync(file, after);
JS

[ $dry = 1 ] && echo "(dry run - nothing changed)"
[ -d "$backup" ] && echo "Backup of replaced files: $backup"
echo "Done. New Claude sessions pick this up; restart open ones."
