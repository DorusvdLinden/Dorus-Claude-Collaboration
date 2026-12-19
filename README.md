# Dorus-Claude-Collaboration

A personal, evolving playbook for how Claude should work across projects -
not project-specific instructions, but the workflow patterns that turned
out to matter regardless of what's being built.

## What's here

[global/CLAUDE.md](./global/CLAUDE.md) - the global rules, deployed as
`~/.claude/CLAUDE.md`. Kept short (~70 lines) because it is loaded into
every session: verify, artifacts, project docs, git, decisions, working
modes (summary), context. Each section points to a guide for the detail.

[global/install.sh](./global/install.sh) - sets up a machine (or updates
it): copies `global/CLAUDE.md`, `guides/` and `hooks/` into `~/.claude`,
and merges [global/settings.hooks.json](./global/settings.hooks.json)
(the hook wiring) into `~/.claude/settings.json` while keeping that
machine's permissions, model and other hooks. It backs up whatever it
replaces to `~/.claude/backups/` and is safe to re-run; `--dry-run` only
shows what would change. On a new machine:

```bash
git clone https://github.com/DorusvdLinden/Dorus-Claude-Collaboration
cd Dorus-Claude-Collaboration
global/install.sh               # Claude rules, guides, hooks
git/setup-line-endings.sh       # LF line endings (once per machine)
```

Needs bash (Git Bash on Windows) and node.

[CLAUDE.md](./CLAUDE.md) - this repo's own project rules: what syncs to
`~/.claude` and how, how to edit the rules, how to test the hooks.

Project docs: [NOTES.md](./NOTES.md) (summary, next steps, notes log),
[TODO.md](./TODO.md) (Claude's capture list), [IDEAS.md](./IDEAS.md) (the user's),
[CHANGES.md](./CHANGES.md) (numbered decisions) and [plans/](./plans/)
(confirmed plans).

[templates/](./templates/) - starting files: `templates/repo/` is the
standard doc set for a new repo (README, NOTES, TODO, IDEAS, CHANGES,
CLAUDE.md). NOTES.md is the project's status page (summary, next steps,
the user's notes log), to be read and edited by the HobbyProjectOverview
app (planned).

[guides/](./guides/) - the situational detail, read on demand when its
trigger applies (not loaded automatically):

- [working-modes.md](./guides/working-modes.md) - full Plan / Design /
  Build / Away / Closure rules, the Cleanup task, mode-fit defaults; read
  when entering Mode 1, 1b, 3 or 4, or before a cleanup.
- [deployment.md](./guides/deployment.md) - "a push isn't a deploy" for
  long-running processes, scoped edits on files holding secrets, NAS
  dashboard, container privilege-drop gotchas (PATH loss on `su`,
  first-mount volume ownership, GID collisions, state outside the volume).
- [verification.md](./guides/verification.md) - evidence-based
  root-causing (credentials, stale processes), crafted fixtures,
  Writer/Reviewer split, full artifact-preservation rules.
- [session-hygiene.md](./guides/session-hygiene.md) - pruning
  `CLAUDE.md`, hooks for zero-exception rules, `/clear`, image batching,
  memory scope, full project-doc rules.

The split (2026-11-11) moved text verbatim; the pre-split single file is in
git history. Don't put the guides in `~/.claude/rules/` - Claude Code loads
that folder automatically, which would undo the saving.

## How to use this

**Starting a new project**: skim `global/CLAUDE.md` here, copy the sections that
apply into the new project's own `CLAUDE.md`, and adapt the generic
guidance into project-specific specifics there (the exact test command, the
exact deploy target, the exact doc files to keep current). Don't just point
a new project at this repo instead of writing its own rules - project
context (paths, commands, architecture) belongs with the project.

**Updating this repo**: when a project surfaces a lesson that's clearly
bigger than that one project - a correction given more than once, or a
workflow that visibly paid off - bring it back here in generalized form.
Strip anything project-specific (file paths, tech stack, exact commands)
before adding it; if it can't be stated without naming a specific project's
details, it probably belongs in that project's `CLAUDE.md` instead, not
here.

