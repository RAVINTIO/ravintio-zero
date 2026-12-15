---
title: "Story Map - 0000890-plan-rules-for-guards-and-p3-runs"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000890-plan-rules-for-guards-and-p3-runs

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Plan the P3 run | Name the P3 run method for a criterion that needs a driving script | US-001 | REQ-001 |
| Plan a guard change | List the text forms of a guard that matches free text | US-002 | REQ-002 |
| Plan a guard change | List where the guard reads each input | US-003 | REQ-003 |
| Plan the Test impact scan | Grep the tests for each name that a workflow edit adds | US-004 | REQ-004 |
| Plan the branch-point reads | Read the code that draws a named UI message | US-005 | REQ-005 |
| Plan the living docs unit | Edit the doc that the plan skill glob triggers | none | gap: out of scope |

## Gaps

- Living docs unit: the `update_when` glob for the plan skill triggers `docs/how-zero-works.md`. The execution plan covers it in unit U2 under the standing living docs rule, so the doc needs no story. gap: out of scope.
