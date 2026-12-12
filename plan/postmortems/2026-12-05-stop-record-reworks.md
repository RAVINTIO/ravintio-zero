---
title: "Postmortem: 2026-12-05 - Stop record reworks"
summary: "Review found faults in both requirements after their suites passed, and one living document edit failed a suite."
status: "closed"
---
# Postmortem: 2026-12-05 - Stop record reworks

**Trigger:** P2 self-correction
**Feature:** 0000737-driver-live-stops-and-resumes
**Date:** 2026-12-05

## Summary

Review found faults in both requirements after their suites passed. A living document edit also failed one suite. No fault reached the initiative branch.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T04:54:29Z | The first requirement reached green | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `GREEN: req-001` |
| 2026-12-05T04:56:45Z | Review found that a restart queues a ready step with a live record | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `Rework: REQ-001` line |
| 2026-12-05T05:07:32Z | The second requirement reached green | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `GREEN: req-002` |
| 2026-12-05T05:22:01Z | Review found that the summary table hid a final resolve line, and suite 0000646 failed on a step line | `plan/_archive/0000737-driver-live-stops-and-resumes-2026-12-06/build-log.md`, `Rework: REQ-002` and `Rework: living-docs` lines |

First missed chance to catch it: the first failing suites, which can hold a restart case and a real build log.

## 5 whys

1. Review found faults after the suites passed.
2. The suites had no restart case with a ready step, and no fixture with the summary table.
3. The fixtures were shorter than a real build log.
4. The requirements described the rule for a running session, and not for each path and record shape.
5. No test impact cause asks for real record shapes, or for each path into a changed decision.

**Gap:** the test impact causes do not ask for real record fixtures or restart paths

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Check the record before a ready step queues, and skip the summary table in added lines | done | step 4 | `src/ravintio-zero/scripts/` | the two suites of feature 0000737 | 36ae7996, 05ff1261 |
| preventive | Add test impact causes for real record fixtures and for each path into a changed decision | filed | backlog | `plan/backlog/` | review at pickup | 0000797 |
| detective | none, because the P2 review and suite 0000646 found each fault before ship | none | none | none | none | none |
