# TODO

- **Dorus-Claude-Collaboration**: personal playbook of how Claude works across projects - a short global CLAUDE.md (deployed to ~/.claude) plus on-demand guides, hooks and the git LF line-ending setup.
- Status (2026-11-29): global rules reviewed and simplified (91 -> ~70 lines, moved to global/CLAUDE.md), branch guard now also covers PowerShell, away mode schedules an hourly self-resume.
- Next: merge chore/claude-md-review and re-copy to ~/.claude; branches made before the LF sweep pick up LF when they merge main.

## Open

- [x] Add CHANGES.md (numbered decisions) for this repo itself.
- [x] README "What's here" does not list TODO.md / IDEAS.md yet.
- [x] Merge chore/normalize-line-endings in each repo (then pull, so CRLF working files get rewritten as LF).
- [ ] Third-party clones (TFT_eSPI, weather-icons, hakuneko - Copy) and the pi-weather-display clone were left out of the line-ending sweep.
- [ ] Branch guard doesn't catch file changes made by shell commands (`sed -i`, `>` redirects) on main, and doesn't block anything in a repo with no commits yet (`git rev-parse HEAD` fails, so the hook exits). The second is probably fine, since a repo's first commit lands on main anyway.
- [ ] The Mode 3 hourly self-resume has not been tried in a real away session yet; check that it actually resumes after a usage-limit stop.
- [ ] Other repos' CLAUDE.md files may still say "refresh the TODO.md summary in every commit" or point at the old root CLAUDE.md here; sweep them.
