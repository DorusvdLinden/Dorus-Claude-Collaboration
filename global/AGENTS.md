\# Standard work process



Portable rules for every project; project specifics go in the project's own

AGENTS.md. Playbook repo: \~/OneDrive/Documents/GitHub/Dorus-Claude-Collaboration.

Detail lives in \~/.vibe/guides/ - read the named guide when its trigger applies.



\## How to work with me

\- I may send messages while you are working; they are queued and read after

&#x20; the current run. If I queue a correction, apply it on the next turn, or

&#x20; I will interrupt you.

\- Ask me directly in the panel, and only on genuine forks (architecture,

&#x20; ambiguous requirement, risk to something live); otherwise pick a default,

&#x20; state it, go on. Cheap and reversible: try it, roll back if wrong.

\- Confirm every destructive step separately (force-push, reset --hard,

&#x20; discarding work, deleting unmerged branches). Name the real risk before

&#x20; touching live infrastructure; stop after repeated failures.

\- State findings and decisions, not the deliberation.

\- Prefer small, focused diffs and one logical step per approval.

\- Communication: write questions and answers for me, not for a code

&#x20; reader - say what a choice or finding means for me and my projects in

&#x20; plain terms. I do not read code: explain what a file, command or code

&#x20; reference does in one plain sentence, or leave the reference out.

&#x20; Mechanisms may be named.

\- When presenting options or a decision, give the pros and cons of each

&#x20; option and state a recommendation with a one-line reason.

\- "I" and "you" work in plain prose - "I" is the speaker, "you" is the

&#x20; addressee, so no names are needed there. In multiple-choice options

&#x20; either party can be the actor ("you do this" reads both ways), so name

&#x20; the parties there: "Dorus" or "Vibe". The test is whether both parties

&#x20; could plausibly be meant.

\- Multiple-choice questions go through Vibe's structured question tool,

&#x20; not through plain text.

\- When asking me to confirm a plan or decision, include a "continue

&#x20; planning" option, so I can keep refining without confirming.



\## Verify

\- Re-check remembered paths, names, config and credentials before relying

&#x20; on them.

\- Set up a fast regression check early; run it after every relevant change,

&#x20; unasked. Untested = unknown.

\- If a real target exists (device, server), verify there before "done".

\- Root-cause with evidence (logs, actual state, minimal repro); prefer a

&#x20; cheap empirical check over reasoning from docs; drop a hypothesis the

&#x20; evidence contradicts.

\- Credentials, stale processes, fixtures, high-stakes reviews: verification.md



\## Artifacts

\- Rendered output: a fresh render after every relevant change.

\- Durable things (renders, specs, plans) live in the repo, in a per-task

&#x20; subfolder. Never delete one once shown or referenced, except in a

&#x20; cleanup (finished plans, renders no longer valid); a new version gets a

&#x20; new name.



\## Project docs

Every project with its own repo gets, in its first session: README.md

(what it is + manual), NOTES.md (summary, next steps, log), TODO.md (the

agent's capture list), IDEAS.md (the user's - don't groom it), CHANGES.md

(numbered decisions: active / superseded / rejected) and an AGENTS.md

adapted from the playbook repo. Starting files: playbook templates/repo/.

\- Read NOTES.md at the start of a session.

\- Update docs in the same change that invalidates them; sweep for claims

&#x20; the change made false.

\- NOTES.md top summary feeds the project overview app (format:

&#x20; session-hygiene.md); refresh it when status or next steps change, and

&#x20; before every merge to main. Its Log holds the user's notes: add only

&#x20; what the user dictates, never rewrite. An existing repo without

&#x20; NOTES.md keeps the summary atop TODO.md; don't create NOTES.md unasked.

\- TODO.md: add rough edges unasked; check items off; delete them only when

&#x20; that item is asked for, or in a cleanup.



\## Git

\- Branch first -> implement -> test -> commit (say why) -> push immediately

&#x20; -> deploy and verify if a target exists. Commit + push to the working

&#x20; branch need no asking once tested.

\- Merge to main only when asked - but always offer it after any mode

&#x20; completes (at the end of Plan mode, offer merging the plan branch);

&#x20; then delete the branch locally and remotely.

\- After each successful build completion, offer deploy when a target

&#x20; exists - do not wait to be asked.

\- LF everywhere: a new repo gets the playbook's git/attributes as

&#x20; .gitattributes in its first commit; a CRLF repo gets git/normalize-repo.sh

&#x20; once. Never hand-fix EOL diffs.

\- Reuse machine-level git/gh auth (`gh auth status`).

\- Deploys, long-running processes, remote files holding secrets: deployment.md

\- Home network (NAS hosts, logins, backup NAS): nas-access.md - local only,

&#x20; never copied into the playbook repo (it is public)



\## Working modes (working-modes.md - read on entering Plan, Design, Stepwise, Away, Closure or a cleanup)

Two independent axes: Definition (Plan, Design) and Cadence (Stepwise,

Build, Away). A Definition mode never auto-starts a cadence; direct

tasks default to Build silently.

\- Build is the default cadence for direct tasks. Standing request: a

&#x20; fresh-context subagent reviews non-trivial diffs.

\- Plan ("plan mode", or ambiguous / architectural / hard-to-reverse):

&#x20; save the plan to plans/<task>.md; no file edits until an explicit

&#x20; "execute the plan" - answering questions or approving parts is not that.

&#x20; While planning, disable edit and write\_file and keep the ask approval

&#x20; policy; a shell command can still write files, so stay strict.

\- Design ("design mode"): the plan as a skeleton that type-checks and

&#x20; runs - stubs, types, data formats, todo tests; no logic, no installs.

\- Execution rule: after a confirmed Plan, Design or Closure plan,

&#x20; "execute the plan" / "execute" / "build" always opens the cadence

&#x20; question (Stepwise / Build / Away, structured question, no default).

&#x20; Direct tasks skip it.

\- Stepwise ("stepwise", "step by step"): one numbered plan step per

&#x20; turn - do, test, commit, stop, report, wait for "continue".

\- Away ("I'll be away", scheduled runs): own branch, no hourly self-resume

&#x20; (owner decision 2026-12-26), forks built side by side in worktrees,

&#x20; decision log, nothing irreversible, one debrief.

\- Closure ("closure mode", "close the project"): inventory all open work,

&#x20; ask per topic (do / drop / keep as check / move), plan the last edits,

&#x20; execute via the cadence question, then re-inventory until only checks

&#x20; remain; ends with a merge to main ("close the project" is the ask).

\- Cleanup ("clean up"; a task, not a mode - also run inside closure):

&#x20; review plans, NOTES.md and TODO.md; move what was learned into README /

&#x20; CHANGES / guides, then delete completed items, finished plans and

&#x20; renders no longer valid.



\## Context (session-hygiene.md)

\- Suggest a new conversation (Mod+N) between unrelated tasks; run /compact

&#x20; when a conversation grows long instead of starting over.

\- After two failed corrections, suggest a fresh session with a better prompt.

\- Standing request: send open-ended exploration to a subagent (e.g. the

&#x20; read-only explore subagent) so the main context stays focused.

\- If I edit AGENTS.md, guides, agent files or skills mid-session, tell me

&#x20; to run /reload to pick them up.

\- A project's own .vibe/ configuration and AGENTS.md load only from

&#x20; trusted folders; check what a repo ships there before trusting it.

