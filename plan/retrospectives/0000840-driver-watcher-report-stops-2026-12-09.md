---
title: "Retrospective: 2026-12-09 - Driver and watcher report every stop and suite"
summary: "A blameless review of step 21, which shipped after a three-day wait for a human approval."
status: "open"
---
# Retrospective: 2026-12-09 - Driver and watcher report every stop and suite

> Path: `plan/retrospectives/0000840-driver-watcher-report-stops-2026-12-09.md`. Written by `ravintio-retrospective`.

**Mode:** run
**Subject:** 0000840-driver-watcher-report-stops
**Date:** 2026-12-09

## Summary

Step 21 shipped 13 requirements. The full suite passed with 630 feature suites and 19 regression suites. The run waited three days at P3 for the human approval of three shared files.

## What helped

- The planned human stop kept the guard from widening without approval (`Question:` and `Resolved:` lines in `plan/_archive/0000840-driver-watcher-report-stops-2026-12-09/build-log.md`).
- A resolver that keeps only both-side additions let the approval apply without a design change (ADR-0397).
- A stop record found each open stop through a restart (`plan/postmortems/2026-12-09-shared-docs-list-stop-needed-approval.md`).

## What slowed the work

- The full suite takes 35 to 40 minutes. Two background runs stopped before they finished, and a third run with `nohup` completed (build report, improvement suggestions).
- The approval changed five artifacts that the plan treated as final (`plan/postmortems/2026-12-09-shared-docs-approval-needed-test-and-doc-rework.md`).
- A header pin failed in the full suite (`plan/postmortems/2026-12-09-driver-header-pin-failed-in-full-suite.md`).

## Keep

- Stop at P3 for each file that joins a fail-closed list (`Resolved:` line of 2026-12-09T03:41:09Z).

## Change

- Add two steps to the plan skill. Grep the tests for fixed line windows, and list the edits that follow each answer to a planned human stop. Owner: pack maintainer. Lives in `ravintio-zero/skills/ravintio-plan/`. Verified by a plan skill text suite.
- Run the full suite detached in P3, so a task limit cannot stop it. Owner: pack maintainer. Lives in `ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md`. Verified by review.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Plan scan lists line-window pins and edits after a human stop | pack maintainer | `ravintio-zero/skills/ravintio-plan/` | a plan skill text suite | 0000856, source `plan/retrospectives/0000840-driver-watcher-report-stops-2026-12-09.md` |
| Run the full suite detached in P3 | pack maintainer | `ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | review | 0000856, source `plan/retrospectives/0000840-driver-watcher-report-stops-2026-12-09.md` |
