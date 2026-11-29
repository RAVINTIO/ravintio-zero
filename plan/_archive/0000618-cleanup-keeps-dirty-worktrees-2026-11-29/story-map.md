---
title: "Story Map - 0000618-cleanup-keeps-dirty-worktrees"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000618-cleanup-keeps-dirty-worktrees

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Clean up after delivery | Check a step worktree for uncommitted files | US-001 | REQ-001 |
| Clean up after delivery | Check a step worktree for unpushed commits | US-001 | REQ-002 |
| Clean up after delivery | Remove a clean, pushed worktree without `--force` | US-001 | REQ-002 |
| Clean up after delivery | Report each kept worktree | US-001 | REQ-001 |
| Check the change | Prove each path with a fixture worktree | US-001 | REQ-001, REQ-002 |

## Gaps

None.
