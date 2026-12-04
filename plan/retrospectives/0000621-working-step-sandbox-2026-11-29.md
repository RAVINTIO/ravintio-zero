---
title: "Retrospective: 2026-11-29 - opt-in step sandbox"
summary: "A blameless review of step 8: an opt-in step sandbox with a live probe, two avoidable self-corrections, and one change filed."
status: "open"
---
# Retrospective: 2026-11-29 - opt-in step sandbox

> Path: `plan/retrospectives/0000621-working-step-sandbox-2026-11-29.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000621-working-step-sandbox
**Date:** 2026-11-29

## Summary

The step shipped an opt-in sandbox for step sessions, a probe script, and five suites. The live probe passed on the first run. Two avoidable self-corrections came from the test fixtures, and each has a postmortem.

## What helped

- The chart's Decisions rows covered the probe push and the probe failure, so the step stopped for no fork (`plan/_archive/0000621-working-step-sandbox-2026-11-29/build-log.md`, Decisions lines).
- A control run outside the sandbox showed that the probe tells the sandbox from no sandbox (`verification-report.md`, Control run).
- The queue item gave the leak a clear fix list, so the rework took minutes (`plan/postmortems/2026-11-29-suite-wrote-live-ready-file.md`).

## What slowed the work

- The baseline run took about 32 minutes and held P3 (build log: baseline start 10:47, end 11:19).
- CI shard 3 failed on a helper that the plan had flagged but not assigned to a unit (`plan/postmortems/2026-11-29-new-helper-not-in-runner-list.md`).
- Two suites shared one stub path, so the wrong stub ran in the serial path (`plan/postmortems/2026-11-29-suite-wrote-live-ready-file.md`).
- The `gate-write` hook blocked writes to relative paths after a `cd` and to scratch files in `.t/`. The hook text names `plan/current/design.md` as the fix, which does not suit scratch files (hook output seen in P0 and P2, not logged).

## Keep

- Run the live probe with a control run, so a pass has meaning (`verification-report.md`).
- Name each Test impact row in the plan (`execution-plan.md`, Test impact). The row for `run-tests.sh` was right and only lacked an owner.

## Change

- Run the test pre-flight in P2 after a new file under `tests/` (CI failure of PR 275, shard 3). The pre-flight takes seconds and names the file.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Run `RAVINTIO_PREFLIGHT_ONLY=1 bash ravintio-zero/tests/run-tests.sh` in P2 after a new file under `tests/` | pack maintainers | `ravintio-zero/skills/ravintio-implement/SKILL.md` | A suite that reads the skill text | `plan/backlog/0000667-implement-runs-test-preflight/entry.md`, from `plan/retrospectives/0000621-working-step-sandbox-2026-11-29.md` |
