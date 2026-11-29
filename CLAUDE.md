# Dorus-Claude-Collaboration - project rules

The global rules (~/.claude/CLAUDE.md) apply; this file only adds what is
specific to this repo. See README.md for what lives where.

## Sync with ~/.claude
This repo holds the source of files deployed by hand-copy (`~/.claude` is
not a git repo):
- `global/CLAUDE.md` -> `~/.claude/CLAUDE.md`
- `guides/*` -> `~/.claude/guides/`
- `hooks/*` -> `~/.claude/hooks/` (wired up in `~/.claude/settings.json`)
- `git/attributes` -> `~/.config/git/attributes`

After changing one side, ask before re-copying to the other - never sync
silently. Check with `diff` that both sides match afterwards.

## Editing the rules
- `global/CLAUDE.md` is loaded into every session: keep it short. For each
  line ask "would removing it cause mistakes?"; situational detail goes in
  a guide.
- Generalize lessons before adding them: no project paths, stacks or
  commands. If it can't be said without those, it belongs in that
  project's CLAUDE.md.
- Record rule changes as a numbered entry in CHANGES.md.

## Testing
- Hooks: pipe a sample PreToolUse JSON into the hook with `node` and check
  the output (deny JSON or nothing) for every tool it matches.
- No other code here; docs changes are checked by reading the diff and
  grepping for references the change made stale.
