---
title: "Story Map - 0000655-route-approval-to-stopped-step"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000655-route-approval-to-stopped-step

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Approve a stop | The human approves a stopped step | US-001 | REQ-001 |
| Deliver the approval | The coordinator commits the approval on the step branch | US-001 | REQ-001 |
| Deliver the approval | The coordinator never leaves the approval uncommitted | US-002 | REQ-002 |
| Restart the step | The driver restarts the step and the step reads the committed record | US-001 | REQ-001 |
| Restart the step | A failed commit stops the restart | none | gap: added as US-001 |

## Gaps

- A failed commit stops the restart: the brief implies it in the error path, so REQ-001 covers it.
