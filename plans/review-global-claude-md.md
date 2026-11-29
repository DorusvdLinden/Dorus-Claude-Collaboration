# Review: global CLAUDE.md (2026-11-29)

Scope: `~/.claude/CLAUDE.md` (identical to this repo's `CLAUDE.md`), read
together with `guides/`, `hooks/` and `~/.claude/settings.json`. Sync state:
CLAUDE.md, all four guides and both hooks are identical to their deployed
copies.

Overall: the file is in good shape. It is short and grouped by topic, and its
pointers to guides work. The findings below are the places where it says
something false, can't be followed, or lets things drift between repos.

## A. Claims that are false or overstated

1. **"Branch before editing (a hook enforces this)": only partly true.**
   `block-main-mutations.js` is wired to `Edit|Write|NotebookEdit` and
   `Bash`. It is not wired to the **PowerShell** tool, which is the primary
   shell on this machine. A `git commit` through PowerShell on `main` is
   therefore never blocked. Edits made through Bash (`sed -i`, heredoc `>`)
   also aren't blocked, because the hook only parses `git commit` there. In
   auto mode the harness encourages Bash edits.
   - Fix: add a `PowerShell` matcher in settings.json (hook change, mirrored
     in `hooks/`), and change the wording to "a hook blocks Edit/Write and
     git commit on main".
2. **README says CLAUDE.md is ~75 lines; it is 91.** Update README (and
   tick the existing README TODO at the same time).

## B. Instructions Claude can't carry out as written

3. "Clear context between unrelated tasks", "compact between batches" and
   "after two failed corrections, restart with a better prompt": `/clear`,
   `/compact` and restarting are user actions. Reword these as Claude
   *proposing* them, e.g. "suggest /clear (with a handoff prompt) when...",
   so Claude doesn't silently skip them.
4. "Every repo gets that .gitattributes" and "a project CLAUDE.md (adapted
   from Dorus-Claude-Collaboration)" don't give a path. In another project
   Claude has to guess where that repo is. Add the path once:
   `~/OneDrive/Documents/GitHub/Dorus-Claude-Collaboration` (git/attributes
   is also at `~/.config/git/attributes`).

## C. Rules that cause friction or drift

5. **TODO.md summary: "refresh it in every commit".**
   - The format isn't pinned. The rule names 3 things (what, status, next),
     but this repo uses 5 labelled lines (description / Status / Latest /
     Next / Updated). The watchlist app parses these, so 24 repos will
     drift. Pin the exact format: either a line template in CLAUDE.md or
     a small example in session-hygiene.md.
   - "Every commit" makes every branch edit the same top lines, which means
     a merge conflict on TODO.md at nearly every merge, plus noise commits.
     Proposed: refresh it when status or next steps change, and always
     before a merge to main.
6. **"Create all four [docs] plus a project CLAUDE.md in the first
   session"** fires for every folder, including a one-off script or a
   scratch clone. It also partly contradicts session-hygiene's "don't
   scaffold empty doc files upfront". Proposed: "for every project that
   gets its own repo", with IDEAS.md allowed to start empty.
7. **Mode 1 vs Claude Code's built-in plan mode** (EnterPlanMode /
   ExitPlanMode). Neither the file nor the guide says whether Mode 1 means
   using the native mode. The native mode restricts file writes, which
   clashes with "save it to plans/<task>.md". Proposed: one line saying
   Mode 1 is the rule set, the native plan mode is optional, and the
   plan file is written regardless (the hook already exempts it on main).
8. **Subagent review and exploration.** The harness now says "do not spawn
   agents unless the user asks". CLAUDE.md is the user asking, but only
   implicitly. Make it explicit: "standing request: use a fresh-context
   subagent for ...", so the harness default doesn't override it.

## D. This repo's own hygiene

