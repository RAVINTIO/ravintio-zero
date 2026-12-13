---
title: "Story Map - 0000883-ids-stay-unique-during-a-run"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000883-ids-stay-unique-during-a-run

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Reserve an id | Read the counters of the other worktrees | US-001 | REQ-001 |
| File an entry | Refuse a slug that an open entry holds | US-002 | REQ-002 |
| Read the initiative branch | Share the branch and counter read | US-003 | REQ-003 |
| Renumber entries | Reread, preview, and report ids | US-004 | REQ-004 |
| Renumber entries | Fetch and print safely | US-004 | REQ-005 |
| Merge a step | Renumber collisions safely | US-005 | REQ-006 |
| Wait for the pipeline | Read the workflow file and poll safely | US-005 | REQ-007 |
| Check the queue | Reject a flag as the base | US-005 | REQ-008 |

## Gaps

- Findings S-007 to S-009 of 0000739: gap: out of scope. The report rates them informational.
