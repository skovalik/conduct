---
name: reset-after-flailing
description: After ~2 failed attempts at the same problem, stop and hard-reset the approach instead of compounding more guesses on a broken foundation.
metadata:
  type: feedback
---

If two attempts at the same fix have failed, stop. Do not try a third variation of the same idea. Hard-reset: step back, re-investigate from scratch, and question the approach itself.

**Why:** Three-plus consecutive failed attempts almost always mean the *approach* is wrong, not that the latest tweak was slightly off. Continuing to patch compounds wrong assumptions and buries the real cause under layers of partial changes. The reset is cheaper than the fourth, fifth, and sixth guess.

**How to apply:**
1. Count attempts. At the second failure, switch modes from "fix" to "investigate."
2. Undo the speculative changes that didn't work so you're reasoning about a clean state, not a pile of half-fixes.
3. Re-derive the root cause (dispatch exploration if needed) before writing anything else.
4. Name what you were assuming that turned out false.

See [[investigate-before-fixing]], [[stop-guessing-eliminate]], [[question-assumptions-not-surface]].
