# CHANGES

Numbered decisions for this repo. Status: active / superseded / rejected.

## 1. LF line endings everywhere, enforced by git config + .gitattributes (active)

2026-11-23. Line endings kept costing time on commits in every repo: some
repos stored CRLF or mixed files, others had GitHub's bare `* text=auto`
(LF in git, CRLF on disk on Windows), and editors/Claude wrote a mix.

Decision: LF for all text, CRLF only for `.bat`/`.cmd`.
- Machine: `core.autocrlf=false`, `core.eol=lf`, global attributes file
  `~/.config/git/attributes` (copy of `git/attributes`) as fallback for
  repos without their own rules; VS Code `files.eol` = `\n`.
- Each repo: `.gitattributes` from `git/attributes`, so other clones (Pi,
  NAS, GitHub) behave the same without the machine config.
- Existing repos: one renormalize commit each via `git/normalize-repo.sh`,
  on branch `chore/normalize-line-endings`, merged when asked.

Rejected: `core.autocrlf=true` (OS-dependent, still leaves CRLF in repos
that already have it, breaks shell scripts deployed to Linux) and silencing
the warnings with `core.safecrlf=false` (hides the symptom only).

## 2. Global rules reviewed and simplified; moved to global/CLAUDE.md (active)

2026-11-29, plan: [plans/review-global-claude-md.md](plans/review-global-claude-md.md).

- **Layout:** the global text moved from this repo's root `CLAUDE.md` to
  `global/CLAUDE.md` (still copied to `~/.claude/CLAUDE.md`). The root
  `CLAUDE.md` now holds this repo's own rules (sync, editing, testing).
  Reason: the repo broke its own "every project has a CLAUDE.md" rule, and
  the global text loaded twice in sessions here. Rejected: keeping it and
  adding a sync line to the global file (costs every project a line).
- **Simplified:** 91 -> ~70 lines. Dropped rules the harness already
  gives (memory persistence); merged repeated ideas (commit/push
  authorization into the Git loop, risk + destructive confirmation into
  one bullet); the playbook path is named once in the header.
- **Fixed:** "a hook enforces this" was only partly true. The branch guard
  now also matches the PowerShell tool, and the text says what it actually
  blocks. `/clear`, `/compact` and restarting are now things Claude
  *suggests* (they're user commands). Subagent use is stated as a standing
  request.
- **TODO.md summary:** refreshed when status or next steps change and
  before every merge, not on every commit (every branch editing the same
  lines made nearly every merge conflict). Format pinned in
  session-hygiene.md to match the WatchLists parser.
- **Mode 3:** at the start of an away session, schedule an hourly
  self-resume (`CronCreate`, session-only) so a usage-limit stop doesn't
  end the session. Rejected: a cloud `/schedule` routine (it has no access
  to this machine's files and devices).

## 3. Machine setup from the repo: install.sh + hooks-only settings template (active)

2026-11-29. To use the same setup on another machine, the repo now holds
everything `~/.claude` needs from it: `global/CLAUDE.md`, `guides/`,
`hooks/`, and `global/settings.hooks.json` (the hook wiring).
`global/install.sh` copies them and merges the hooks into settings.json,
with a backup first; it is safe to re-run.

Rejected: storing the whole `~/.claude/settings.json`. Its permissions list
is machine-specific (SSH hosts, local paths, one-off commands), and
copying it would overwrite a machine's own settings.
