# Changelog

All notable changes to conduct are documented here. This project follows semantic versioning.

## 0.1.4

A new rule plus the documentation pass for the first public release.

### Added
- New rule: contract-sweep-before-done (Golden Rule 8, "Done means swept"), from the 2026-06-10 mission-control execution audit: 22 misses behind a green-looking two-phase build, clustered in cross-cutting spec lines dropped, small deviations decided silently, runtime verification applied only where cheap, and a checkbox pipeline self-scored with its calibration removed. The rule makes the end-of-phase contract sweep part of "done": every spec line checked, every deviation recorded at decision time, every operational path runtime-verified or reported UNVERIFIED, output held to the house bar. Kit 35 to 36 rules; CLAUDE.md template gains rule 8 plus an index row. The live global install was hand-synced with identical text ahead of release, so the next /conduct update merge is a no-op there.

### Changed
- README and DESIGN now enumerate 8 Golden Rules (the new "done means swept" joins the list).
- Documentation prepared for public release: the install instructions use the GitHub source (`claude plugin marketplace add skovalik/conduct`), and the local-only and pre-publish notes were removed from the README, DESIGN, and MAINTAINING.
- MAINTAINING: a release now ends by pushing commits and tags, plus a note that block ids are disk-verify only because the harness strips HTML comments from an injected CLAUDE.md.

## 0.1.3

An editorial release: a full human-style copy pass over every shipped file (43 read end to end by a fresh-context editor, findings triaged individually).

### Fixed
- A real logic slip in the bootstrap procedure's state-detection table: the lockfile column used values ("present" / "not-present") outside its declared valid / not-valid domain, breaking the total-function claim. Rows corrected; a present-but-corrupt lockfile with no marker now safely resolves to USER'S OWN.
- The duplicated "review file" entry in the Phase-5 gitignore checklist, a comma splice in the install-write step, and the block-id wording (ids are embedded in the sentinels, not stored in the lockfile; uninstall re-derives and compares).
- Nine punctuation artifacts left by the dash scrub where a removed dash pair misparsed as a list or splice (notably in independent-qa-pass, opus48-fabricated-verification, stop-guessing-eliminate, and the commit-attribution note in the CLAUDE.md template).
- The "30x" calibration gloss that contradicted its own number, a mathematically wrong parenthetical, removed.
- DESIGN.md's seven-check enumeration realigned with the procedure (the missing tool-reference check named).
- Two dozen small consistency fixes across the templates: list numbering, arrow style, hyphenation, version-agnostic wording in PROMOTE-TODO, and matching phrasing for repeated taglines.

## 0.1.2

### Added
- A layered-memory principle in the Session Memory Protocol: the auto-loaded index carries live state, on-demand knowledge bases carry compounding knowledge, and a searchable store carries everything else; the index stays lean by pointing at deeper pages.

## 0.1.1

A reconciliation release: the rule set was audited against the live, battle-tested configuration it was generalized from, and the content the generalization had lost was restored. The kit grows from 21 to 35 rule files.

### Added
- Fourteen new rule files, generalized from proven live rules: `execution-discipline` (complete the ask, no silent scope-reduction, verify agent output against the original ask), `converge-dont-expand-options`, `dont-outsource-continuation-decisions`, `no-invented-copy`, `test-before-instructing`, `extract-before-approximate`, `proposed-vs-shipped-state`, `no-outside-context-in-task-forks`, `claude-execution-hours-vs-human-hours`, `autonomous-continuation-pattern`, `batch-e2e-fixes`, `never-override-explicit-colors`, `critically-review-client-input`, and `no-outside-reviewer-default`. All registered in `MEMORY.md` and the `CLAUDE.md` index (new Execution discipline family).
- A file-references convention in `CLAUDE.md`: give clickable links when referencing files the user should open.
- Maintainer tooling: `scripts/release.ps1` (one-command version bump, validate, commit, tag, install refresh) and `MAINTAINING.md`.

### Changed
- Restored substantive rails the original generalization dropped, across ten rule files: the live-triage protocol in `stop-guessing-eliminate` (binary search plus escalate-with-diagnosis), the scope carve-out and explaining-more tell in `reset-after-flailing`, five lost rails in `independent-qa-pass` (lens-prompt quality bar, quantitative dispersion gate, round-2 dedup, vapor-landing checklist, post-saturation thin-slice), the guess-test rail and no-offloading rule in `question-assumptions-not-surface`, the delegation rail in `follow-plans-exactly`, four clauses in `plan-before-code` (plan-update literalism, "like it was before", content-review tables, surface-fix red flag), boundary articulation in `scope-discipline`, the implied-stop catch-all and never-ask-whether-to-continue in `no-bedtime-commands`, the option-premise rail in `opus48-planning-regression`, and the emotion-management ban in `frustration-is-diagnostic`.
- Restored five core `CLAUDE.md` clauses: the Anti-Sycophancy Protocol's record-corrections-to-disk step, the go/no-go line in Golden Rule 4, "close sessions" in Golden Rule 5, tracker-close at session end, and the no-confirmation /screenshot trigger phrases.
- Folded four universal kernels into existing rules: summaries-are-lossy transcript verification (`verify-your-theories`), per-session re-authorization (`production-explicit-auth-only`), redirect-blind web-fetch verification (`verify-runtime-not-code-reading`), and the read-the-canonical-exemplar shape summary (`deep-dive-before-iterating`).

## 0.1.0

Initial local release.

### Added
- `/conduct` command: a thin launcher that runs the bootstrap-and-lifecycle procedure for `install` (default), `update`, `uninstall`, and `rules`.
- `docs/bootstrap-procedure.md`: the full procedure. A five-phase crash-safe install (web search off by default, names-only tooling inventory, staging then live-file-last), a total state-detection function, a verb-by-state decision table, a lockfile schema with a three-way merge, a seven-check verification gate, a concurrency lock, and rollback.
- `templates/CLAUDE.md` and `templates/memory/`: the canonical, tokenized rule set (7 Golden Rules, an Anti-Sycophancy Protocol, a Session Memory Protocol, and a set of cross-linked thinking-and-verifying rules indexed by `MEMORY.md`).
- Two rules added over the source kit: `instruction-precedence` (a standing, scheduled, or injected task never outranks a live instruction) and `house-copy-style` (match the user's house style; default no em-dash or en-dash; scrub before publishing).
- Opt-in, project-scope SessionStart hook (`hooks/`): reminds the user to run `/conduct` when a project has conduct installed but not initialized; silent otherwise; fail-open; cross-platform via a polyglot launcher.
- `.claude-plugin/marketplace.json`: makes the repo self-installable as a local marketplace.

### Notes
- Local distribution only. `/conduct promote` (carrying installed edits back to `templates/`) is deferred to a future release; see `templates/PROMOTE-TODO.md`.
- The SessionStart hook needs git-bash on Windows. Without it the hook silently no-ops, and the README plus the installed banner and `/conduct rules` cover the reminder.