9. This repo's `CLAUDE.md` *is* the global file. So the repo has no
   project-specific CLAUDE.md, against its own rule, and the "ask before
   re-syncing to ~/.claude" rule lives only in the README and guides.
   Inside this repo the same text also gets loaded twice (~1.2k tokens).
   Options:
   - (a) Move the global text to e.g. `global/CLAUDE.md` (copied to
     `~/.claude/CLAUDE.md`) and give the repo a short project CLAUDE.md
     with the sync rules. Cleanest, but README and guide links change.
   - (b) Keep it as is and add one "Sync" line to the global file. That
     costs every project a line it doesn't need.
   - Recommendation: (a). **Decided 2026-11-29: (a).**

Decided 2026-11-29 for item 5: refresh the summary when status or next
steps change, and always before a merge to main.

## E. Requested addition: hourly auto-resume in Mode 3 (Away)

10. You asked for this on 2026-11-29: if the session hits the usage limit
    while you're away, it should pick the work back up by itself.
    - Mechanism: at the start of a Mode 3 session, Claude calls
      `CronCreate` with a recurring job at an off-minute (e.g.
      `7 * * * *`) and a prompt along the lines of "Away-mode resume:
      read the decision log, check `git status` and the branch, then
      continue the next unfinished task; if everything is done, write the
      debrief and delete this job." Checked against the tool: jobs fire
      only while the session is idle, which is exactly the state after a
      usage-limit stop, so a firing does nothing harmful mid-turn.
    - Limits, stated in the guide: the job lives only in that session, so
      it is lost if Claude Code or VS Code closes or the PC sleeps. It
      runs up to ~30 min late. It expires after 30 days. Claude deletes it
      (`CronDelete`) at the debrief.
    - The resume prompt has to be idempotent. A firing while work is
      still in progress must not start anything twice. This is why it
      starts from the decision log and git state.
    - Where: one line in CLAUDE.md's Mode 3 bullet ("schedules an hourly
      self-resume"), and the full rule in `guides/working-modes.md`
      Mode 3.
    - Rejected: a cloud `/schedule` routine. It runs in the cloud without
      this machine's files, NAS or devices, so it can't continue local
      work.

## F. Simplification pass (2026-11-29)

This pass takes the current file plus items 1-10 together and makes the
result shorter. It does not add to the file.

What gets cut or merged:
- **Rules the harness already enforces:** "persist durable cross-session
  facts" (the built-in memory instructions say the same thing). Dropped.
- **The same idea said twice:**
  - "Prefer cheap empirical check" (Verify) and "cheap reversible
    experiment" (Decisions) become one line each, in different senses:
    one is about checking, the other about deciding.
  - "Commit + push standing-authorized" folds into the Git loop line.
  - "Name the real risk" and "confirm destructive" become one bullet.
  - "Visual output: fresh render" moves into Artifacts.
  - Mode 2's "feature branch, reversible changes without asking" repeats
    Git and Decisions. Dropped.
- **Planned additions made smaller:**
  - Item 7 (native plan mode) gets no line of its own. "Plan saved to
    plans/<task>.md" already settles it.
  - Item 8 (subagent standing request) becomes two words inside existing
    bullets.
  - Item 4 (path) becomes one mention in the header, which every later
    "playbook repo" reference uses.
  - Item 5 (TODO format) goes into session-hygiene.md, not CLAUDE.md.
- **Mode 1b** shrinks from 4 lines to 2, because the guide holds the
  detail and is read on entry.

Result: about 65 lines instead of 91, with all ten fixes in.

### Draft global CLAUDE.md

