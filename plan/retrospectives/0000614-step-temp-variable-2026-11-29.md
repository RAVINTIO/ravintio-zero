---
title: "Retrospective: 2026-11-29 - step temp variable"
summary: "A blameless review of step 1 of initiative 0000613, which added RAVINTIO_STEP_TMP and a workspace guard."
status: "closed"
---
# Retrospective: 2026-11-29 - step temp variable

> Path: `plan/retrospectives/0000614-step-temp-variable-2026-11-29.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Mode:** run
**Subject:** 0000614-step-temp-variable
**Date:** 2026-11-29

## Summary

The step added `RAVINTIO_STEP_TMP`, a runner folder and git ceiling, and a workspace guard in 19 suites. One CI shard failed on a suite that diffs the driver environment. The step passed CI on the second push.

## What helped

- The failing `mktemp` test ran the real `make_workspace` functions and reproduced the 2026-11-26 leak before the fix (build log, `RED: U3`).
- Related suites ran before the PR, so CI found only one failure (build log, `Tests run:` lines).

## What slowed the work

- Four steps ran their baseline and clean-clone suites at once. The baseline took 41 minutes instead of 13 (build log, P0 start and `baseline-failures.md`).
- A suite that diffs the child environment was not on the plan's test impact list (`plan/postmortems/2026-11-29-driver-environment-pinned-again.md`).
- The longest CI run took 664 seconds against a 420-second threshold (`build-report.md`).

## Keep

- Run the real helper functions under a failing stub, as `test-0000614-req-005-failed-mktemp.sh` does (`src/ravintio-zero/tests/test-0000614-req-005-failed-mktemp.sh`).

## Change

- Add a test impact cause for the driver child environment (`plan/postmortems/2026-11-29-driver-environment-pinned-again.md`).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Add a test impact cause for the driver child environment | pipeline text | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a pin test on the cause text | backlog entry 0000663, from the retrospective `plan/retrospectives/0000614-step-temp-variable-2026-11-29.md` |
