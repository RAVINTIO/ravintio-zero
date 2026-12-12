---
title: "Retrospective: 2026-12-06 - CI runs the real Langfuse client tests"
summary: "A blameless review of step 18, which added a CI job for the real Langfuse client tests."
status: "open"
---
# Retrospective: 2026-12-06 - CI runs the real Langfuse client tests

> Path: `plan/retrospectives/0000751-ci-runs-langfuse-client-tests-2026-12-06.md`. Written by `ravintio-retrospective`.

**Mode:** run
**Subject:** 0000751-ci-runs-langfuse-client-tests
**Date:** 2026-12-06

## Summary

The step added a CI job that installs the locked Langfuse packages and runs the real client tests. The job passed on the first CI run with 25 tests and no skip. One rework came from a text ban that the plan scan missed.

## What helped

- The chart approved the exact install command, so the step never stopped to ask (`plan/_archive/0000733-high-and-medium-backlog-initiative-2026-12-09/initiative.md`, `## Decisions`, row for step 18).
- The `RAVINTIO_REQUIRE_LANGFUSE` switch makes a skipped real test a failure, so a pass in CI means the real client ran (CI run 47610005079, `Results: 25 passed, 0 failed`).
- The full suite in a clean clone found the text ban before ship (build-log line `Tests run: full suite: 604 passed, 1 failed`).

## What slowed the work

- The first full suite run failed on a text ban. The fix cost a second run of about 35 minutes (build-log `Rework: REQ-001`, postmortem `plan/postmortems/2026-12-06-workflow-edit-missed-a-text-ban.md`).
- The PR conflicted with the initiative branch after three sibling steps merged. The step renumbered one ADR and one backlog entry (build-log line `Base merge`).
- The first full run waited about 40 minutes for the baseline run to end (build-log lines `Done: unit-3` and the baseline record at 03:33).

## Keep

- Split a plan unit so that each unit changes one file. Each unit then runs inline with its own RED and GREEN lines (build-log lines `Done: unit-1`, `Done: unit-2`, `Done: unit-3`).

## Change

- The plan scan for a workflow edit should grep the tests for each name the edit adds, not only the workflow file name (postmortem `2026-12-06-workflow-edit-missed-a-text-ban.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Extend the workflow cause of the plan scan | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a plan skill text suite | 0000816, from this retrospective |
