---
title: "Postmortem: 2026-12-16 - Stub and signal gaps in the eval runner"
summary: "Two defects passed the unit suites: a stub hid a side effect of pack setup, and a detached group lost SIGHUP."
status: "open"
---
# Postmortem: 2026-12-16 - Stub and signal gaps in the eval runner

**Trigger:** P2 self-correction
**Feature:** 0000903-eval-clone-isolation
**Date:** 2026-12-16

## Summary

The runner scored every brief 0 on this repo, and a closed terminal left a brief running. The run fixed both before the PR.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-16T06:30:45Z | Unit U1 reads GREEN against a stub setup script | build log, `GREEN: U1` |
| 2026-12-16T06:34Z | A run on this repo reads `cannot clear run state` | build log, `Rework: REQ-001` |
| 2026-12-16T07:13Z | The security review finds that `SIGHUP` stops no brief | build log, `Rework: REQ-002` |

First missed chance to catch it: the plan, which named no run of the real setup and no signal list.

## 5 whys

1. Two defects in the runner passed its unit suite.
2. The suite stubbed pack setup, and it sent `SIGTERM` only.
3. The requirements named only the cases that the suite then tested.
4. The plan rules ask for no run of a real script and no signal list.
5. The plan rules reference has a gap for both cases.

**Gap:** the plan rules reference.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Check run state before setup, and stop briefs on `SIGHUP` | done | step 27 | `ravintio-zero/scripts/eval-run.mjs` | `test-0000903-req-001-eval-clone-isolation.sh` | 9bdb75d7 |
| preventive | Plan a run of each real script that a suite stubs | filed | maintainer | `ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | plan review | 0000936 |
| detective | Ask for the signal list of a detached child | filed | maintainer | `ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | plan review | 0000937 |
