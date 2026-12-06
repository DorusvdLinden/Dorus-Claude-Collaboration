# TODO

- **Dorus-Claude-Collaboration**: personal playbook of how Claude works across projects - a short global CLAUDE.md (deployed to ~/.claude) plus on-demand guides, hooks and the git LF line-ending setup.
- Status (2026-12-06): NOTES.md standard and templates/repo/ on branch feature/notes-md-standard (CHANGES #4), not yet synced to ~/.claude.
- Next: sync and merge the NOTES.md standard; the repo sweep (NOTES.md per repo) runs as phase 5 of the HobbyProjectOverview plan.

## Open

- [x] Add CHANGES.md (numbered decisions) for this repo itself.
- [x] README "What's here" does not list TODO.md / IDEAS.md yet.
- [x] Merge chore/normalize-line-endings in each repo (then pull, so CRLF working files get rewritten as LF).
- [ ] Third-party clones (TFT_eSPI, weather-icons, hakuneko - Copy) and the pi-weather-display clone were left out of the line-ending sweep.
- [ ] Branch guard doesn't catch file changes made by shell commands (`sed -i`, `>` redirects) on main, and doesn't block anything in a repo with no commits yet (`git rev-parse HEAD` fails, so the hook exits). The second is probably fine, since a repo's first commit lands on main anyway.
- [ ] The Mode 3 hourly self-resume has not been tried in a real away session yet; check that it actually resumes after a usage-limit stop.
- [ ] Other repos' CLAUDE.md files may still say "refresh the TODO.md summary in every commit" or point at the old root CLAUDE.md here; sweep them.
- [ ] This repo has no NOTES.md yet; it gets one (summary moved from TODO.md) in the repo sweep.
- [ ] Repos that move their summary to NOTES.md lose their status line in WatchLists (which reads TODO.md) until the HobbyProjectOverview app replaces it.
