---
title: "Story Map - 0000622-restart-refreshes-stale-worktree"
summary: "The backbone of activities and steps, with the requirement that covers each step."
status: "active"
version: "0.1.0"
---
# Story Map - 0000622-restart-refreshes-stale-worktree

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Restart a step | Reuse the worktree of the stopped step | US-001 | REQ-001 |
| Restart a step | Move the worktree head to the initiative ref | US-001 | REQ-001 |
| Finish a step | Find the PR of a step that wrote no `ready` file | US-002 | REQ-002 |
| Finish a step | Check the PR is green, archived, and into the initiative branch | US-002 | REQ-002 |
| Finish a step | Write `ready` and queue the PR | US-002 | REQ-002 |
| Watch a run | Read the build log of the running step | US-003 | REQ-003 |
| Watch a run | Print `no build log yet` when the step has none | US-003 | REQ-003 |

## Gaps

None.
