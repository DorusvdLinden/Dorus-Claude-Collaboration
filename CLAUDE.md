# Dorus-Claude-Collaboration - project rules

The global rules (~/.claude/CLAUDE.md) apply; this file only adds what is
specific to this repo. See README.md for what lives where.

## Sync with ~/.claude
This repo holds the source of files deployed by hand-copy (`~/.claude` is
not a git repo):
- `global/CLAUDE.md` -> `~/.claude/CLAUDE.md`
- `guides/*` -> `~/.claude/guides/`
- `hooks/*` -> `~/.claude/hooks/`
- `global/settings.hooks.json` -> the `hooks` part of `~/.claude/settings.json`
  (the rest of that file is machine-specific and stays out of the repo)
- `git/attributes` -> `~/.config/git/attributes` (via `git/setup-line-endings.sh`)

`templates/` stays in the repo and is not synced (new repos copy from
it here).

`global/install.sh` does all but the last in one go (backs up first, merges
the hooks into settings.json). After changing one side, ask before
re-syncing the other - never sync silently. `global/install.sh --dry-run`
shows whether both sides match.

## Sync with ~/.vibe
The same pattern for Mistral Vibe:
- `global/AGENTS.md` -> `~/.vibe/AGENTS.md`
- `guides/vibe/*` -> `~/.vibe/guides/`
- `git/attributes` -> `~/.config/git/attributes` (shared with Claude setup)

`global/install-vibe.sh` handles the Vibe sync (backs up first, safe to
re-run, `--dry-run` shows what would change). No Vibe hooks - the AGENTS.md
instructions are sufficient. After changing one side, ask before
re-syncing the other - never sync silently.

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

## NOTES.md

- NOTES.md is this repo's status page, read by the HobbyProjectOverview app
  (format: guides/session-hygiene.md in DorusvdLinden/Dorus-Claude-Collaboration).
  Keep it accurate: when status or next steps change, update the top
  summary's Status and Next lines and the Next steps list together, and
  always refresh it before a merge to main. The Log holds the owner's
  notes: add only what the owner dictates, never reword earlier entries.
