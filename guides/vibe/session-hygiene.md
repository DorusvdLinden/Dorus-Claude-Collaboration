# Session, memory and instruction hygiene (Vibe)

Read when processing many images, when a session is getting long or
off-track, when deciding what to save to memory, or when editing
`~/.vibe/AGENTS.md` itself. Adapted from the Claude version on 2026-12-20.

## Session & instruction hygiene

- **Prune `~/.vibe/AGENTS.md` regularly.** For each line, ask: would
  removing it cause mistakes? If not, cut it. A bloated file causes
  instructions to get ignored - if the agent keeps doing something despite
  a rule against it, the file is probably too long, not the rule too weak.
- **Move situational knowledge out of that file.** Guidance that's only
  relevant sometimes (a specific integration's quirks, a rarely-touched
  subsystem) belongs in a Skill or one of these guides, loaded on demand,
  not in the always-loaded `AGENTS.md`.
- **Use hooks for anything that must happen with zero exceptions.**
  `AGENTS.md` is advisory - the agent can misread or deprioritize it under
  context pressure. A hook (lint after edit, block writes to a sensitive
  path, a Stop-hook gate on a verification check) is deterministic and
  can't be skipped the way a text instruction can. Vibe hooks live in
  `~/.vibe/hooks.toml` (user-level) or `.vibe/hooks.toml` (project-level,
  requires trusted folder).
- `/clear`, `/compact`, `/new` and starting a fresh session are the user's
  commands - the agent can't run them, so the rules below mean *suggest*
  them at the right moment (with a short handoff prompt where useful).
- **Clear context between unrelated tasks (`/clear` or `/new`).** Don't let
  one session accumulate a second, unrelated task's files and commands on
  top of the first - it degrades performance on both.
- **Process bulk photos/images in small batches, compacting or clearing
  between batches.** Any task that reads many images in a row (cropping,
  verifying, comparing screenshots, reviewing mockups) should work
  through them ~5 at a time, then `/compact` (or `/clear` if that's not
  enough) before starting the next batch, rather than letting images
  from every batch pile up in one growing context.
- **After correcting the same mistake twice without success, stop
  patching.** Clear and restart with a better initial prompt that
  incorporates what was learned, rather than continuing to layer
  corrections onto an already-polluted context.
- **Scope open-ended investigation to a subagent.** Exploring an
  unfamiliar area in the main conversation fills its context with
  everything read along the way; a subagent explores in its own context
  and reports back only the summary. Vibe has a built-in `explore`
  subagent for read-only codebase exploration.

## Memory & continuity

- **Keep memory scoped to what's actually reusable.** A fact specific to
  one project's tech stack belongs in that project, not here.
- **A Mode 3 decision log is session output, not memory.** Only persist
  an entry from it if it reveals a standing preference or fact that will
  matter next time - the rest is ephemeral task state, already served by
  the end-of-session debrief itself.

## Project documentation (full rules)

- **NOTES.md** - the project's status page, read (and written) by the
  HobbyProjectOverview app (planned). Shape (template: `templates/repo/NOTES.md`
  in the playbook repo):

  ```markdown
  # Notes

  - **AppName**: one sentence on what it is and who it's for.
  - Status (YYYY-MM-DD): what works / where it runs.
  - Next: the next one or two steps.

  ## Next steps
  - [ ] ...

  ## Log
  ### YYYY-MM-DD
  Free text.
  ```

  - **Summary contract** (the top block): 2-6 lines with no blank line
    inside, directly under the first `# ` heading (or directly above
    it). Line 1 = what the project is (an optional `**Name**:` prefix is
    stripped). A later line must start with `Status` (`Status:` or
    `Status (YYYY-MM-DD):`). Lines over 300 chars are cut. Refresh it
    when status or next steps change, and always before a merge to
    `main` - not on every commit (every branch editing the same lines
    makes nearly every merge conflict).
  - **Next steps** are the user-facing plan; the summary's `Next:` line
    is its first one or two items, so update both together. TODO.md
    stays the agent's longer capture list.
  - **Closed project** (Mode 4): `Status (YYYY-MM-DD): closed - <why>`,
    `Next: none` or `Next: remaining checks only`; the only open Next
    steps are checks, each starting with `Check:`. Tested against the
    HobbyProjectOverview parser (`app/notes.py`).
  - **Log** holds the user's notes, also typed in the app (which commits
    them). The agent adds a dated entry only to record a note the user
    dictates - never its own progress - and never rewords or prunes
    earlier ones.
  - **Migration**: a repo without NOTES.md keeps the same summary block
    atop TODO.md (the old place, still read by the WatchLists app's
    `parse_summary` until its project features are removed). When a repo
    gets NOTES.md (in the planned sweep, or when asked), the block moves
    there and leaves TODO.md. Don't create NOTES.md in an existing repo
    unasked.

- Add topic-specific docs (`docs/installation.md`, `docs/settings.md`,
  `docs/troubleshooting.md`, etc.) only once a topic outgrows a paragraph
  in the README - don't scaffold empty doc files upfront.
- **`IDEAS.md` is the user's own space**, not the agent's to groom. Read it
  for context when relevant; add or restructure entries in it only when
  asked to - don't apply `TODO.md`'s add/check-off/delete-in-a-cleanup
  discipline here unprompted.
- **`CHANGES.md` is a numbered log of major decisions with current
  status** (active / superseded-by-\<entry\> / rejected). This is what
  makes it possible to reconstruct *why* something looks the way it does
  later, including documenting approaches that were tried and rejected
  and why - without this, rejected ideas tend to get silently
  re-proposed and re-litigated.

## Origin of `~/.vibe/AGENTS.md`

The global file and these guides are copies of `global/AGENTS.md` and
`guides/vibe/` in the Dorus-Claude-Collaboration repo
(https://github.com/DorusvdLinden/Dorus-Claude-Collaboration); after a
change there, re-copy both, and vice versa.
