---
title: "Retrospective: 2026-12-13 - Closing push waits for the pipeline run"
summary: "A blameless review of step 4 of initiative 0000876, and the change it files."
status: "open"
---
# Retrospective: 2026-12-13 - Closing push waits for the pipeline run

> Path: `plan/retrospectives/0000880-closing-push-waits-for-the-pipeline-run-2026-12-13.md`. Written by `ravintio-retrospective`.
> Blameless: a cause names a gap in a process, check, standard, or tool.

**Mode:** run
**Subject:** 0000880-closing-push-waits-for-the-pipeline-run
**Date:** 2026-12-13

## Summary

The queue and the driver now run `pipeline-wait.mjs` after the check wait. The standards text names the closing refresh and the conflict exit. The first CI run failed on three suites, and one fix push made it green in 421 seconds.

## What helped

- A shared default wait stub in `assert.sh` kept the 17 queue suites unchanged apart from one helper (`plan/_archive/0000880-closing-push-waits-for-the-pipeline-run-2026-12-13/build-log.md`, P2 `Tests run:` lines).
- The `pipeline-wait.mjs` exit codes from commit `34d70039` meant the step added no new script.

## What slowed the work

- Three suites failed in CI. The runner pre-flight named the new stub helper as stray, and the how-zero-works trace pinned the edited step wording (`build-log.md`, `Rework:` line).
- The step sat unrecorded between P2 and P3 for about 8 hours, so the P2 wall clock needed a correction (`build-log.md`, P2 block).

## Keep

- Stub binaries replaced through environment variables, as in `MQ_PIPELINE_WAIT_BIN`, so suites run the real scripts with no network.

## Change

- P3 runs the runner pre-flight, which takes seconds, before the PR.

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| Run the runner pre-flight in P3 | `ravintio-validate-and-accept` | `skills/ravintio-validate-and-accept/SKILL.md` | A suite that greps the pre-flight command | `plan/backlog/0000907-p3-runs-the-runner-pre-flight/entry.md` |
