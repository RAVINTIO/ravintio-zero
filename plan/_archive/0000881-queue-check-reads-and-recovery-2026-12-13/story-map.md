---
title: "Story Map - 0000881-queue-check-reads-and-recovery"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000881-queue-check-reads-and-recovery

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Wait for checks | List no check after the wait, find held runs, push one empty commit | US-001 | REQ-001 |
| Wait for checks | Read the run conclusion when a check stays pending | US-002 | REQ-002 |
| Report a stop | Name a billing failure and quote the GitHub message | US-003 | REQ-003 |
| Restart a step | Commit tracked changes before the tip merge | US-004 | REQ-004 |
| Rerun a held workflow | Call `gh run rerun` for a held run | none | gap: out of scope |

## Gaps

- Rerun a held workflow: GitHub refused the rerun in the source incident, so the brief puts it out of scope.
