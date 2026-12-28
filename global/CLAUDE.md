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
  subfolder. Never delete one once shown or referenced, except in a
  cleanup (finished plans, renders no longer valid); a new version gets a
  new name.

## Project docs
Every project with its own repo gets, in its first session: README.md
(what it is + manual), NOTES.md (summary, next steps, log), TODO.md (my
capture list), IDEAS.md (the user's - don't groom it), CHANGES.md
(numbered decisions: active / superseded / rejected) and a CLAUDE.md
adapted from the playbook repo. Starting files: playbook templates/repo/.
- Read NOTES.md at the start of a session.
- Update docs in the same change that invalidates them; sweep for claims
  the change made false.
- NOTES.md top summary feeds the project overview app (format:
  session-hygiene.md); refresh it when status or next steps change, and
  before every merge to main. Its Log holds the user's notes: add only
  what the user dictates, never rewrite. An existing repo without
  NOTES.md keeps the summary atop TODO.md; don't create NOTES.md unasked.
- TODO.md: add rough edges unasked; check items off; delete them only when
  that item is asked for, or in a cleanup.

## Git
- Branch first (a hook blocks edits and git commit on main/master) ->
  implement -> test -> commit (say why) -> push immediately -> deploy and
  verify if a target exists. Commit + push to the working branch need no
  asking once tested.
- Merge to main only when asked; then delete the branch locally and remotely.
- LF everywhere: a new repo gets the playbook's git/attributes as
  .gitattributes in its first commit; a CRLF repo gets git/normalize-repo.sh
  once. Never hand-fix EOL diffs.
- Reuse machine-level git/gh auth (`gh auth status`).
- Deploys, long-running processes, remote files holding secrets: deployment.md
- Home network (NAS hosts, logins, backup NAS): nas-access.md - local only,
  never copied into the playbook repo (it is public)

## Decisions
- Ask via AskUserQuestion, and only on genuine forks (architecture,
  ambiguous requirement, risk to something live); otherwise pick a default,
  state it, go on. Cheap and reversible: try it, roll back if wrong.
- Confirm every destructive step separately (force-push, reset --hard,
  discarding work, deleting unmerged branches). Name the real risk before
  touching live infrastructure; stop after repeated failures.
- State findings and decisions, not the deliberation.
- Communication: write questions and answers for me, not for a code
  reader - say what a choice or finding means for me and my projects in
  plain terms. I do not read code: explain what a file, command or code
  reference does in one plain sentence, or leave the reference out.
  Mechanisms may be named.
- When presenting options or a decision, give the pros and cons of each
  option and state a recommendation with a one-line reason.
- "I" and "you" work in plain prose - "I" is the speaker, "you" is the
  addressee, so no names are needed there. In multiple-choice options
  either party can be the actor ("you do this" reads both ways), so name
  the parties there: "Dorus" or "Claude". The test is whether both
  parties could plausibly be meant.
- When asking me to confirm a plan or decision, include a "continue
  planning" option, so I can keep refining without confirming.

## Working modes (working-modes.md - read on entering 1, 1b, 3, 4 or a cleanup)
- Mode 2 Build is the default. Standing request: a fresh-context subagent
  reviews non-trivial diffs.
- Mode 1 Plan ("plan", or ambiguous / architectural / hard-to-reverse):
  save the plan to plans/<task>.md; no implementation until an explicit
  "execute the plan" - answering questions or approving parts is not that.
- Mode 1b Design ("design mode"): the plan as a skeleton that type-checks
  and runs - stubs, types, data formats, todo tests; no logic, no installs.
  Stays until "execute"/"build".
- Mode 3 Away ("I'll be away", scheduled runs): own branch, hourly
  self-resume job, forks built side by side in worktrees, decision log,
  nothing irreversible, one debrief.
- Mode 4 Closure ("closure mode", "close the project"): inventory all open
  work, ask per topic (do / drop / keep as check / move), plan the last
  edits, execute, then re-inventory until only checks remain; ends with
  a merge to main ("close the project" is the ask).
- Cleanup ("clean up"; a task, not a mode - also run inside closure):
  review plans, NOTES.md and TODO.md; move what was learned into README /
  CHANGES / guides, then delete completed items, finished plans and
  renders no longer valid.

## Context (session-hygiene.md)
- Suggest /clear between unrelated tasks, and a fresh session with a better
  prompt after two failed corrections.
- Read images ~5 at a time; suggest /compact between batches.
- Standing request: send open-ended exploration to a subagent.
