---
title: "Story Map - 0000739-status-warns-uncommitted-entries"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000739-status-warns-uncommitted-entries

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Watch a run | Run the status script and read each warning | US-001 | REQ-001 |
| Deliver | Preview the renumber plan | US-002 | REQ-002 |
| Deliver | Apply the renumbering | US-002 | REQ-002 |
| Deliver | Commit the renumbered entries | none | gap: out of scope |

## Gaps

- Commit the renumbered entries: the coordinator lands them with a coordinator PR, which the pack already describes.
