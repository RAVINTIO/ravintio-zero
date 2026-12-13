---
title: "Story Map - 0000878-stop-lines-and-the-step-lifecycle"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000878-stop-lines-and-the-step-lifecycle

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Clear a stop | Read a timed and prefixed `Resolved:` line | US-001 | REQ-001 |
| End a session | Stop a session at its `result` event | US-002 | REQ-002 |
| End a session | Show a session that wrote its result and has not exited | US-003 | REQ-003 |
| End a session | Wait on a detached suite with a limit | US-004 | REQ-004 |
| Watch a run | Relay each phase event once | US-005 | REQ-005 |
| Watch a run | Name a suite that runs in the step worktree | US-006 | REQ-006 |

## Gaps

- The console server reads status through `collect`, so it gains the ended-session set with no step of its own: gap: out of scope.
