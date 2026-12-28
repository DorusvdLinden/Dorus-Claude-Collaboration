# Plan: Communication style - clear, function-oriented, named parties

Date: 2026-12-28
Status: executed 2026-12-28 on branch docs/communication-style (Away
cadence); awaiting final merge + sync approval

## Goal

Make the agents' questions and answers clear for Dorus, who does not read
code: function-oriented wording, pros and cons plus a recommendation when
options are presented, names instead of ambiguous pronouns,
multiple-choice questions via the structured question tool, and a
"continue planning" option on confirmations. Both tools now (Vibe and
Claude Code; Dorus 2026-12-28). Also fix the Away-mode self-resume sync
drift on the Vibe side (Dorus, 2026-12-28: fix it in this change).

## Problem

- Dorus does not read code; literal code, file and command references in
  questions and answers force him to decode them first. He does
  understand mechanisms.
- Options are presented without pros/cons and without a recommendation,
  so each choice costs more effort than it should.
- Pronouns are ambiguous in multiple-choice options ("you do this" reads
  as Dorus or as the agent) - Dorus's example.
- Multiple-choice questions have been asked in plain text instead of via
  the structured question tool.
- Sync drift on the Vibe side (found 2026-12-28): the deployed
  `~/.vibe/guides/working-modes.md` carries the owner decision of
  2026-12-26 (no hourly self-resume in Away mode); the repo copy still
  has the old cron text (last repo touch 2026-12-21, no unmerged branch
  holds the fix), and both AGENTS.md copies still say "hourly self-resume
  job" in the Away line. The two AGENTS.md copies are in sync with each
  other (verified by diff); only the guide drifted. Running
  `global/install-vibe.sh` as-is would overwrite the deployed decision
  with the stale repo text. The Claude side is fully in sync (verified
  2026-12-28) and keeps its hourly self-resume (CronCreate) - the
  2026-12-26 decision was Vibe-specific.

## Proposal: communication rules in both global files

New bullets in `global/AGENTS.md` "How to work with me" and in
`global/CLAUDE.md` "## Decisions" (file voice: Dorus speaking; the agent
is "Vibe" on the Vibe side, "Claude" on the Claude side):

- Communication: write questions and answers for me, not for a code
  reader - say what a choice or finding means for me and my projects in
  plain terms. I do not read code: explain what a file, command or code
  reference does in one plain sentence, or leave the reference out.
  Mechanisms may be named.
- When presenting options or a decision, give the pros and cons of each
  option and state a recommendation with a one-line reason.
- "I" and "you" work in plain prose - "I" is the speaker, "you" is the
  addressee, so no names are needed there. In multiple-choice options
  either party can be the actor ("you do this" reads both ways), so
  name the parties there: "Dorus" or the agent's name. The test is
  whether both parties could plausibly be meant.
- Multiple-choice questions go through the structured question tool, not
  through plain text. (Claude side: already covered by the existing
  "Ask via AskUserQuestion" bullet - no new bullet needed there.)
- When asking me to confirm a plan or decision, include a "continue
  planning" option, so I can keep refining without confirming.

Cadence question (Vibe side only; the Claude side has no cadence
question): the options carry pros/cons and Vibe states a recommendation.
"No default" in the mode rules means Vibe never silently picks a
cadence - a recommendation is allowed (Dorus, 2026-12-28).

## Drift fix (Vibe side, same branch)

