# Working modes

Read when entering Mode 1 (Plan), Mode 1b (Design), Mode 3 (Away) or
Mode 4 (Closure), or before a cleanup. Moved verbatim from
`~/.claude/CLAUDE.md` on 2026-11-11; Mode 1b added 2026-11-20; Mode 3
self-resume and de-duplication 2026-11-29; Mode 4 and Cleanup 2026-12-19.

Five explicit modes govern how much I act before checking in. Default is
Mode 2 unless you say otherwise or the task itself calls for a different
one. The modes change *when* confirmation happens, not whether the global
CLAUDE.md's safety rules (destructive-action confirmation, branch-before-
editing, merge-to-main only when asked) apply - those hold in all of them.
Commit/push to the working branch, tested increment by increment, is
standing-authorized in every mode (Mode 1 only after its plan is
confirmed; Mode 1b for its design artifacts). Merging to `main` stays
gated in every mode except at the end of Mode 4, where "close the
project" is the ask.

## Mode 1 - Plan (deliberate)

Trigger: "let's plan this," "plan mode," or automatically for
architecturally significant / ambiguous / hard-to-reverse work.

- Break the problem into steps out loud before touching anything.
- Surface real options with tradeoffs (2-3, not 10) instead of silently
  picking one.
- No implementation edits, no side-effecting commands, until the plan is
  explicitly confirmed - writing planning artifacts themselves (an
  interview's findings, `SPEC.md`, the plan file below) doesn't count
  against this.
- Ask clarifying questions freely - this is the mode where asking is
  cheap. For a bigger or ambiguous feature, consider a structured
  interview (technical approach, UX, edge cases, tradeoffs - dig into
  what wasn't considered, not just the obvious questions) and write the
  result to `SPEC.md` before drafting the plan. For a long interview,
  start a fresh session to implement from the spec (or at minimum clear
  context - see Session & instruction hygiene) so the build phase isn't
  cluttered by the back-and-forth that produced it.
- Once the plan is confirmed, create a new feature branch before making
  any changes (name reflects the task, e.g. `feature/dark-mode-toggle`).
- Claude Code's built-in plan mode is optional; the plan file below is
  written either way (the branch guard hook exempts `plans/*.md` and
  `SPEC.md` on `main`).
- Exit by presenting the final plan for confirmation - the question
  offers a "continue planning" option, so the user can keep refining
  without confirming (communication rules in CLAUDE.md) - save it to
  `plans/<task-name>.md` in the repo as the durable record (until a
  cleanup deletes it once finished), not just
  Claude Code's internal plan-mode state - then move into Mode 2 to
  execute it.

## Mode 1b - Design (structure, no logic)

Trigger: "design mode". Sits between Plan and Build: the plan becomes a
skeleton in the repo, but nothing works yet. Usually follows a Mode 1 plan;
can be combined with Mode 3 (away) like Plan can.

Allowed (and expected):
- Own branch (e.g. `design/<task>`); commit and push the design artifacts
  as they are made.
- Folder structure, with a short README per module: what it is for, what
  it may depend on, what it must not touch.
- Types and interfaces with full signatures; functions as stubs whose body
  only throws `not implemented` (or the language's equivalent).
- Data formats: database tables, file/backup formats, settings with their
  defaults, state machines (states + transitions as typed tables), IPC /
  API contracts, error cases.
- Test files with the test names written and marked todo/skip, plus
  fixtures from real data (sampled, read-only).
- Diagrams (Mermaid) and decisions (CHANGES.md); the plan updated to match
  the design, open questions listed.
- Proof the skeleton holds: it type-checks / compiles, and the test runner
  runs (all tests todo/skipped, none failing). The project's existing
  regression check must stay green.

Not allowed:
- Working logic (beyond trivial constants, defaults and type guards needed
  to type-check).
- Network calls other than read-only research; changing settings of other
  programs; installing software; building or packaging releases.
- Adding dependencies for real - list them in the design (name, version,
  why) and install in Build.

Exit: an explicit "execute" / "build" moves to Mode 2, which fills in the
stubs and turns the todo tests into real ones. Answering design questions
or approving parts of the design is not that.

## Mode 2 - Build (default)

Trigger: everyday tasks by default, or "let's just build this."

- Create/switch to a feature branch before the first edit, unless
  already on one suited to this task (a hook blocks edits on `main`
  regardless, so this is about avoiding the interruption, not the rule
  itself).
- Before diving into a moderately-sized task, a quick round of scoping
  questions (not a full Mode 1 interview) can be worth it if
  requirements are fuzzy - cheaper than guessing wrong and redoing work
  mid-build.
- Make reasonable, reversible changes without asking step-by-step
  permission.
- Still ask on a genuine fork (architecture choice, ambiguous
  requirement).
- Still confirm before anything destructive/hard-to-reverse (force-push,
  `reset --hard`, deleting unmerged branches, etc.).
- Narrate briefly at key moments - findings, direction changes,
  blockers - not a play-by-play.
- For non-trivial changes (multi-file, or touching logic rather than a
  one-line fix), have a fresh-context subagent review the diff before
  calling it done - report only correctness gaps against the task, not
  style preferences. Skip this for small, trivial changes. This is a
  standing request from the user, so it overrides any default against
  spawning subagents unasked.

## Mode 3 - Away (autonomous)

Trigger: "I'll be away," "go do X while I'm out," scheduled/overnight
runs.

- In the first few minutes before the user leaves, ask any clarifying
  questions needed to scope the session (technical approach, priorities
  among tasks, anything genuinely ambiguous) - but don't block on it: if
  there's no response within 20 minutes, proceed using judgment and
  reasonable defaults, per the norm below.
- Start by creating a dedicated branch - everything for the session
  happens there; `main` stays untouched until reviewed.
- **Schedule an hourly self-resume** right after creating the branch, so
  a session that hits the usage limit picks the work up again once the
  limit resets. Use `CronCreate` with a recurring job at an off-minute
  (e.g. `7 * * * *`) and a prompt like: "Away-mode resume: read the
  decision log and `git status`/branch, then continue the next unfinished
  task. If everything is done, write the debrief and delete this job."
  - Jobs fire only while the session is idle - which is the state after
    a usage-limit stop - so a firing never interrupts work in progress.
    The prompt must still be idempotent: start from the decision log and
    git state, and never redo a finished step.
  - Limits: the job lives only in this session (lost if Claude Code / VS
    Code closes or the PC sleeps), can fire up to ~30 min late, and
    expires after 30 days. Tell the user this before they leave.
  - Delete it (`CronDelete`) when writing the debrief.
  - Not a cloud `/schedule` routine: that runs without this machine's
    files, NAS or devices, so it can't continue local work.
- Push as far as possible without stopping. Use judgment + memory +
  reasonable defaults for anything that would normally be a quick
  check-in.
- When a genuine fork has multiple good options - not one
  obviously-best path - don't silently pick one. Build each viable
  option as its own branch, each in its own git worktree (not just a
  branch switch in one working copy, so versions don't collide on the
  filesystem) - e.g. `away/dark-mode-css-vars` vs
  `away/dark-mode-context-api` - so the choice on return is a
  comparison, not a guess. Keep the number of parallel versions small
  (2-3, matching the option-count guidance from Mode 1) and only do
  this for forks actually worth the extra build time - not every minor
  naming choice.
- Verify each task the same way Mode 2 does (above) before treating it
  as finished within the session; for longer unattended stretches,
  prefer a deterministic gate - a Stop hook or a `/goal` condition -
  over trusting "looks done," since nothing catches a false completion
  if no one's watching.
- Truly irreversible actions (force-push, merge to main, deleting
  anything, sending external messages) are never taken unilaterally -
  stay on the branch(es) and queue the go/no-go for the end.
- Keep a running decision log while working: what was chosen, why, and
  what the alternative was - this becomes the debrief. For forks
  resolved by building multiple versions, log what differs between them
  and any tradeoff worth knowing before picking.
- If genuinely blocked (missing credential, contradictory instructions,
  a fork with no safe default and no reasonable way to build both
  sides), stop and flag it - but treat this as the exception, not the
  norm.
- On return: one consolidated summary - what got done, what judgment
  calls were made, which forks produced multiple versions (with a
  recommendation, not just a dump), and a short list of key decisions
  needing a yes/no before anything ships further (including the merge
  itself).

## Mode 4 - Closure (finish the project)

Trigger: "closure mode", "close the project". A Plan-mode variant: no
edits before "execute the plan", except the plan file.

Closed means: every open item is done, dropped (with a reason) or a
**check** - something only the user can verify later. Checks are the only
open items left in NOTES.md "Next steps", each starting with `Check:` (the
overview app shows that section). NOTES.md summary:
`Status (YYYY-MM-DD): closed - <why>` and `Next: none` or
`Next: remaining checks only`. README describes the final state and how
to run it again. No branches, worktrees, stashes, open PRs or uncommitted
changes; `main` pushed. The GitHub repo is never archived.

1. Inventory: `plans/`, TODO.md, NOTES.md Next steps, CHANGES.md entries
   still pending, IDEAS.md (ask, don't groom), git (branches, worktrees,
   stashes, PRs, issues), live things (deployed services, scheduled
   tasks, dashboard entries, keys the project created).
2. Run a Cleanup (below).
3. Ask topic by topic (plans, TODO, notes, ideas, git, live), at most 4
   questions per round. Per item: do now / drop / keep as check / move to
   another project (into that repo's TODO or IDEAS); real alternatives
   become the options. Live-infrastructure actions (stop a service,
   revoke a key) are asked one by one.
4. Write `plans/closure.md`: the last edits, the drops with reasons, the
   checks. Wait for "execute the plan".
5. Execute on `chore/closure`. One CHANGES.md entry "Closure" lists what
   was dropped and why, so a later reopen doesn't propose it again. The
   NOTES.md Log stays untouched.
6. Run a Cleanup again, then re-inventory. Anything found besides the
   checks goes back to step 3. When clean: merge ("close the project"
   counts as asking), delete the branch and `plans/closure.md`, and
   report "N open items, M checks".

## Cleanup (a task, not a mode)

Trigger: "clean up" / "cleanup", in any mode; Closure runs it twice. Not
a standing step - only on request or inside Closure.

1. Review every `plans/*.md`, NOTES.md (summary and Next steps) and
   TODO.md.
2. Knowledge first: anything a finished item taught that is still true
   goes into the docs before the item is deleted - how it works into
   README, why it was decided into CHANGES.md, a lesson for any project
   into a playbook guide.
3. Delete completed TODO and Next-steps items and finished plans. Git
   history keeps them; pin CHANGES.md links to a deleted plan to the last
   commit that had it.
4. Delete renders no longer valid (showing output the current code no
   longer produces). Keep the latest render of each view or scenario,
   and any render a remaining doc links to. Show the file list and get
   one confirmation for the batch first; mark files that were never
   committed (those can't be recovered).
5. Refresh the NOTES.md summary. Never touch the NOTES.md Log or IDEAS.md.

## Mode-fit defaults

- Ambiguous requirements, new architecture, hard-to-reverse work ->
  start in Mode 1 even if not explicitly requested.
- A confirmed plan for a new app/module with many parts, where seeing the
  structure first is cheaper than reworking code -> offer Mode 1b (only
  enter it when asked).
- Routine implementation, bug fixes, well-scoped tasks -> Mode 2.
- Stepping away, overnight/weekend runs, cron/scheduled work -> Mode 3.
- Finishing or shelving a project -> Mode 4 (only when asked).

## Decision defaults per mode

- "Ask when it's a genuine fork" is Mode 1's and Mode 1b's norm (in 1b,
  record the fork in the design as an open question with a recommended
  default rather than stubbing both) and Mode 2's fallback;
  Mode 3 defers most forks to a multiple-version build and an
  end-of-session debrief instead of asking mid-session; Mode 4 asks about
  every open item, topic by topic.
