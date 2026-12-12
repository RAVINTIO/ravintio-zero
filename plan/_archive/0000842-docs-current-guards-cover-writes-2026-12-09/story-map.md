---
title: "Story Map - 0000842-docs-current-guards-cover-writes"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000842-docs-current-guards-cover-writes

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Keep docs current | The merge queue writes the feature id and date | US-001 | REQ-001 |
| Keep docs current | A change to a component names the registry | US-002 | REQ-002 |
| Keep docs current | A change to a component or hook names the graph | US-002 | REQ-003 |
| Keep docs current | The docs check limits paragraph length | US-003 | REQ-004 |
| Keep docs current | The docs check flags history words | US-003 | REQ-005 |
| Keep docs current | The overview reads as the current state | US-003 | REQ-006 |
| Deliver an initiative | Delivery runs the docs check | US-004 | REQ-007 |
| Ship a step | Ship checks the archive commit | US-005 | REQ-008 |
| Ship a step | A step stages literal paths | US-006 | REQ-009 |
| Build a unit | A docs unit logs RED after a failing check | US-007 | REQ-010 |
| Guard step writes | A Write or Edit outside the worktree is refused | US-008 | REQ-011 |
| Guard step writes | A shell redirect outside the worktree is refused | US-008 | REQ-012 |
| Guard step writes | A case, brace group, or heredoc write is refused | US-008 | REQ-013 |
| Guard step writes | A tee, sed -i, or append write is refused | US-008 | REQ-014 |
| Guard step writes | A worktree or scratch write still passes | US-008 | REQ-015 |
| Guard step writes | A human session is unchanged | US-008 | REQ-016 |

## Gaps

- None. Each step maps to a story.
