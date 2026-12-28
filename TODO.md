# TODO

Claude's capture list. Status and next steps live in NOTES.md.

## Open

- [x] Add CHANGES.md (numbered decisions) for this repo itself.
- [x] README "What's here" does not list TODO.md / IDEAS.md yet.
- [x] Merge chore/normalize-line-endings in each repo (then pull, so CRLF working files get rewritten as LF).
- [ ] Third-party clones (TFT_eSPI, weather-icons, hakuneko - Copy) and the pi-weather-display clone were left out of the line-ending sweep.
- [ ] Branch guard doesn't catch file changes made by shell commands (`sed -i`, `>` redirects) on main, and doesn't block anything in a repo with no commits yet (`git rev-parse HEAD` fails, so the hook exits). The second is probably fine, since a repo's first commit lands on main anyway.
- [ ] The Mode 3 hourly self-resume has not been tried in a real away session yet; check that it actually resumes after a usage-limit stop.
- [ ] Mode 4 Closure and the Cleanup task have not been run on a real project yet; the first run will show whether the inventory list misses places where open work hides.
- [ ] The overview app shows `Check:` items like any other next step; it might be worth marking closed projects and checks differently there (HobbyProjectOverview).
- [ ] Other repos' CLAUDE.md files may still say "refresh the TODO.md summary in every commit" or point at the old root CLAUDE.md here; sweep them.
- [x] This repo has no NOTES.md yet; it gets one (summary moved from TODO.md) in the repo sweep.
- [ ] Repos that move their summary to NOTES.md lose their status line in WatchLists (which reads TODO.md) until the HobbyProjectOverview app replaces it.
- [x] `global/AGENTS.md` was stored as escaped markdown (backslash-escapes, `&#x20;` entities, a blank line between every line) - an escaping accident from its creation on 2026-12-20 (CHANGES #6). Normalized to clean markdown on chore/normalize-agents-md, 2026-12-28 (CHANGES #10); wording unchanged.
