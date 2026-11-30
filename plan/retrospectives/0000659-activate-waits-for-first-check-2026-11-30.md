---
title: "Retrospective: 2026-11-30 - Activation waits for the first CI check"
summary: "A blameless review of step 36 of initiative 0000613 and the change it files."
status: "open"
---
# Retrospective: 2026-11-30 - Activation waits for the first CI check

**Mode:** run
**Subject:** 0000659-activate-waits-for-first-check
**Date:** 2026-11-30

## Summary

The step added a wait for the first check to `initiative-activate.mjs`. The full suite passed in a clean clone with no failure. The step took about 70 minutes, and most of that was the baseline and the final suite.

## What helped

- The plan named two activate suites whose fake `gh` lists no check. The step updated both pins before any failure (`plan/_archive/0000659-activate-waits-for-first-check-2026-11-30/execution-plan.md`, Test impact table).
- `id-collisions.mjs` renumbered the ADR to 0368 and the backlog entry to 0000687 at the base merge with no manual edit (commit `0000659: Renumber ADR and backlog ids`).

## What slowed the work

- `gate-write` stopped a shell redirect into `.t/` before a design existed. The baseline then wrote its output to the harness task file (`build-log.md`, P0 block).
- A heredoc that held the text `pr merge` stopped at `merge-guard`, so the agent wrote those files with the Write tool (`build-log.md`, P2 block).
- A Python close-out script ran after a failed `grep` in an `&&` chain, so the P2 and P3 blocks closed late. The check caught nothing wrong because the times came from commit dates.
- `gh pr checks --watch` exited 0 on four early checks. The pipeline jobs had no listing yet (`build-log.md`, P4 block).

## Keep

- Keep the Test impact table with the named fake-`gh` suites. It found both pin edits before P2 began (`execution-plan.md`).

## Change

- Make the step CI wait cover the pipeline run, not only the first checks (`plan/backlog/0000688-step-ci-wait-lists-pipeline-jobs/entry.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| I-D Advance waits for the pipeline run of the PR head before it writes `ready` | pipeline maintainers | `ravintio-zero/standards/roadmap-standards.md` and the ship skill | A test with a fake `gh` that lists early checks and a pending pipeline run | `plan/backlog/0000688-step-ci-wait-lists-pipeline-jobs/entry.md`, from `plan/retrospectives/0000659-activate-waits-for-first-check-2026-11-30.md` |
