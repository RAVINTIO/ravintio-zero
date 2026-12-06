---
title: "Postmortem: 2026-12-05 - A living doc edit broke its shape suite"
summary: "A blameless record of why a plan missed the suite that checks the shape of a living doc."
status: "closed"
---
# Postmortem: 2026-12-05 - A living doc edit broke its shape suite

**Trigger:** P2 self-correction
**Feature:** 0000742-plan-batch-guard-pin-rules
**Date:** 2026-12-05

## Summary

A living docs unit added a second sentence to one step of `docs/how-zero-works.md`. A suite that allows one sentence for each step failed in P2, and the step reworked the doc.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T05:39:06Z | P1 closed with no suite listed for the living docs unit | `plan/current/execution-plan.md`, `## Test impact` |
| 2026-12-05T05:40:48Z | The living docs unit logged `GREEN:` as a unit with no executable check | `plan/current/build-log.md`, `GREEN: U-2` |
| 2026-12-05T05:43:51Z | The impact run failed `test-0000646-req-001-how-zero-works.sh` | `plan/current/build-log.md`, `Rework: REQ-002` |
| 2026-12-05T05:44:04Z | The suite passed after the doc edit | `plan/current/build-log.md`, `Tests run: REQ-002` |

First missed chance to catch it: the Test impact scan in P1 could have listed the suite for the doc.

## 5 whys

1. A suite failed in P2 on a step of `docs/how-zero-works.md`.
2. The step held two sentences, and the suite allows one.
3. The living docs unit ran no suite before it closed.
4. The execution plan listed no suite for the files of that unit.
5. The Test impact scan has no cause for a living doc edit.

**Gap:** `ravintio-plan/references/test-impact-causes.md` holds no cause for a living doc edit.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Join the two sentences of step 6 into one | done | pack maintainer | `docs/how-zero-works.md` | `test-0000646-req-001-how-zero-works.sh` | 89140c4d |
| preventive | Add a `Living doc edit` cause to the Test impact scan | filed | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a suite that pins the cause | 0000784 |
| detective | none, because the run of the suites that name each touched file already found the failure in P2 | none | pack maintainer | `plan/current/build-log.md` | review | none |