**Global default**: `global/CLAUDE.md` is copied to `~/.claude/CLAUDE.md`,
where Claude Code applies it as the default for every session across every
project, underneath whatever project-specific `CLAUDE.md` is present, and
`guides/` is copied to `~/.claude/guides/` (the global file links there).
After any change here, re-copy both to keep them in sync - when Claude
changes either side, it asks whether to re-sync the other rather than
doing it silently (a project hook in `.claude/` reminds it after edits to
`global/CLAUDE.md`, `guides/` or `hooks/`). The standing authorizations in
the global file (commit/push, branch-before-editing) carry over to every
project through that copy, so a project's own `CLAUDE.md` only adds
project specifics. Until 2026-11-29 the global text sat in this repo's
root `CLAUDE.md`; it moved so this repo could have project rules of its
own (CHANGES #2).

**Global hooks**: [hooks/](./hooks/) holds reference copies of the hooks
deployed to `~/.claude/hooks/` and wired up in `~/.claude/settings.json`,
enforcing CLAUDE.md rules that can't be trusted to advisory text alone
(see [guides/session-hygiene.md](./guides/session-hygiene.md) -
zero-exception rules belong in hooks, not prose):

- `block-main-mutations.js` - blocks `Edit`/`Write`/`NotebookEdit` and
  `git commit` (from the Bash or PowerShell tool) while the current branch
  is `main`/`master`, enforcing
  "branch before editing" in every mode. For file edits it checks the
  branch of the repo that contains the target file, not the session's
  working directory. A file outside any repo (such as Claude Code's
  memory folder under `~/.claude/projects/`) is never blocked, and a
  file in a second repo is judged by that repo's branch. `git commit`
  is still judged by the session's working directory. Exempts Mode 1
  planning artifacts (`SPEC.md`, `plans/<task-name>.md`), which Mode 1
  ([guides/working-modes.md](./guides/working-modes.md)) explicitly
  allows to be written before a branch exists. Not covered: file
  changes made by shell commands (`sed -i`, `>`), and a repo with no
  commits yet.
- `stage-ideas-md.js` - before every `git commit`, auto-stages `IDEAS.md`
  if it has pending changes, so manual edits made outside a Claude
  session (`IDEAS.md` is the user's own space) always make it into the
  next commit without being asked.

`~/.claude` isn't a git repo, so these can't be symlinked in and tracked
live - they're copied, the same pattern as the `CLAUDE.md` copy above.
`global/install.sh` copies them and wires them up; after changing a hook
here, re-run it (or copy back what changed on the `~/.claude` side).

**Line endings**: [git/](./git/) makes every repo on the machine use LF,
so commits from Windows stop producing whole-file CRLF diffs and
"LF/CRLF will be replaced" warnings:

- [attributes](./git/attributes) - the policy: `* text=auto eol=lf`,
  CRLF only for `.bat`/`.cmd`, common binaries marked `binary`. Installed
  as the global fallback `~/.config/git/attributes` and copied as
  `.gitattributes` into each repo (so Pi/NAS/GitHub clones agree).
- [setup-line-endings.sh](./git/setup-line-endings.sh) - one-time machine
  setup: copies the policy and sets `core.autocrlf=false`, `core.eol=lf`,
  `core.attributesFile` (plus `core.longpaths=true` for deep Windows paths). Also set VS Code `"files.eol": "\n"`.
- [normalize-repo.sh](./git/normalize-repo.sh) `<repo> [--push]` - one-off
  fix for a repo that already holds CRLF: on branch
  `chore/normalize-line-endings` in a temporary worktree it adds/upgrades
  `.gitattributes`, runs `git add --renormalize .` and commits (content
  unchanged apart from EOL); then, if the checkout is clean, rewrites
  CRLF working files as LF. Merge the branch like any other.

## Origin

Started while working on
[InkyPiZero](https://github.com/Dorus-Weather/InkyPiZero), a Raspberry Pi
e-paper weather display - the first `CLAUDE.md` this pattern came from.
