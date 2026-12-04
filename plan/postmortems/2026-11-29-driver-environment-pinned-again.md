---
title: "Postmortem: 2026-11-29 - driver environment pinned again"
summary: "One suite failed in CI after the driver gained RAVINTIO_STEP_TMP, and the local suite runs did not include it."
status: "closed"
---
# Postmortem: 2026-11-29 - driver environment pinned again

> Path: `plan/postmortems/2026-11-29-driver-environment-pinned-again.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** failed CI run
**Feature:** 0000614-step-temp-variable
**Date:** 2026-11-29

## Summary

The driver now sets `RAVINTIO_STEP_TMP`. `test-0000151-req-013-roadmap-telemetry-labels.sh` compares the whole child environment and failed on shard 4 of PR 271. The agent added the variable to the two ignore lists.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T09:07:29Z | The driver change landed with its own suite green | build log, Done line for U1 |
| 2026-11-29T09:45:00Z | The step raised PR 271 and CI started | PR 271 |
| 2026-11-29T09:53:37Z | Shard 4 failed `req-013 (c): no other child variable differs` | CI log of bash-suites shard 4 |
| 2026-11-29T10:00:16Z | The agent added `RAVINTIO_STEP_TMP` to both ignore lists | commit ab97115d |

First missed chance to catch it: the Test impact scan in `plan/current/execution-plan.md`. It lists no suite that diffs the child environment, although the earlier postmortem of 2026-11-26 names the same kind of suite.

## 5 whys

1. A suite that diffs the child environment failed in CI.
2. The driver added a variable that the suite does not ignore.
3. The local runs covered the cause list of the plan and not the full suite, as the chart decision row allows.
4. The scan has no cause for a new variable in the driver's child environment.
5. No check ties a change in the driver's environment to the suites that pin it.

**Gap:** The Test impact scan has no cause for the driver's child environment, and the full suite runs only in CI.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Add `RAVINTIO_STEP_TMP` to both ignore lists of the suite | done | step 1 | `src/ravintio-zero/tests/test-0000151-req-013-roadmap-telemetry-labels.sh` | the suite and CI | commit ab97115d |
| preventive | none, because the 2026-11-26 postmortem names the same gap and a shared environment helper is a separate refactor | none | step 1 | none | none | none |
| detective | none, because CI found the failure before the merge | none | step 1 | none | none | none |