- `guides/vibe/working-modes.md` (repo copy): replace the hourly
  self-resume cron bullet with the deployed text ("No hourly self-resume
  (owner decision 2026-12-26): Mistral Vibe does not schedule cron resume
  jobs in Away mode..."), i.e. sync deployed -> repo for this file. The
  repo rule "ask before re-syncing the other side" is satisfied by this
  plan's confirmation.
- `global/AGENTS.md` Away line: "own branch, hourly self-resume job,
  ..." becomes "own branch, no hourly self-resume (owner decision
  2026-12-26), ..." so the summary matches the guide. The deployed
  AGENTS.md receives the same fix through the sync script.

## Scope: files to change

Vibe side:
- `global/AGENTS.md` - the communication bullets in "How to work with
  me"; Away line corrected (drift fix).
- `guides/vibe/working-modes.md` - (a) drift fix above; (b) the cadence
  question spec extended: options carry pros/cons and Vibe states a
  recommendation; (c) the Plan exit notes that the confirmation question
  offers a "continue planning" option.

Claude side:
- `global/CLAUDE.md` - the communication bullets in "## Decisions"
  (agent name "Claude"; the question-tool rule already exists there).
- `guides/working-modes.md` - Mode 1 exit: the confirmation question
  offers a "continue planning" option.

Both sides:
- `CHANGES.md` - new numbered entry 9 (communication rules for both
  tools + the Vibe drift fix).
- `NOTES.md` - Status / Next steps refresh (required before any merge to
  main).
- `README.md` - update the "Kept short (~70 lines)" claim for
  `global/CLAUDE.md` (already stale at 90 lines; grows further with the
  new bullets) - drop the count, keep the reason.

Unchanged: `hooks/`, `git/`, `nas-claude-devbox/`, `templates/` (both
templates checked: no rules sections to update), all other guides.

Flow after confirmation: create branch `docs/communication-style`,
commit the plan file there, offer to merge the plan branch to main
(CHANGES #8), then "execute the plan" opens the cadence question
(Stepwise / Build / Away).

Sync: after the repo edits are confirmed, ASK before running
`global/install-vibe.sh` and `global/install.sh` (repo rule: never sync
silently; the drift fix makes the Vibe script safe to run again). Dorus
runs `/reload` in Vibe afterwards; Claude Code picks up
`~/.claude/CLAUDE.md` in the next session.

## Decision log (resolved with Dorus, 2026-12-28)

1. Originally Vibe-side only - superseded by item 9 (Claude side
   included).
2. Pronoun rule: "I" and "you" work in plain prose ("I" is the speaker,
   "you" is the addressee); names ("Dorus", agent name) only where both
   parties could plausibly be meant - typically multiple-choice options.
   Refined by Dorus twice: first "only where it can confuse", then the
   prose-vs-options distinction.
3. Pros/cons + recommendation required when options or a decision are
   presented; not for every factual answer.
4. Code references: explained in one plain sentence or left out;
   mechanisms may be named.
5. Drift fix included in this change: the deployed guide text (owner
   decision 2026-12-26) wins for `guides/vibe/working-modes.md`; the
   AGENTS.md Away line is corrected to match. The Claude side keeps its
   hourly self-resume (the decision was Vibe-specific).
6. Multiple-choice questions are asked via the structured question tool,
   not in prose (after Vibe asked the plan confirmation in plain text).
7. Plan-confirmation questions include a "continue planning" option
   (Dorus chose it on the first confirmation ask).
8. Cadence question (Vibe): pros/cons plus a recommendation, like other
   option questions; "no default" means no silent cadence pick, not "no
   recommendation" (overriding Vibe's proposal).
9. Claude side included in this change: the same rules go into
   `global/CLAUDE.md` and `guides/working-modes.md` (overriding the
   Vibe-only scope).

Stated defaults (picked, not explicitly asked): the rules live in the
global files (always loaded; guides get only the coherence edits listed
above); branch name `docs/communication-style`; plan file
`plans/communication-style.md`; on the Claude side the agent is named
"Claude" in the pronoun rule.

## Verification

- [ ] `global/AGENTS.md` and `global/CLAUDE.md` carry the communication
      bullets; the AGENTS.md Away line no longer claims an hourly
      self-resume job.
- [ ] Repo `guides/vibe/working-modes.md` matches the deployed
      2026-12-26 decision; the cadence question mentions pros/cons plus
      a recommendation; both working-modes guides note the
      "continue planning" option on confirmations.
- [ ] `git diff` shows only the intended files (`hooks/`, `git/`,
      `templates/` untouched).
- [ ] `README.md` no longer claims "~70 lines" for `global/CLAUDE.md`.
- [ ] `global/install-vibe.sh --dry-run` and `global/install.sh --dry-run`
      show only the intended diffs (run only after asking).
- [ ] After `/reload` (Vibe) and the next Claude session: a test question
      from Dorus names the parties where a pronoun would be ambiguous
      and comes with pros/cons plus a recommendation.
- [ ] Multiple-choice questions (e.g. the cadence question) go through
      the structured question tool.
- [ ] A plan-confirmation question offers a "continue planning" option.

## Execution log (Away cadence, 2026-12-28)

- Plan committed on docs/communication-style (add41f2); NOTES.md refreshed
  ahead of the merge (91f342e); plan branch merged to main (bf9a23a) on
  Dorus's yes; execution continued on the branch.
- Cadence: Away (Dorus's answer, over Vibe's Build recommendation). No
  hourly self-resume job created (owner decision 2026-12-26).
- All planned edits landed and were verified: git diff scope, greps (no
  stale "hourly self-resume" or "70 lines" claims), repo-vs-deployed
  diffs, and both install scripts' --dry-run (only the intended files
  would update; dry runs touched nothing).
- Judgment call: global/AGENTS.md is stored as escaped markdown
  (backslash-escaped punctuation, &#x20; entities, a blank line between
  lines, plain quotes). The new bullets were added in the file's existing
  style instead of normalizing the file - normalization is outside the
  confirmed plan's scope. Captured in TODO.md; queued for the debrief.
- Fixed during execution: the first version of the new AGENTS.md bullets
  used backslash-quotes; the file's convention is plain quotes. Corrected
  before commit (grep confirms zero backslash-quotes file-wide).
- Fresh-context subagent review: no gaps in the rule edits; two gaps in
  the TODO.md rough-edge item (a wrong backslash-quote claim and a stale
  line count), both fixed before commit.
