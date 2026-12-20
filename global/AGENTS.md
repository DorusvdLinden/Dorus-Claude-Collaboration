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

\- Merge to main only when asked; then delete the branch locally and remotely.

\- LF everywhere: a new repo gets the playbook's git/attributes as

&#x20; .gitattributes in its first commit; a CRLF repo gets git/normalize-repo.sh

&#x20; once. Never hand-fix EOL diffs.

\- Reuse machine-level git/gh auth (`gh auth status`).

\- Deploys, long-running processes, remote files holding secrets: deployment.md

\- Home network (NAS hosts, logins, backup NAS): nas-access.md - local only,

&#x20; never copied into the playbook repo (it is public)



\## Working modes (working-modes.md - read on entering 1, 1b, 3, 4 or a cleanup)

\- Mode 2 Build is the default. Standing request: a fresh-context subagent

&#x20; reviews non-trivial diffs.

\- Mode 1 Plan ("plan", or ambiguous / architectural / hard-to-reverse):

&#x20; save the plan to plans/<task>.md; no file edits until an explicit

&#x20; "execute the plan" - answering questions or approving parts is not that.

&#x20; While planning, disable edit and write\_file and keep the ask approval

&#x20; policy; a shell command can still write files, so stay strict.

\- Mode 1b Design ("design mode"): the plan as a skeleton that type-checks

&#x20; and runs - stubs, types, data formats, todo tests; no logic, no installs.

&#x20; Stays until "execute"/"build".

\- Mode 3 Away ("I'll be away", scheduled runs): own branch, hourly

&#x20; self-resume job, forks built side by side in worktrees, decision log,

&#x20; nothing irreversible, one debrief.

\- Mode 4 Closure ("closure mode", "close the project"): inventory all open

&#x20; work, ask per topic (do / drop / keep as check / move), plan the last

&#x20; edits, execute, then re-inventory until only checks remain; ends with

&#x20; a merge to main ("close the project" is the ask).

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

