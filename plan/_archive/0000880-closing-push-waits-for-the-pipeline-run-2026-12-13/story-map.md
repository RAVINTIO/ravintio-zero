---
title: "Story Map - 0000880-closing-push-waits-for-the-pipeline-run"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000880-closing-push-waits-for-the-pipeline-run

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Close a step PR | Refresh the base before the closing push | US-001 | REQ-001 |
| Close a step PR | Wait for the closing run and read a conflict | US-002 | REQ-002 |
| Merge a step PR | The queue waits for the pipeline run | US-003 | REQ-003 |
| Resume a step | The driver queues a PR after the pipeline run | US-003 | REQ-004 |
| Close a step PR | Push after a failed check | none | gap: out of scope |

## Gaps

- Push after a failed check: item 7 keeps "push nothing", so the step stays out of scope here.
