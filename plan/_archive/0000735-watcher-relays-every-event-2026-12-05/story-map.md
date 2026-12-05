---
title: "Story Map - 0000735-watcher-relays-every-event"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000735-watcher-relays-every-event

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Watch a run | Read a new event line anywhere in a step's log | US-001 | REQ-001 |
| Watch a run | Read a new event line after ship moves the log | US-001 | REQ-002 |

## Gaps

- Read an event from a step worktree that the driver already removed: gap: out of scope. The step writes `ready` only after CI passes on its last commit.
