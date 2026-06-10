# Changelog

All notable changes to conduct are documented here. This project follows semantic versioning.

## 0.1.0

Initial local release.

### Added
- `/conduct` command: a thin launcher that runs the bootstrap-and-lifecycle procedure for `install` (default), `update`, `uninstall`, and `rules`.
- `docs/bootstrap-procedure.md`: the full procedure. A five-phase crash-safe install (web search off by default, names-only tooling inventory, staging then live-file-last), a total state-detection function, a verb-by-state decision table, a lockfile schema with a three-way merge, a seven-check verification gate, a concurrency lock, and rollback.
- `templates/CLAUDE.md` and `templates/memory/`: the canonical, tokenized rule set (7 Golden Rules, an Anti-Sycophancy Protocol, a Session Memory Protocol, and a set of cross-linked thinking-and-verifying rules indexed by `MEMORY.md`).
- Two rules added over the source kit: `instruction-precedence` (a standing or injected task never outranks a live instruction) and `house-copy-style` (match the user's house style; default no em-dash or en-dash; scrub before publishing).
- Opt-in, project-scope SessionStart hook (`hooks/`): reminds the user to run `/conduct` when a project has conduct installed but not initialized; silent otherwise; fail-open; cross-platform via a polyglot launcher.
- `.claude-plugin/marketplace.json`: makes the repo self-installable as a local marketplace.

### Notes
- Local distribution only. `/conduct promote` (carrying installed edits back to `templates/`) is deferred to a future release; see `templates/PROMOTE-TODO.md`.
- The SessionStart hook needs git-bash on Windows. Without it the hook silently no-ops, and the README plus the installed banner and `/conduct rules` cover the reminder.
