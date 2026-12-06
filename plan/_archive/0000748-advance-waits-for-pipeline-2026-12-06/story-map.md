---
title: "Story Map - 0000748-advance-waits-for-pipeline"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000748-advance-waits-for-pipeline

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Wait for CI | Judge the pipeline run of the head | US-001 | REQ-001 |
| Wait for CI | Fail closed on a bad read | US-005 | REQ-002 |
| Wait for CI | Call the wait before a merge or `ready` | US-006 | REQ-003 |
| Merge the base | Renumber colliding ids | US-002 | REQ-004 |
| Merge the base | Follow the id and index rules | US-003 | REQ-005 |
| Raise the PR | Catch a renamed title | US-004 | REQ-006 |
| Raise the PR | Fail closed on a bad rename item | US-007 | REQ-007 |

## Gaps

- The merge queue and the driver wait: gap: out of scope.
