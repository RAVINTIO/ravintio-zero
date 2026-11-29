---
title: "Postmortem: 2026-11-29 - new helper not in the runner list"
summary: "A new test helper was missing from the known non-suite list in run-tests.sh, so the bash-suites shard 3 job failed on its undiscovered-file check."
status: "closed"
---
# Postmortem: 2026-11-29 - new helper not in the runner list

> Path: `plan/postmortems/2026-11-29-new-helper-not-in-runner-list.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** failed CI run
**Feature:** 0000621-working-step-sandbox
**Date:** 2026-11-29

## Summary

CI job `bash-suites shard 3` on PR 275 failed with `Undiscovered file: helpers/sandbox-serial.sh`. Every suite in the shard passed. The run needed one more commit.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T10:51 | The plan listed `run-tests.sh` under the New test file cause but gave it no unit. | `plan/_archive/0000621-working-step-sandbox-2026-11-29/execution-plan.md`, Test impact table |
| 2026-11-29T10:52 | U1 added `helpers/sandbox-serial.sh`. | commit 365bb4ac |
| 2026-11-29T11:08 | The local full suite was skipped under the chart's time-limit row. The pre-flight check never ran. | build log, P3 block |
| 2026-11-29T11:24 | CI shard 3 printed `Undiscovered file: helpers/sandbox-serial.sh` and failed. | CI job log of run 46257051658 |

First missed chance to catch it: P2. `RAVINTIO_PREFLIGHT_ONLY=1 bash ravintio-zero/tests/run-tests.sh` takes seconds and names the file.

## 5 whys

1. CI failed on an undiscovered file.
2. `run-tests.sh` fails the run for any file under `tests/` that is neither a suite nor a listed helper.
3. The new helper was not in the list.
4. The plan named the list as a risk but gave the edit to no unit. The step also skipped the local full run that would have shown the gap.
5. No fast check runs in P2 when a step adds a file under `tests/`.

**Gap:** the pre-flight check runs only inside the full suite, and the plan has no rule that turns a Test impact row into a unit.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Add the helper to `KNOWN_NON_SUITES` in both trees. | done | step 8 | `ravintio-zero/tests/run-tests.sh` | `RAVINTIO_PREFLIGHT_ONLY=1` exits 0, then CI | 15d94e6b |
| preventive | none, because the plan skill already lists the runner under the New test file cause. A rule that forces a unit for each row needs its own design. | none | none | none | none | none |
| detective | none, because the pre-flight command already exists. Adding it to the implement skill is a pack change outside this step. | none | none | none | none | none |
