---
title: "Retrospective: 0000899 - Archived chart paths and activation"
summary: "What helped, what slowed the run, and what to try next in step 23."
status: "closed"
---
# Retrospective: 0000899 - Archived chart paths and activation

## What helped

- The `## Decisions` rows answered the merged units and the trace pin with no stop. Evidence: the archived build log.

## What slowed the run

- Three full suite runs took about 35 minutes each. Evidence: the archived build log.
- The plan missed the trace fixture. Evidence: `plan/postmortems/2026-12-16-rule-edit-broke-process-trace.md`.
- One timing suite failed in CI. Evidence: `plan/postmortems/2026-12-16-watcher-restore-check-failed-in-ci.md`.

## Keep

- Run the affected suites before each full run.

## Change

| Change | Owner | Lives in | Verified by | Ref |
|--------|-------|----------|-------------|-----|
| Name the trace fixture in the rule edit cause | pack | the plan skill reference | review | 0000926 |
| Make the watcher restore case wait on state | pack | `ravintio-zero/tests` | the suite | 0000927 |
