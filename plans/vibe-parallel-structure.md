# Plan: Full parallel structure for Vibe alongside Claude

Date: 2026-12-20
Status: draft - awaiting "execute the plan"

## Goal

Make this playbook repo sync to both `~/.claude/` and `~/.vibe/` so the same
rules, guides, and project templates work in both Claude Code and Mistral Vibe.

## Key finding: file naming

Vibe loads `~/.vibe/AGENTS.md` (plural) at startup — not `AGENT.md` (singular).
The existing `~/.vibe/AGENT.md` may not be loaded at all. The repo convention
for project-level files is also `AGENTS.md`. This plan uses `AGENTS.md`
throughout for Vibe.

## What can be shared vs. what must be parallel

| Component | Shared? | Notes |
|---|---|---|
| `guides/*.md` (Claude) | No | Keep as-is, syncs to `~/.claude/guides/` |
| `guides/vibe/*.md` (Vibe) | No | NEW - Vibe-specific versions, syncs to `~/.vibe/guides/` |
| `git/attributes` | Yes | Already tool-agnostic |
| `templates/repo/` docs (README, NOTES, TODO, IDEAS, CHANGES) | Yes | Tool-agnostic |
| `templates/repo/CLAUDE.md` | No | Existing, for Claude projects |
| `templates/repo/AGENTS.md` | No | NEW - for Vibe projects |
| Global rules file | No | `global/CLAUDE.md` → `~/.claude/CLAUDE.md`; `global/AGENTS.md` → `~/.vibe/AGENTS.md` |
| Hooks | No | Claude only (JS + `settings.json`); no Vibe hooks per decision |
| Install script | No | Two scripts: `install.sh` (Claude), `install-vibe.sh` (Vibe) |

## Proposed repo structure after changes

```
Dorus-Claude-Collaboration/
├── global/
│   ├── CLAUDE.md              (existing - syncs to ~/.claude/CLAUDE.md)
│   ├── AGENTS.md              (NEW - syncs to ~/.vibe/AGENTS.md)
│   ├── install.sh             (existing - Claude only, unchanged)
│   ├── install-vibe.sh        (NEW - Vibe only)
│   └── settings.hooks.json    (existing - Claude only)
├── guides/
│   ├── deployment.md          (existing - Claude, unchanged)
│   ├── session-hygiene.md     (existing - Claude, unchanged)
│   ├── verification.md        (existing - Claude, unchanged)
│   ├── working-modes.md       (existing - Claude, unchanged)
│   └── vibe/                  (NEW - Vibe-specific guides)
│       ├── deployment.md
│       ├── session-hygiene.md
│       ├── verification.md
│       └── working-modes.md
├── hooks/
│   ├── block-main-mutations.js    (existing - Claude only)
│   └── stage-ideas-md.js          (existing - Claude only)
├── templates/
│   └── repo/
│       ├── CLAUDE.md          (existing - for Claude projects)
│       ├── AGENTS.md          (NEW - for Vibe projects)
│       └── (other files shared)
└── git/
    └── attributes             (shared - already tool-agnostic)
```

## Changes in detail

### 1. Create `global/AGENTS.md`

Copy the content from `~/.vibe/AGENT.md` (the user's existing Vibe global
rules) into `global/AGENTS.md` in the repo. This becomes the source of truth
that syncs to `~/.vibe/AGENTS.md`.

Also: rename `~/.vibe/AGENT.md` to `~/.vibe/AGENTS.md` on this machine so
Vibe actually loads it.

### 2. Create `guides/vibe/` with Vibe-specific guides

Create four Vibe-specific guide files adapted from the Claude versions:

- **guides/vibe/session-hygiene.md**: Adapted for Vibe - references `/clear`
  and `/new`, `~/.vibe/AGENTS.md`, Vibe's compaction, etc.
- **guides/vibe/working-modes.md**: Adapted for Vibe - references Vibe's
  scheduling (`cron` tool), Vibe's subagent system, etc.
- **guides/vibe/verification.md**: Adapted for Vibe.
- **guides/vibe/deployment.md**: Adapted for Vibe.

The existing Claude guides stay unchanged in `guides/`.

### 3. Create `templates/repo/AGENTS.md`

Adapt `templates/repo/CLAUDE.md` for Vibe projects. Same structure but:
- References `~/.vibe/AGENTS.md` instead of `~/.claude/CLAUDE.md`
- References the Vibe guides path (`~/.vibe/guides/`)

### 4. Create `global/install-vibe.sh`

New install script for Vibe, modeled after `install.sh` but simpler:
- Syncs `global/AGENTS.md` → `~/.vibe/AGENTS.md`
- Syncs `guides/vibe/*.md` → `~/.vibe/guides/`
- No hook wiring (decision: AGENTS.md only)
- Same backup and `--dry-run` pattern as `install.sh`

### 5. Update repo-level docs

- **CLAUDE.md** (repo root): Add a "Sync with ~/.vibe" section alongside the
  existing "Sync with ~/.claude" section.
- **README.md**: Update the "what lives where" description.
- **CHANGES.md**: Add a numbered entry for this change.
- **NOTES.md**: Update status and next steps.

## Decisions (resolved)

(User preferences: ask questions one by one, with multiple choice options;
always provide an advice/recommendation for each question.)

1. **Hook equivalents**: AGENTS.md only, no Vibe hook ports.
2. **Guide files**: Separate files - keep Claude guides as-is, create
   Vibe-specific versions in `guides/vibe/`.
3. **Install script**: Two scripts - `install.sh` (Claude, unchanged) and
   `install-vibe.sh` (Vibe, new).

## Verification

- [ ] `~/.vibe/AGENTS.md` exists and is loaded by Vibe (check startup)
- [ ] `~/.vibe/guides/` contains all four Vibe guides
- [ ] `global/install-vibe.sh --dry-run` shows correct diffs
- [ ] Vibe guides render correctly and read naturally for Vibe
- [ ] New project template includes both CLAUDE.md and AGENTS.md
