---
title: "Postmortem: 2026-12-05 - P3 hand run script refused"
summary: "P3 stopped when the write guard refused a scratch script for a hand run of the driver."
status: "closed"
---
# Postmortem: 2026-12-05 - P3 hand run script refused

**Trigger:** Blocked stop
**Feature:** 0000737-driver-live-stops-and-resumes
**Date:** 2026-12-05

## Summary

P3 stopped when the write guard refused a scratch script for a hand run of the driver. The step waited almost three hours for a decision.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T04:24:39Z | The plan closed with no method for the P3 execution run | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `Complete: P1`, and `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/execution-plan.md` |
| 2026-12-05T05:36:01Z | The write guard refused the scratch script, and P3 stopped | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `Hook block:` and `Blocked:` lines |
| 2026-12-05T05:37:28Z | A review probe ran by Bash from a new folder under `/tmp` while the stop was open | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `Deviation:` line |
| 2026-12-05T08:29:12Z | The human accepted the committed suites and marked the hand run not-verifiable | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `Resolved:` line, and commit 2fe7049d |

First missed chance to catch it: the P1 plan, which can name how P3 runs each acceptance criterion.

## 5 whys

1. P3 stopped because the write guard refused a script for the hand run.
2. The script sat in the step temp folder, which is outside the Component Paths.
3. P3 had to invent a driving script at the time of the run.
4. The committed suites drive the driver with stubs, and no record said whether they count as the hand run.
5. No plan step names the P3 execution method, or where a driving script lives.

**Gap:** the plan phase does not name how P3 runs the software

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Accept the committed suites and mark the hand run not-verifiable | done | step 4 | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md` | the human decision in the `Resolved:` line | 2fe7049d |
| preventive | Name the P3 execution method in the plan, with any driving script under the Component Paths | filed | backlog | `plan/backlog/` | review at pickup | 0000796 |
| detective | none, because the write guard already stopped the run at the first refused write | none | none | none | none | none |
