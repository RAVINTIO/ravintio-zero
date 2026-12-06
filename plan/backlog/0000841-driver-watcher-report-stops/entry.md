---
title: "Backlog Entry: 0000841 - Driver and watcher report every stop and suite"
summary: "Step 21 of initiative 0000733 groups the driver, watcher, and status gaps that the run exposed."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000841 - Driver and watcher report every stop and suite

**Source feature:** 0000840-driver-watcher-report-stops
**Source phase:** I-C Run
**Deferral source:** add-step helper
**Date filed:** 2026-12-06

---

## Problem

The run of initiative 0000733 showed that the coordinator cannot rely on the watcher and the status script alone. Each entry below names one gap.

| Entry | Gap |
|-------|-----|
| 0000825 | The heartbeat quotes an unfilled summary row, not the last event. |
| 0000826 | The heartbeat cannot tell a running suite from a step that has stopped responding. |
| 0000824 | The status script lists a stopped step as running. |
| 0000794 | The status view does not show a recorded stop. |
| 0000837 | A human stop asked before the build log never reaches the driver. |
| 0000838 | The pipeline wait sits out its full limit on a conflicting PR. |
| 0000818 | Four full suites at once compete for one machine. |
| 0000823 | Conflicts in docs that every step edits stop the step. |
| 0000798 | The step 4 security review left findings open on the stop record. |

## Wanted outcome

Each entry's wanted outcome holds. Entry 0000823 widens a guard, so the chart plans a human stop before any file joins the shared file list.

## Tests

Each entry names its own suites.
