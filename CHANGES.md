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

## 2. Global rules reviewed and simplified; moved to global/CLAUDE.md (active; TODO.md summary part superseded by #4)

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

## 4. NOTES.md owns the project summary; templates/repo/ (active)

2026-12-06. From the HobbyProjectOverview plan (Decision 2 there). Every
repo gets a NOTES.md: the summary block (what / Status / Next, same
contract as before), a short "Next steps" list and a dated "Log" of the
user's notes. The HobbyProjectOverview app reads it and commits notes
typed in the app to it. TODO.md goes back to being only Claude's capture
list. Claude reads NOTES.md at the start of a session and adds to its
Log only notes the user dictates; the summary's Next line mirrors the
top of "Next steps".

- `templates/repo/` holds the standard starting files, so new repos (made
  by hand or by the app) start the same way. `.gitattributes` is not
  copied in; `git/attributes` stays the one source.
- **Migration**: a repo without NOTES.md keeps the summary atop TODO.md,
  where the WatchLists app still reads it. Repos move over one commit
  each, on a branch, in the HobbyProjectOverview repo sweep.
- Supersedes the TODO.md part of #2 ("TODO.md summary").
- Rejected: keeping the summary in TODO.md and adding notes there. TODO.md
  is Claude's working list and churns on every branch; the user's notes
  and the app's commits would conflict with it.

## 5. Mode 4 Closure and the Cleanup task (active)

2026-12-19, plan: [plans/closure-mode.md](plans/closure-mode.md).

- **Mode 4 Closure** ("close the project"): inventory every place open
  work hides (plans, TODO, NOTES, CHANGES, IDEAS, git, live services and
  keys), ask topic by topic (do / drop / keep as check / move), plan the
  last edits, execute, then re-inventory until only checks remain. Drops
  are recorded in a CHANGES "Closure" entry so a reopen doesn't propose
  them again. "Close the project" counts as asking to merge; the GitHub
  repo is never archived.
- **Checks** live as the only open NOTES.md Next steps, each starting with
  `Check:`, and the summary says `Status (date): closed - <why>`. Planned
  as a separate "Remaining checks" section; changed because the
  HobbyProjectOverview parser only reads "Next steps" (tested with
  `app/notes.py`).
- **Cleanup** ("clean up"; a task, not a mode; Closure runs it twice):
  move what finished items taught into README / CHANGES / guides, then
  delete completed TODO and Next-steps items, finished plans and renders
  no longer valid (one confirmation for the file list). Only on request,
  not before every merge.
- Rule exceptions this needed: TODO items may be deleted in a cleanup, and
  the artifact rule allows deleting finished plans and invalid renders in
  a cleanup. The NOTES.md Log and IDEAS.md stay untouched.

## 6. Full parallel structure for Mistral Vibe (active)

2026-12-20, plan: [plans/vibe-parallel-structure.md](plans/vibe-parallel-structure.md).

The repo now syncs to both `~/.claude/` (Claude Code) and `~/.vibe/`
(Mistral Vibe). Decisions:

- **Separate guide files**: `guides/` stays Claude-specific (unchanged);
  `guides/vibe/` holds Vibe-adapted versions. Rejected: neutralizing the
  existing guides to be tool-agnostic (loses tool-specific hints like
  `/clear` vs `/new`, `CronCreate` vs `cron` tool).
- **No Vibe hooks**: AGENTS.md instructions are sufficient. Rejected:
  porting `block-main-mutations.js` and `stage-ideas-md.js` to Vibe's
  `hooks.toml` format (different hook system, more maintenance for
  marginal benefit).
- **Two install scripts**: `global/install.sh` (Claude, unchanged) and
  `global/install-vibe.sh` (Vibe, new). Rejected: one script handling
  both (couples two mostly-independent concerns).
- **File naming**: Vibe loads `~/.vibe/AGENTS.md` (plural), not
  `AGENT.md`. The existing `~/.vibe/AGENT.md` was renamed to
  `~/.vibe/AGENTS.md`.

New files: `global/AGENTS.md`, `global/install-vibe.sh`,
`guides/vibe/{deployment,session-hygiene,verification,working-modes}.md`,
`templates/repo/AGENTS.md`.

## 7. Vibe mode schema: two axes instead of a pipeline (active)

