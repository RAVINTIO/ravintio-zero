---
title: "Backlog Entry: 0000914 - Test impact lists suites that copy a script's imports"
summary: "A new import in a pack script breaks a suite that copies the script into a stub folder, and the plan scan misses it."
status: "open"
priority: "low"
theme: "plan-scan"
---
# Backlog Entry: 0000914 - Test impact lists suites that copy a script's imports

**Source feature:** 0000881-queue-check-reads-and-recovery

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-13

---

## Problem

Step 5 of initiative 0000876 added `billing-failure.mjs` as an import of `merge-queue.mjs`. `test-0000464-req-001-002-queue-branches.sh` copies `merge-queue.mjs` and its imports into a stub folder, so the suite failed with a module-not-found error. The plan scan in `references/test-impact-causes.md` has no cause for a new import, so the plan did not list the suite.

## Wanted outcome

- `test-impact-causes.md` gains a cause for a script that gains an import. The cause tells the plan to grep `ravintio-zero/tests/` for suites that copy that script.
- The check: a test pins the new cause anchor in the file.

## Why Deferred

The step had no room in scope for a plan skill reference edit. Source retrospective: `plan/retrospectives/0000881-queue-check-reads-and-recovery-2026-12-13.md`.
