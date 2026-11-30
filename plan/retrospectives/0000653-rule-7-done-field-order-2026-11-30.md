---
title: "Retrospective: 2026-11-30 - Rule 7 reads Done fields in any order"
summary: "A blameless review of step 33 of initiative 0000613 and the change it files."
status: "open"
---
# Retrospective: 2026-11-30 - Rule 7 reads Done fields in any order

**Mode:** run
**Subject:** 0000653-rule-7-done-field-order
**Date:** 2026-11-30

## Summary

The step fixed rule 7 of `build-log-check.mjs` and added an early unit check to `build-log-mark.mjs`. CI passed on the first push. The P3 suite run took about 99 minutes, so the step took about 2 hours in all.

## What helped

- The plan listed the two suites that call `Done` with tier `inline`, so the step updated one pin before any failure (`plan/_archive/0000653-rule-7-done-field-order-2026-11-30/execution-plan.md`).
- `shared-files.mjs` and `id-collisions.mjs` cleared the base merge conflicts and renumbered the ADR to 0366 with no manual edit (commit `0000653: Merge the initiative branch`).

## What slowed the work

- The P3 suite run took about 99 minutes against 28 minutes for the baseline. The build log holds no end time for either run, so the cause stays open (`build-log.md` P3 block, `p3.out` file times).
- A Monitor on the baseline expired after 10 minutes with no event, as rule `p0-start-baseline` says it can (`build-log.md`, P3 block).
- A `git add` with a shell variable stopped at the `block-forced-add` guard, and one `cd` with a bare file name stopped at `gate-write`. Both rules are in the pack text already.

## Keep

- Keep the batch plan with named impact suites. It found the pin edit before P2 began (`execution-plan.md`, Test impact table).

## Change

- Log the start and end of each background suite run, so a slow run shows its cause (`build-log.md` P3 block).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Log a `Suite run:` line with the end time and minutes for each background suite run | pipeline maintainers | `ravintio-zero/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` and the validate skill | `build-log-check.mjs` finds a `Suite run:` line for each suite run | `plan/backlog/0000685-log-suite-start-and-end-times/entry.md`, from `plan/retrospectives/0000653-rule-7-done-field-order-2026-11-30.md` |