2026-12-21, plan: [plans/mode-schema.md](plans/mode-schema.md).

- **Two independent axes** in the Vibe docs only: Definition (Plan,
  Design - what exists before code) x Cadence (Stepwise, Build, Away -
  how execution runs). A Definition mode never auto-starts a cadence.
- **Execution rule**: after a confirmed Plan or Design, "execute the
  plan" / "execute" / "build" always opens the cadence question
  (Stepwise / Build / Away, structured question, no default). Direct
  tasks skip it and default to Build silently. Rejected: keeping the
  Plan -> Build pipeline (a long autonomous run gives few steering
  points in Vibe, where queued messages only land at turn boundaries).
- **Stepwise cadence** ("stepwise", "step by step"): one numbered plan
  step per turn - do, test, commit, stop, report, wait for "continue".
- **Named modes** replace Mode 1/1b/2/3/4 in `global/AGENTS.md` and
  `guides/vibe/`; the Claude-side docs keep the numbered modes.
  Rejected: renaming both sides (the numbered schema works for Claude).
- **Closure** (decided 2026-12-21, after the plan): Closure's "execute
  the plan" also opens the cadence question; applied to
  `guides/vibe/working-modes.md` and `global/AGENTS.md` in this branch.

## 8. Offer merge after any mode; offer deploy after build (active)

2026-12-21. Vibe-side only (`global/AGENTS.md`,
`guides/vibe/working-modes.md`).

- **Merge offer**: merging to main still happens only when asked, but
  after any mode completes the agent always offers the merge. At the
  end of Plan mode this includes offering to merge the plan branch, so
  the confirmed plan lands on main. Reason: after the mode-schema
  build the agent waited to be asked instead of offering.
- **Deploy offer**: after each successful build completion, offer
  deploy when a target exists - do not wait to be asked.

## 9. Communication style rules for both tools; Vibe Away drift fix (active)

2026-12-28, plan: [plans/communication-style.md](plans/communication-style.md).

- **Communication rules** in `global/AGENTS.md` ("How to work with me")
  and `global/CLAUDE.md` ("Decisions"): plain function-oriented wording
  for Dorus, who does not read code (code references explained in one
  plain sentence or left out; mechanisms may be named); pros and cons
  plus a recommendation whenever options or a decision are presented;
  multiple-choice questions via the structured question tool; a
  "continue planning" option on plan confirmations. Pronoun rule: "I"
  and "you" work in plain prose; names ("Dorus", agent name) only where
  both parties could plausibly be meant - typically multiple-choice
  options.
- **Cadence question** (Vibe side): the options carry pros/cons and
  Vibe states a recommendation; "no default" means no silent cadence
  pick, not "no recommendation" (decision 2026-12-28).
- **Claude side included** (decision 2026-12-28, overriding the
  Vibe-only scope): the same rules in `global/CLAUDE.md` and
  `guides/working-modes.md` (Mode 1 exit notes the "continue planning"
  option). The question-tool rule already existed there ("Ask via
  AskUserQuestion").
- **Drift fix** (Vibe side): the deployed `~/.vibe/guides/working-modes.md`
  carried the owner decision of 2026-12-26 (no hourly self-resume in
  Away mode) that had never landed in the repo; the repo guide now
  matches it and the `global/AGENTS.md` Away line is corrected. Running
  `global/install-vibe.sh` would otherwise have overwritten the deployed
  decision with the stale repo text. The Claude side keeps its hourly
  self-resume (CronCreate) - the decision was Vibe-specific.
- **README.md**: the "Kept short (~70 lines)" claim for
  `global/CLAUDE.md` dropped (already stale at 90 lines).

## 10. global/AGENTS.md normalized to clean markdown (active)

2026-12-28, branch chore/normalize-agents-md.

The file had been stored as escaped markdown since its creation
(CHANGES #6): literal backslash-escapes (`\#`, `\-`, `\~`, `\_`),
`&#x20;` space entities and a blank line between every line - probably
an escaping accident of the tool that wrote it. Normalized to clean
markdown, the same format as `global/CLAUDE.md`. Wording unchanged
(verified: zero backslashes and entities left, word-token count differs
by exactly the 60 removed entity tokens, full read-through). Future
edits no longer have to match the escaped style byte-for-byte.
