---
title: "Story Map - 0000615-queue-refuses-unarchived-plan"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000615-queue-refuses-unarchived-plan

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Check the PR head | List the head tree before the merge | US-001 | REQ-001 |
| Check the PR head | Stop when the head holds `plan/current/` | US-001 | REQ-001 |
| Check the PR head | Stop when the head has no archived build report | US-002 | REQ-002 |
| Merge the PR | Merge a head that passes both checks | US-002 | REQ-003 |
| Report the stop | Print the `Blocked:` line and change nothing | US-001 | REQ-001 |
| Archive the run | Move `plan/current/` into the archive | none | gap: out of scope |

## Gaps

- Archive the run: ship owns the archive step, and the brief lists it as out of scope.
