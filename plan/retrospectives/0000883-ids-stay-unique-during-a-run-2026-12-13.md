---
title: "Retrospective: 2026-12-13 - Ids stay unique during a run"
summary: "A blameless review of step 7 of initiative 0000876, and the change it files."
status: "open"
---
# Retrospective: 2026-12-13 - Ids stay unique during a run

**Mode:** run
**Subject:** 0000883-ids-stay-unique-during-a-run
**Date:** 2026-12-13

## Summary

The step shipped eight requirements as ten inline units, with no rework and no `Blocked:` stop. The full suite passed in a clean clone. The merge with the initiative branch found a second ADR 0401, and `id-collisions.mjs` renumbered this step's ADR to 0402.

## What helped

- One commit per unit let a resumed session continue from `git log` (build-log lines `RED:`, `GREEN:`, and `Done:` per unit).
- The clean-clone suite run gave a result for the exact commit, and `suite-reuse.mjs` reused it in P3 (`Suite output:` line).
- `id-collisions.mjs` resolved the ADR number clash in one command (`renumbered: adr 0401 -> 0402`).

## What slowed the work

- P2 took about 9 hours of wall clock, mostly across a paused session and a 25-minute suite run (P2 `Wall clock` row).
- Each new test file needed a mirror under `src/ravintio-zero/tests/` and a sync run (build-log `Lint:` lines).
- `git rm -r -q plan/current` refused while the build log held an unstaged edit, and `archive-check.mjs` then exited 1 after the archive commit (ship Step 4).

## Keep

- Build each unit with its pin updates in one commit, so the suite stays green at every commit (`Deviation:` lines for the three pin updates).

## Change

- Make the archive step tolerate a late build log edit, and let `archive-check.mjs` pass when HEAD holds the archive. Owner: the pack maintainer. It lives in the ship skill and `archive-check.mjs`. A suite that runs the archive step with a dirty `plan/current/` verifies it.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Archive step and check tolerate a late build log edit | pack maintainer | `ravintio-zero/scripts/archive-check.mjs` and the ship skill | a suite with a dirty `plan/current/` | `plan/backlog/0000913-archive-check-after-staged-archive/entry.md`, from the retrospective `plan/retrospectives/0000883-ids-stay-unique-during-a-run-2026-12-13.md` |
