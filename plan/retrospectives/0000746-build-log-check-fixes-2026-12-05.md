---
title: "Retrospective: 2026-12-05 - Build log check fixes"
summary: "Three build log check fixes shipped. Suite runs took most of the time, and hooks blocked four calls."
status: "open"
---
# Retrospective: 2026-12-05 - Build log check fixes

**Mode:** run
**Subject:** 0000746-build-log-check-fixes
**Date:** 2026-12-05

## Summary

The step shipped three fixes to `build-log-check.mjs` in PR 320. Two full suite runs took most of the wall clock.

## What helped

- Three test files let the test writers run in one batch (build log, `Departure:` line).
- The fresh reviewers found two duplicate code paths in checks 10 and 13 (build log, `Improve:` lines).
- The new unit mode checked this run's own units in P2 (build log, `Done: U-all` and `Done: living-docs`).
- The P2 suite run served P3 (build log, `Suite reuse:` line).

## What slowed the work

- P2 took 96 of the 105 minutes, mostly for the baseline and the full suite (build log, phase wall clocks).
- Hooks blocked four calls. Two reached `block-forced-add` through text, and two reached `gate-write` through the `.t` scratch folder (build log, `Hook block:` lines). Entries 0000669 and 0000683 cover these.
- No rule names the TDD loop for one unit with several requirements (build log, `Departure:` line).
- The CI run took 441 seconds, over the 420-second threshold (build report, workflow governance).

## Keep

- The run of `build-log-check.mjs --unit` after each `Done:` line (build log, P2).

## Change

- Name the loop and the markers for a unit that holds several requirements.
- Tell a step how to name its scratch folder in a command, as entry 0000669 suggests.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Name the loop for a shared unit | `ravintio-implement` | `ravintio-zero/skills/ravintio-implement/SKILL.md` | a new suite | backlog entry 0000788 |
| Guide the scratch folder form in commands | `ravintio-orchestrator` | the P0 baseline and P3 clean-clone rules | review | backlog entry 0000669, filed earlier |
