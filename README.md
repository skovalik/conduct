<!-- conduct, authored by Stefan Kovalik <stefan@aurochs.agency>. MIT License (see LICENSE). -->

# conduct

**Operating rules for Claude.** A local, community-generic Claude Code plugin that installs a personalized, provenance-checked `CLAUDE.md` and memory rule set: plan before code, verify your theories, stay honest instead of flattering, and do not lose context between sessions.

By [Stefan Kovalik](mailto:stefan@aurochs.agency). MIT licensed (see [LICENSE](LICENSE)).

## What it is

conduct is a set of standing operating rules for Claude, distilled from a real working Claude Code setup and generalized so anyone can use it. Running `/conduct` interviews you (web search off by default, nothing assumed, every fact confirmed), detects your tooling read-only, and writes a personalized `CLAUDE.md` plus a `memory/` rule set into the scope you choose. A verification gate runs before it marks the install complete.

See [docs/DESIGN.md](docs/DESIGN.md) for the design rationale and [docs/bootstrap-procedure.md](docs/bootstrap-procedure.md) for the procedure `/conduct` runs.

## Install

conduct is local-only (not published to a public marketplace yet). Install it with the `claude` CLI, which works for both the terminal and the Claude Desktop Code tab (they share `~/.claude`):

```
claude plugin marketplace add "/path/to/conduct"
claude plugin install conduct@conduct
```

Then fully restart Claude Code (a real restart, so the SessionStart hook registers) and open a new session. `/conduct` is now available.

Notes:
- **Claude Desktop Code tab:** the `/plugin` slash command is not available there. Use the `claude plugin ...` CLI above; the install is shared, so it shows up in the Code tab after an app restart.
- **One-session dev:** `claude --plugin-dir "/path/to/conduct"` loads the plugin for a single terminal session without installing it.

## Quick start

In the project (or globally) you want these rules to govern, run:

```
/conduct
```

It confirms where to install, asks a few questions (who you are, your neurotype, commit preference), detects your plugins and paths read-only, personalizes everything, and finishes by flipping `KIT_STATUS` to `INITIALIZED`. If you ever see a `{{TOKEN}}` left in your installed `CLAUDE.md`, initialization did not finish.

Other verbs:
- `/conduct update` carries template improvements into an existing install with a three-way merge that preserves your edits.
- `/conduct uninstall` backs up, then removes only conduct content.
- `/conduct rules` re-asserts the rules into the current session.

## What is inside

- **7 Golden Rules**: deep-dive first, ask when uncertain, match existing patterns, explicit authorization for production, do not act unasked, plan before code, verify your theories.
- **An Anti-Sycophancy Protocol**: honesty checks so Claude is a working partner, not a yes-machine.
- **A Session Memory Protocol**: save state continuously so a crash or compaction never costs you your place. Built for an ADHD-pattern workflow; benefits everyone; kept regardless of neurotype.
- **A `memory/` rule set**: short, cross-linked "how Claude thinks and verifies" files, loaded on demand.

## The SessionStart hook (optional)

If you opt in during install, conduct adds a project-scope SessionStart hook that reminds you to run `/conduct` when a project has conduct installed but not yet initialized. It is silent in every other case and fail-open, so it never blocks a session.

- **Bash requirement (Windows):** the hook runs through a small bash script. On Windows it needs git-bash; without it the hook silently does nothing, and the installed banner and `/conduct rules` cover the reminder.
- **Scope:** the hook serves project-scope installs only. Global installs rely on the README and the install banner.

## Update and uninstall

- **Update the rules:** edit `templates/` (the canonical source), then run `/conduct update` in an installed project.
- **Update the installed plugin** (a local install is a cache snapshot): `claude plugin update conduct@conduct`, then restart.
- **Uninstall the rules from a project:** `/conduct uninstall` (backs up first, removes only conduct content).
- **Remove the plugin:** `claude plugin uninstall conduct@conduct`, then `claude plugin marketplace remove conduct`.

## Personalization and honesty

Every `{{TOKEN}}` is filled from facts you confirm. conduct is built around not fabricating, including not fabricating facts about you: web search is off by default, web findings are tagged unverified, dates are asked for and never invented, and a Phase-5 gate greps your installed files for unconfirmed names and secret-shaped values before completing. If you ever see a claim about yourself you did not confirm, that is a bug.

## Honest scope

Running `/conduct` at the start of your work reduces Claude's own drift. It cannot stop a harness or hook injection from elsewhere (a loop or scheduled task in another session). The installed `instruction-precedence` rule is the behavioral guard for that case: a standing or injected task never outranks your live instruction.

## Contributing

Issues and improvements welcome at stefan@aurochs.agency. `github.com/skovalik/conduct` is the intended public home (not yet published).

---

(c) 2026 Stefan Kovalik. MIT licensed. See [LICENSE](LICENSE).
