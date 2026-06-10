<!-- conduct, authored by Stefan Kovalik <stefan@aurochs.agency>. MIT License (see LICENSE). -->

# conduct: design

conduct packages a set of standing operating rules for Claude as a local, community-generic Claude Code plugin. It was distilled from a real working Claude Code setup (the author's solo design and development practice) and generalized so anyone can install a personalized copy. This document explains what it is, how it is built, and the three properties it is designed to demonstrate.

## Thesis

A reviewer reading only this file, the README, and `templates/` should be able to state and cite evidence for three properties:

1. **Honest.** conduct never fabricates a fact about the user. The bootstrap researches with web search OFF by default, tags any web finding as unverified, confirms every fact with the user, and never invents a date. A Phase-5 gate greps the installed files for unconfirmed proper nouns and secret-shaped values before it will mark the install complete.
2. **Verifiable.** Claims are runtime-proven, not asserted. The installed rule set is itself built around verification (see `templates/memory/feedback_verify-your-theories.md`), and the install ends in a seven-check gate that must pass before `KIT_STATUS` flips to `INITIALIZED`.
3. **Reusable.** One canonical source serves both personal use and community distribution. `templates/` holds the generic, tokenized rules; the personalized `CLAUDE.md` and `memory/` the command writes are the derivation; `/conduct update` is a real three-way merge that carries template improvements into an existing install without clobbering personalization.

## What it installs

- **7 Golden Rules**: deep-dive first, ask when uncertain, match existing patterns, explicit authorization for production, do not act unasked, plan before code, verify your theories.
- **An Anti-Sycophancy Protocol**: standing honesty checks (attribution discipline, compliment and tough-love audits, specific admissions over reflexive agreement).
- **A Session Memory Protocol**: save state continuously so a crash or context compaction never costs the user their place. It was built for an ADHD-pattern workflow; that origin sits behind the `{{NEUROTYPE}}` token and the protocol is retained regardless of the answer.
- **A `memory/` rule set**: a set of short "how Claude thinks and verifies" files, cross-linked by a frontmatter `name:` slug and indexed by `MEMORY.md`, loaded on demand.

## Extraction map (from a personal setup to a generic plugin)

The source was one person's project rules. Each piece was sorted into one of three buckets:

| Item | Bucket | Why |
|---|---|---|
| Identity, role, focus, neurotype | Tokenized (`{{USER_NAME}}`, `{{ROLE_BACKGROUND}}`, `{{USER_FOCUS}}`, `{{NEUROTYPE}}`) | Personal facts; filled per user, never assumed |
| OS, shell, workspace root, memory path, task tracker, screenshot path, commit attribution, detected tooling | Tokenized | Environment-specific; detected read-only and confirmed |
| 7 Golden Rules, Anti-Sycophancy Protocol, Session Memory Protocol | Kept (tokenized where a name appears) | Universal operating behavior |
| The `memory/` thinking-and-verifying rules | Kept | Universal; the lessons generalize across users |
| Voice model, wiki system, design methodology, client and persona rosters, issue-tracker commands | Dropped | Domain assets specific to the author's practice, not operating behavior |

The dropped row is the tell that this is genuinely generalized rather than a renamed personal config: everything that only made sense for one practice was removed, and what remained is behavior any Claude Code user would want.

## Architecture

### Why a command, not bundled context
A Claude Code plugin cannot auto-load a `CLAUDE.md`. Plugin content reaches the model only through skills, agents, hooks, or MCP. So conduct ships a COMMAND that WRITES a real `CLAUDE.md` (and `memory/`) into the user's chosen scope; that written file then auto-loads as a genuine project or global `CLAUDE.md`. The command is a thin launcher; the procedure it runs lives in `docs/bootstrap-procedure.md`.

### Two layers, joined by a real merge
- `templates/` is the canonical generic source, in `{{token}}` form. It is the single thing the maintainer edits.
- The personalized `CLAUDE.md` and `memory/` written to the user scope are the derivation.
- `/conduct update` is a true three-way merge: BASE is the install's recorded canonical form re-substituted with the user's token map, OURS is the live installed file, THEIRS is the current template re-substituted. Clean hunks apply automatically; real conflicts go to a per-hunk choice, so a user's edits survive a template update.

The merge baseline lives in a lockfile (`memory/.conduct-lock.json`) that records the token map and a per-file canonical hash. Tool-managed lines (the `KIT_STATUS` marker, fenced block sentinels) are excluded from every hash and merge, which keeps the lockfile flip-invariant: writing it while the install is still `UNINITIALIZED` and then flipping the marker last does not invalidate it.

### Crash-safe install
Personalization happens in a staging copy outside both the plugin and the destination. The live `CLAUDE.md` is the LAST write, so it never sits half-filled with raw tokens. The lockfile is written before the `KIT_STATUS: INITIALIZED` flip, which is the commit point. Every interrupted state maps to exactly one recoverable case via a total state-detection function over the file, the marker, the lockfile, and the sentinels.

### Provenance discipline
The install researches with the brakes on, so it cannot fabricate a fact about the user:

- **Web search is off by default**, opt-in per install. Any web finding is untrusted data, tagged unverified, and confirmed by the user before it is written; multiple same-name people are never merged into one profile.
- **Bio facts are user-asserted only.** They are written solely as a block the user pasted or edited and confirmed item by item, never as an inferred free-text bio. The installed `CLAUDE.md` carries a standing line that profile facts are user-asserted and may be stale.
- **Dates are never invented.** The bootstrap asks for the date rather than guessing one.
- **Tooling is inventoried names-only.** Detection reads the user's config but copies no secret value, token, or environment variable into any written file.

This is intent backed by enforcement: the Phase-5 gate below greps the installed files for unconfirmed proper nouns and secret-shaped values and refuses to complete if it finds any.

### The Phase-5 gate
The install will not mark itself complete until seven checks pass: banner removed, zero leftover tokens, no plugin-path or legacy markers left behind, no unconfirmed proper noun or secret-shaped value, all links resolve, no rule referencing a tool the user lacks, and the destination ignores its own runtime artifacts. On any failure the marker stays `UNINITIALIZED` and the journal records which check failed.

### The SessionStart hook
An opt-in, project-scope hook reminds the user to run `/conduct` when the plugin is installed but not yet initialized in the current project, and is silent in every other state. It is fail-open (any error exits 0 and injects nothing, never blocking a session) and self-silencing (it speaks only in the one state where a reminder helps). Global installs are not hook-served, because a hook cannot resolve a global scope at session start; the README and a one-time banner cover that case.

## Two lessons baked in

- **instruction-precedence.** A standing, scheduled, or injected task never outranks a live instruction. This rule exists because of a real failure: a loop's Stop hook re-injected another session's task into unrelated sessions, and the model kept following it over the live user. conduct applies the rule to itself, since the bundled procedure is data subordinate to the live user and to the Golden Rules.
- **No broken "pure-bash JSON escaper."** The hook emits a fixed, JSON-safe constant directly rather than shipping a runtime escaper. The common `${var//pat/repl}` escaper is silently broken under bash 5.2 (patsub_replacement mangles backslashes in the replacement string); rather than ship a subtly-wrong helper, conduct removes it and documents the gotcha in the hook. This is the kind of "looks right, is wrong" defect the rule set is built to catch.

## Provenance

conduct was authored by Stefan Kovalik and generalized from his own Aurochs working setup. The author credit is contact attribution, not product branding; conduct is community-generic and MIT-licensed. It is distributed locally for now. `github.com/skovalik/conduct` is the intended public home and is not yet published.
