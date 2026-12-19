# Plan: Closure mode (2026-12-19)

Status: draft. Nothing is implemented until "execute the plan".

## Your request

> Closure: I want to be able to close the project, so propose all last
> edits in a last plan. Only checks can be left. Ask me for each topic if
> (and if there are options show options). Clean up all plans (delete done
> stuff, and include notes and todo) upfront and as last step so no things
> are left.

## What I'd add to it

1. **A trigger and a name.** Call it "Mode 4 Closure", triggered by
   "closure mode" or "close the project". It is a Plan-mode variant: no
   edits until "execute the plan".
2. **A definition of "closed".** The end state, which can be checked:
   - Every open item is either done, dropped (with a reason), or a
     **check**.
   - A check is something only you can verify later, e.g. "try it on the
     second machine". Checks go in one "Remaining checks" list in
     NOTES.md and nowhere else.
   - NOTES.md summary: `Status (date): closed - <one line why>` and
     `Next: none` (or `Next: remaining checks only`). The overview app then
     shows the project as closed.
   - README describes the final state and how to run the project again,
     so reopening it later is cheap.
   - No open branches (local or remote), worktrees, stashes, uncommitted
     changes or open PRs. `main` is pushed.
3. **One inventory covering everything, not just plans/TODO/NOTES.**
   The places open work hides:
   - `plans/*`, TODO.md, NOTES.md "Next steps", CHANGES.md entries still
     marked as experiments or pending;
   - IDEAS.md: this is yours, so I ask about it and never groom it;
   - git: branches, worktrees, stashes, open PRs and issues;
   - live things: deployed containers or services, cron or scheduled
     tasks, dashboard entries (nas-dashboard), API keys and credentials
     the project created.
