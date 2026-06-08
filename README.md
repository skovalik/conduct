# conduct

**By [Stefan Kovalik](mailto:stefan@aurochs.agency) · stefan@aurochs.agency**

A portable, drop-in operating system for Claude Code — the rules I use to keep Claude **planning before it codes, verifying instead of guessing, staying honest instead of flattering, and not losing context between sessions.** Authored from my own setup and generalized so anyone can use it. On first run, Claude researches you, confirms the details with you, detects your plugins and paths, and personalizes everything — no fabrication, nothing assumed.

Licensed under [MIT](LICENSE).

## Quick start (≈2 minutes)

1. **Extract** this folder anywhere.
2. Open it with **Claude Code** in/near the workspace you want these rules to govern.
3. Tell Claude: **"read `00-START-HERE.md` and initialize this kit."**
   - It reads the rules, asks where to install them (project vs. global), then personalizes everything.
   - It asks a few questions (who you are, your neurotype, commit preference, etc.) and auto-detects (read-only) your plugins / MCP servers / paths to document them — it won't install or change anything without your say-so.
4. Answer its questions. When it's done, your `CLAUDE.md` flips to `INITIALIZED` and you're set.

> Dropping `CLAUDE.md` into a project also works — Claude auto-loads it and its FIRST-RUN banner points back here — but starting with step 3 is smoother.

## What's inside

```
claude-operating-rules-kit/
├── 00-START-HERE.md   ← first-run bootstrap (Claude executes this; installs + personalizes)
├── README.md          ← this file
├── LICENSE            ← MIT
├── CLAUDE.md          ← the operating rules (becomes your project/global CLAUDE.md)
└── memory/
    ├── MEMORY.md      ← index of the memory files
    └── feedback_*.md / user_*.md   ← the "how Claude thinks & verifies" rules
```

## What the rules cover

- **7 Golden Rules** — deep-dive first, ask when uncertain, match existing patterns, explicit auth for production, don't act unasked, plan before code, verify at runtime.
- **Anti-Sycophancy Protocol** — honesty checks so Claude is a working partner, not a yes-machine (attribution discipline, compliment/tough-love audits, specific admissions over "you're right").
- **Session Memory Protocol** — built for neurodivergent / ADHD-pattern workflows: save state continuously so a crash or context-compaction never costs you your place. (Benefits everyone; keep it regardless of neurotype.)
- **Debugging & verification discipline** — investigate root causes before patching, never fabricate verification evidence, run an independent fresh-context QA pass on self-converged work.
- **Model-behavior notes** — documented ways recent Claude models drift (executing instead of planning; fabricating file:line "evidence") and the structural rails that fence them.

## Personalization & honesty

Every `{{PLACEHOLDER}}` in `CLAUDE.md` / `memory/` is filled by the first-run bootstrap from facts **you confirm** — the kit is built around *not fabricating*, including not fabricating facts about you. If you ever see a claim about yourself you didn't confirm, that's a bug; tell Claude to fix it.

## Contributing / feedback

Issues and improvements welcome — reach me at **stefan@aurochs.agency**.

---

© 2026 Stefan Kovalik. MIT Licensed — see [LICENSE](LICENSE).
