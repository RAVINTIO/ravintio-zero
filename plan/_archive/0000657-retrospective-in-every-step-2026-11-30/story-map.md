---
title: "Story Map - 0000657-retrospective-in-every-step"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000657-retrospective-in-every-step

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Ship a step | Ship writes the retrospective record | US-001 | REQ-001 |
| Deliver the initiative | Delivery lists each step with no record | US-002 | REQ-002 |
| Hand a step to the queue | Helper reads `ready` back before the reply | US-003 | REQ-003 |
| Hand a step to the queue | Ship and I-D Advance state the last action | US-003 | REQ-004 |

## Gaps

- A hook that rejects a `Ready:` reply with no `ready` file: gap: out of scope.
- The driver resume count for a session that ends on a `Resolved:` line: gap: out of scope.
