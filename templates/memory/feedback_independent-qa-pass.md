---
name: independent-qa-pass
description: After any self-converged work (an iterated plan, spec, or audit), run a fresh-context multi-agent QA pass before trusting its confidence claim. Self-review has a structural blindspot.
metadata:
  type: feedback
---

After Claude iterates on a plan/spec/audit to "convergence" and reports high confidence, run an **independent QA pass** — several fresh-context agents, each with a distinct adversarial lens — before accepting that confidence. Self-review structurally cannot catch some classes of defect.

**Why:** Iterative self-review measures internal consistency and completeness well, but it has a blindspot for its own errors. In practice, work that self-review rated ~90%+ has repeatedly had multiple build-blocking defects surfaced on the *first* round of fresh-eye review — missing imports, regex edge cases, version incompatibilities, path/security issues, and "documentation-code drift" (the fix-log claims something was wired that wasn't). Fresh context with a different lens sees what the author-context normalized away.

**How to apply:**
1. Spawn N parallel agents (typically ~5), each reading the artifact in fresh context with one lens. Pick lenses to fit the artifact, e.g.:
   - Code correctness (bugs, types, imports, off-by-one, regex edges)
   - Integration/contract consistency (signatures, config keys, file paths, schemas across boundaries)
   - Adversarial security (what the existing safety primitives *don't* catch)
   - Failure modes & edge cases (imperfect inputs, partial writes, concurrency, resource exhaustion)
   - Production readiness (observability, recovery, deploy/upgrade path)
2. Use a 3-tier severity ladder: **BLOCKER / MAJOR / MINOR**. If undecided between MAJOR and BLOCKER, call it BLOCKER and let {{USER_NAME}} demote.
3. Don't trust any single agent's self-reported confidence — cross-lens dispersion is the real signal. A lone agent reporting 99% (or 0%) is an outlier, not ground truth.
4. **Stop criterion (saturation):** when a round yields fewer than ~2 genuinely-new findings and all remaining are below BLOCKER.
5. **When the artifact IS code** (shell/script/regex interop), this pattern doesn't converge by re-reading — build the substrate, run it against fixtures, and fix by re-running (Golden Rule 7).

**What self-review misses specifically:** code-as-written correctness; drift introduced *during* the loop; adversarial edge cases the plan never considered; "vapor landing" (a function body shipped without wiring its callers/CLI/tests); "meta-vapor" (the iteration log claims a fix that silently failed — verify with grep, not with the log).

See [[verify-runtime-not-code-reading]], [[opus48-planning-regression]].
