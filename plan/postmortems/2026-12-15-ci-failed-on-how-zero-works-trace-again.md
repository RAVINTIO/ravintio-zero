---
title: "Postmortem: 2026-12-15 - CI failed on the how-zero-works trace again"
summary: "A blameless record of why a ship-time edit of step 6 in how-zero-works.md reached CI without a matching trace hash."
status: "open"
---
# Postmortem: 2026-12-15 - CI failed on the how-zero-works trace again

> Path: `plan/postmortems/2026-12-15-ci-failed-on-how-zero-works-trace-again.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** failed CI run
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Date:** 2026-12-15

## Summary

CI shard 4 failed `test-0000753-req-001-trace-process-reference.sh` on PR #350. The ship docs check forced an edit of step 6 in `docs/how-zero-works.md`, and the trace fixture kept the old step hash. The closing push had not happened, so no merge was at risk.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-15T03:23:38Z | P1 ended. The Test impact table named `docs/decisions-index.md` as the only living doc edit. | `plan/current/execution-plan.md`, row Living doc edit |
| 2026-12-15T04:03:51Z | The full local suite passed with 654 suites. | `plan/current/build-log.md`, line `Tests run: full suite` |
| 2026-12-15T04:39:33Z | `docs-check.mjs ship` listed `docs/how-zero-works.md` as NOT updated. The step edited item 6. | commit `0000887: Write changelog and accept ADR 0405` |
| 2026-12-15T04:40:03Z | The step raised PR #350 and set its number. | commit `0000887: Set the PR number` |
| 2026-12-15T04:43:30Z | Shard 4 failed `test-0000753`, with `run step 6: step changed`. | CI run 49464857702, job 152270834081 |
| 2026-12-15T04:45:41Z | The step recorded the new hash with `process-trace.mjs record`. | commit `0000887: Record the new step 6 trace hash` |

First missed chance to catch it: the P3 full suite ran at 04:03, before the ship docs check forced the doc edit at 04:39. The local run after that edit named `test-0000646` and not `test-0000753`.

## 5 whys

1. `test-0000753` failed because the step 6 text changed and the trace fixture held the old hash.
2. The step edited step 6 because `docs-check.mjs ship` requires an update to a doc that a changed `update_when` path triggers.
3. The plan did not list that edit, because the Test impact scan ran at P1 and found no trigger for `how-zero-works.md`.
4. The ship check reads the manifest triggers, and the scan has no step that reads them at P1.
5. No check runs the affected suites after a ship-time doc edit, so a late edit reaches CI untested.

**Gap:** The Test impact scan does not read the `update_when` triggers of `docs/manifest/`, and no check reruns suites after a ship-time doc edit.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Record the new step hash in both trees. | done | step 11 | `ravintio-zero/tests/fixtures/how-zero-works-trace.tsv` | `test-0000753` and `test-0000646` pass | commit `677a16ea` |
| preventive | Add a scan cause that lists suites which read a living doc that a manifest trigger forces. | filed | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | A suite reads the new cause anchor | 0000908 |
| detective | Run the suites that read each doc after the ship docs check edits it. | filed | pack maintainer | `ravintio-zero/skills/ravintio-ship/references/ship-steps.md` | A suite reads the new ship rule | 0000785 |