4. **Ask per topic, grouped so it isn't 40 questions.** Each item gets the
   same choices: **do it now** (it goes into the closure plan), **drop
   it** (recorded with a reason), **keep as check**, or **move to another
   project** (copied into that repo's TODO or IDEAS). Where an item has
   real alternatives, those become the options instead. The question tool
   takes at most 4 questions per round, so I go topic by topic
   (plans -> TODO -> notes -> ideas -> git -> live things).
5. **Record what was dropped.** One CHANGES.md entry, "Closure", lists
   each dropped item with its reason. Otherwise a later reopen will
   propose the same things again.
6. **Rules that need an explicit exception:**
   - "Never delete an artifact once shown or referenced": closure is
     allowed to delete done plans, because git history keeps them.
     CHANGES.md links to a deleted plan get pinned to the last commit that
     had it.
   - The NOTES.md Log stays untouched (your notes). Only the summary and
     "Next steps" get cleaned.
   - Live infrastructure: stopping a service or revoking a key is asked
     for item by item, never bundled. The GitHub repo is never archived
     (decided below).
7. **Cleanup twice, as you said, plus a final count.**
   - Phase 1 (up front): inventory, then clean up plans and lists, then the
     questions, then the closure plan in `plans/closure.md`.
   - Phase 2: after "execute the plan", the edits on branch
     `chore/closure`, tested as usual.
   - Phase 3 (last step): the same inventory again. It must find nothing
     except the "Remaining checks" list. Then merge (closure counts as
     asking to merge), delete the branch, and delete `plans/closure.md`
     itself. Report the final count, e.g. "0 open items, 2 checks".

## Proposed text

### global/CLAUDE.md (one bullet under Working modes)

```markdown
- Mode 4 Closure ("closure mode", "close the project"): inventory all open
  work, ask per topic (do / drop / keep as check / move), plan the last
  edits, execute, then re-inventory until only checks remain.
```

### guides/working-modes.md (new section after Mode 3)

```markdown
## Mode 4 - Closure (finish the project)

Trigger: "closure mode", "close the project". A Plan-mode variant: no
edits before "execute the plan", except the plan file.

Closed means: every open item is done, dropped (with a reason) or a
check - something only the user can verify later, listed under
"Remaining checks" in NOTES.md and nowhere else. NOTES.md summary says
`Status (date): closed - <why>` and `Next: none` (or "remaining checks
only"). README describes the final state and how to run it again. No
branches, worktrees, stashes, open PRs or uncommitted changes; main pushed.

1. Inventory: plans/, TODO.md, NOTES.md Next steps, CHANGES.md entries
   still pending, IDEAS.md (ask, don't groom), git (branches, worktrees,
   stashes, PRs, issues), live things (deployed services, scheduled
   tasks, dashboard entries, keys the project created).
2. Run Cleanup (section above): knowledge into the docs, then delete
   completed items and finished plans.
3. Ask topic by topic (plans, TODO, notes, ideas, git, live). Per item:
   do now / drop / keep as check / move to another project; real
   alternatives become the options. Live-infrastructure actions (stop a
   service, revoke a key) are asked one by one. The GitHub repo is never
   archived.
4. Write plans/closure.md: the last edits, the drops with reasons, the
   checks. Wait for "execute the plan".
5. Execute on chore/closure; one CHANGES.md entry "Closure" lists what
   was dropped and why. The NOTES.md Log stays untouched.
6. Run Cleanup again, then re-inventory. Anything found besides the
   checks goes back to step 3.
   When clean: merge (closure counts as the ask), delete the branch and
   plans/closure.md, report "N open items, M checks".
```

Also: a line in Mode-fit defaults ("finishing / shelving a project ->
Mode 4"), a CHANGES.md entry (#5), the NOTES summary, and the closed-state
summary format in `templates/repo/NOTES.md` and session-hygiene.md (check
that the overview app accepts `Status (date): closed - ...`).

## Addition: Cleanup, on request and inside closure (2026-12-19)

You asked for a review of all plans, notes and TODOs that removes completed
tasks and moves what was learned into the docs. It runs **only in closure,
or when you ask for a cleanup** ("cleanup", "clean up"). It is not a
standing rule.

Cleanup steps:
1. Review every `plans/*.md`, NOTES.md ("Next steps" and the summary) and
   TODO.md.
2. Knowledge first: anything learned in a finished item that is still
   true goes into the docs before the item is deleted. How it works goes
   in README, why it was decided goes in CHANGES.md, a lesson for any
   project goes in a guide in the playbook repo.
3. Delete completed TODO and Next-steps items and finished plans. Git
   history keeps them; CHANGES.md links to a deleted plan get pinned to
   the last commit that had it.
4. Delete old renders that are no longer valid, i.e. that show output
   the current code no longer produces. Keep the latest render of each
   view or scenario, and any render a remaining doc (README, CHANGES,
   NOTES, a kept plan) links to. Show the list of files and get one
   confirmation for the batch before deleting. Committed files stay in
   git history; render files that were never committed are gone for
   good, so they are marked as such in the list.
5. Refresh the NOTES.md summary. The NOTES.md Log is never touched.
6. Doesn't apply to IDEAS.md (yours).

Closure runs Cleanup as its step 2 and again in its last step.

### Rule changes this needs (global/CLAUDE.md)

- TODO.md line becomes: "check items off; delete them only when that
  item is asked for, or in a cleanup".
- One bullet under Working modes or Project docs:

```markdown
- Cleanup ("clean up"; also inside closure): review plans, NOTES.md and
  TODO.md; move what was learned into README / CHANGES / guides, then
  delete completed items, finished plans and renders no longer valid.
```

- Artifacts line: "Never delete one once shown or referenced, except in
  a cleanup (finished plans, renders no longer valid)."
- guides/verification.md "Artifact preservation": add the cleanup
  exception there too, so the full rules don't contradict it.
- guides/working-modes.md: Cleanup gets a short section of its own (the 6
  steps above), and the Closure section refers to it instead of repeating
  them.

## Decisions (2026-12-19)

- Done plans: **delete** them. Git keeps them, and CHANGES.md links get
  pinned to the last commit that had the plan.
- GitHub repo: **never archive**. NOTES.md saying "closed" is enough.
  "Archive the repo" therefore drops out of the live-infrastructure list
  in both texts above.
- Merge: **"close the project" counts as asking to merge** at the end.
- While executing: the closed-state format went into session-hygiene.md
  only, not into `templates/repo/NOTES.md`. A new repo starts open, and
  closure reads the guide anyway; a comment in the template would be
  copied into every new repo. Checks became `Check:` items in "Next
  steps" instead of a separate section (CHANGES #5).
- Reviewing plans, notes and TODO, deleting completed items and moving
  knowledge into the docs happens **only in closure or on a cleanup
  request**, not as a standing step (e.g. not before every merge).
