---
title: "Story Map - 0000616-queue-resolves-living-docs"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000616-queue-resolves-living-docs

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Merge a parallel step | The queue merges the base into the PR branch | US-001 | REQ-001 |
| Merge a parallel step | The queue resolves a conflict in the registry or the graph | US-001 | REQ-001 |
| Merge a parallel step | The queue resolves a conflict in a component doc | US-001 | REQ-002 |
| Merge a parallel step | The queue stops on any other hunk | US-001 | REQ-001 |
| Merge a parallel step | The queue renumbers a clashing ADR id | none | gap: out of scope |

## Gaps

- The queue renumbers a clashing ADR id. It already does so (0000485), so this step changes nothing there.
