# Plan: Vibe mode schema - two axes instead of a pipeline

Date: 2026-12-21
Status: executed 2026-12-21 on branch docs/mode-schema

## Goal

Replace the Vibe working-modes pipeline (Plan flows into Build) with two
independent axes, so executing a confirmed plan can run in small, steerable
turns. Vibe-side docs only; the Claude-side docs keep Mode 1/1b/2/3/4.

## Problem

- `guides/vibe/working-modes.md` chains Plan into Build: Mode 1 exits with
  "then move into Mode 2 to execute it" (line 42), and Mode 1b's exit is
  "an explicit \"execute\" / \"build\" moves to Mode 2" (line 76). Executing
  a confirmed plan is therefore one long autonomous run.
- Vibe's steering model differs from Claude Code's: a message sent while
  the agent runs is queued and delivered only at a turn boundary (merged
  into one follow-up turn); there is no mid-turn injection. Long runs have
  few steering points, and the only per-step pause (approval policy "ask")
  requires manual approval at every tool call.
- The numbered schema worked for Claude; Vibe needs its own.

## Proposal: two axes

Definition axis (what exists before code is written):
- **Plan** - produces `plans/<task>.md`, no edits until confirmed.
- **Design** - type-checking skeleton with stubs, no working logic.

Cadence axis (how execution runs once there is something to execute):
- **Stepwise** - one numbered plan step per turn: do, test, commit, stop,
  report, wait for "continue".
- **Build** - continuous run, check in at genuine forks only.
- **Away** - autonomous, own branch, decision log, hourly self-resume.

Tasks (not modes, unchanged): **Closure**, **Cleanup**.

A Definition mode never auto-starts a cadence; the two choices are made
independently.

## Execution rule

- After a confirmed Plan or Design, "execute the plan" / "execute" /
  "build" ALWAYS opens the cadence question: a structured question with
  the options Stepwise / Build / Away, each with a one-line description.
  No default. The word "build" does not directly start Build cadence.
- Direct tasks (no plan) skip the question and default to Build silently.

## Reachability (triggers)

| Mode | Trigger | Notes |
|---|---|---|
| Plan | "plan mode", "let's plan this", or automatic for architectural / ambiguous / hard-to-reverse work | unchanged |
| Design | "design mode" | unchanged |
| Stepwise | "stepwise", "step by step" | attaches to a direct task or a confirmed plan; also a cadence answer |
| Build | none | silent default for direct tasks; also a cadence answer |
| Away | "I'll be away", "while I'm out", scheduled runs | also a cadence answer; then Away rules apply (branch, decision log, hourly resume) |
| Closure | "closure mode", "close the project" | unchanged |
| Cleanup | "clean up" | unchanged |

## Stepwise mechanics

- One numbered plan step per turn: do, test, commit, stop, report, wait
  for "continue".
- A step that feels too big is a plan-quality problem: smaller steps in
  the plan, not sub-step pauses.
- The standing request (fresh-context subagent reviews non-trivial diffs)
  applies per step.
- A commit per step gives checkpoints; queued messages are checked at
  every turn boundary, which is Vibe's only steering point.

## Scope: files to change (Vibe-side only)

Repo source of truth:
- `guides/vibe/working-modes.md` - full rewrite to the two-axis schema.
- `guides/vibe/session-hygiene.md` - Mode 3 / Mode 4 references (lines
  50, 87).
- `guides/vibe/verification.md` - Mode 2/3 and Mode 4 references (lines
  35, 51-52).
- `global/AGENTS.md` - the Working modes section (from line 135)
  rewritten to named modes; "Mode 2 Build is the default" becomes
  "Build is the default cadence for direct tasks".
- `CHANGES.md` - new numbered entry (existing entries keep the old names
  as history).
- `NOTES.md` - Status / Next steps refresh (required before any merge to
  main).
- `README.md` - check the Vibe sections for mode references; Claude-side
  references (lines 59-61, 133-135) stay.

Unchanged: `guides/*.md` (Claude side), `global/CLAUDE.md`, `hooks/`,
`templates/`, `nas-claude-devbox/`.

Sync: the live `~/.vibe/` files are synced copies, not edited directly.
After the repo edits are confirmed, ASK before running
`global/install-vibe.sh` (repo rule: never sync silently); the user runs
`/reload` in Vibe afterwards.

## Decision log (resolved with the user, 2026-12-21)

1. Two axes (Definition x Cadence); no pipeline between them.
2. Cadence is always asked after Plan/Design execution; no default.
3. Direct tasks default to Build silently.
4. Named modes (Plan, Design, Stepwise, Build, Away, Closure), not
   numbers.
5. Vibe-side docs only; Claude-side keeps the numbered modes.
6. Stepwise granularity: one numbered plan step per turn.
7. Cadence reachable via triggers (Stepwise, Away) plus Build as the
   silent default.
8. "execute"/"build" after Plan/Design always opens the cadence question.

Stated defaults (picked, not explicitly asked): automatic Plan for
architectural / ambiguous / hard-to-reverse work stays; the cadence
question uses the structured question UI; Closure and Cleanup keep their
current triggers and rules; the subagent-review standing request applies
in every cadence.

## Open points for review (resolved 2026-12-21)

- Trigger wording: both "stepwise" and "step by step" (as in the table).
- `README.md` Vibe sections: checked - no mode references, unchanged.
- `templates/repo/AGENTS.md`: checked - no mode references, unchanged.
- Closure's "execute the plan": decided to also open the cadence
  question (a deviation from this plan's text); applied in this branch,
  recorded in CHANGES.md entry 7.

## Verification

- [ ] `guides/vibe/working-modes.md` describes two axes; no Plan-to-Build
  pipeline remains.
- [ ] `rg -i "mode [0-9]" global/AGENTS.md guides/vibe/` returns nothing
  (historical CHANGES.md entries excepted).
- [ ] Claude-side files unchanged: `git diff guides/ global/CLAUDE.md
  hooks/` is empty.
- [ ] `global/install-vibe.sh --dry-run` shows only the intended diffs
  (run only after asking).
- [ ] After `/reload`, a test "execute the plan" opens the cadence
  question with the three options.