```markdown
# Standard work process

Portable rules for every project; project specifics go in the project's own
CLAUDE.md. Playbook repo: ~/OneDrive/Documents/GitHub/Dorus-Claude-Collaboration.
Detail lives in ~/.claude/guides/ - read the named guide when its trigger applies.

## Verify
- Re-check remembered paths, names, config and credentials before relying
  on them.
- Set up a fast regression check early; run it after every relevant change,
  unasked. Untested = unknown.
- If a real target exists (device, server), verify there before "done".
- Root-cause with evidence (logs, actual state, minimal repro); prefer a
  cheap empirical check over reasoning from docs; drop a hypothesis the
  evidence contradicts.
- Credentials, stale processes, fixtures, high-stakes reviews: verification.md

## Artifacts
- Rendered output: a fresh render after every relevant change.
- Durable things (renders, specs, plans) live in the repo, in a per-task
  subfolder. Never delete one once shown or referenced; a new version gets
  a new name.

## Project docs
Every project with its own repo gets, in its first session: README.md
(what it is + manual), TODO.md (my capture list), IDEAS.md (the user's -
don't groom it), CHANGES.md (numbered decisions: active / superseded /
rejected) and a CLAUDE.md adapted from the playbook repo.
- Update docs in the same change that invalidates them.
- TODO.md: add rough edges unasked; check items off, never delete unless
  asked. Its top summary feeds the watchlist app (format:
  session-hygiene.md); refresh it when status or next steps change, and
  before every merge to main.

## Git
- Branch (hook-enforced) -> implement -> test -> commit (say why) -> push.
  Commit + push to the working branch need no asking once tested.
- Merge to main only when asked; then delete the branch locally and remotely.
- LF everywhere: a new repo gets the playbook's git/attributes as
  .gitattributes in its first commit; a CRLF repo gets git/normalize-repo.sh
  once. Never hand-fix EOL diffs.
- Reuse machine-level git/gh auth (`gh auth status`).
- Deploys, long-running processes, remote files holding secrets: deployment.md

## Decisions
- Ask via AskUserQuestion, and only on genuine forks (architecture,
  ambiguous requirement, risk to something live); otherwise pick a default,
  state it, go on. Cheap and reversible: try it, roll back if wrong.
- Confirm every destructive step separately (force-push, reset --hard,
  discarding work, deleting unmerged branches). Name the real risk before
  touching live infrastructure; stop after repeated failures.
- State findings and decisions, not the deliberation.

## Working modes (working-modes.md - read on entering 1, 1b or 3)
- Mode 2 Build is the default. Standing request: a fresh-context subagent
  reviews non-trivial diffs.
- Mode 1 Plan ("plan", or ambiguous / architectural / hard-to-reverse):
  save the plan to plans/<task>.md; no implementation until an explicit
  "execute the plan" - answering questions or approving parts is not that.
- Mode 1b Design ("design mode"): the plan as a skeleton that type-checks
  and runs - stubs, types, data formats, todo tests; no logic, no installs.
  Stays until "execute"/"build".
- Mode 3 Away ("I'll be away"): own branch, hourly self-resume job, forks
  built side by side in worktrees, decision log, nothing irreversible, one
  debrief.

## Context (session-hygiene.md)
- Suggest /clear between unrelated tasks, and a fresh session with a better
  prompt after two failed corrections.
- Read images ~5 at a time; suggest /compact between batches.
- Standing request: send open-ended exploration to a subagent.
```

### Matching guide trims (optional, same branch)
- session-hygiene.md, "Memory & continuity": the first bullet repeats the
  harness memory rules. Keep only the two lines specific to you: scoping
  memory to what's reusable, and a Mode 3 decision log not being memory.
- working-modes.md: the opening paragraph and each mode's "commit and push
  ... same standing authorization" bullet say the same thing four times.
  Keep it once, at the top.

## Not changing

- The Verify, Artifacts, Git and Decisions sections are clear and
  consistent with the guides. No cuts proposed. Every line passes the
  "would removing it cause mistakes?" test.

## Execution (after confirmation)

Branch `chore/claude-md-review`, then:
1. Edit CLAUDE.md for the items you choose, plus README and guides where
   they're affected.
2. Mode 3 auto-resume (item 10) in CLAUDE.md and working-modes.md.
3. Hook: add the PowerShell matcher (settings.json + `hooks/` copy), then
   test it by trying a commit on main through PowerShell and through Bash.
4. CHANGES.md entry, then refresh the TODO.md summary.
5. Commit and push, then ask before re-copying to `~/.claude/`.
