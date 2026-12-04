---
title: "Retrospective: 2026-11-30 - Route a human approval to a stopped step"
summary: "A blameless review of step 34 of initiative 0000613, and the change it files."
status: "open"
---
# Retrospective: 2026-11-30 - Route a human approval to a stopped step

**Mode:** run
**Subject:** 0000655-route-approval-to-stopped-step
**Date:** 2026-11-30

## Summary

The step added one rule to the roadmap standards, one sentence to the initiative skill, and a test. All 549 feature suites passed. CI passed on the first run (PR 294). Most of the wall clock went to the pack suite.

## What helped

- The impact scan named the 120 line cap before any edit. The skill rule joined an existing rule, so the skill stayed at 118 lines (`execution-plan.md` Test impact table).
- The shared-file and id-collision scripts resolved the base merge in two calls (`build-log.md` line "The base merge at ship held a second collision").

## What slowed the work

- P2 took 51 minutes. Six suites ran on the machine at once, so the full suite and the baseline each ran about 50 minutes (`build-log.md` P2 block).
- The branch started behind the initiative tip, so P0 had no baseline script until a manual merge (`build-log.md`, "Merged origin/initiative/0000613-full-backlog").
- The mark script refused Done for two inline units that shared one test, so their RED lines carry later times (`build-log.md`, Deviation line).

## Keep

- Inline TDD with a failing test first for text-only units, which kept the step at zero agents (`build-report.md` Phases table).

## Change

- Merge the initiative tip into a restarted step that holds its own commits (`build-log.md`, queue item note and the manual merge).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Merge the initiative tip on restart when the step has commits | driver lane | `ravintio-zero/scripts/initiative-run.mjs` | A fixture test of the refresh | `plan/backlog/0000688-restarted-step-merges-initiative-tip/entry.md`, from this retrospective |
