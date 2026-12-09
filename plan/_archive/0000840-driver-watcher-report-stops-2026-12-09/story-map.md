---
title: "Story Map - 0000840-driver-watcher-report-stops"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000840-driver-watcher-report-stops

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Read status | Show a stopped step as stopped | US-001 | REQ-001 |
| Read status | Show the recorded stop | US-001 | REQ-002 |
| Watch a step | Quote the last event | US-002 | REQ-003 |
| Watch a step | Flag a running suite | US-002 | REQ-004 |
| Watch a step | Relay a stop that has no build log | US-003 | REQ-005 |
| Wait for CI | Leave the wait on a conflict | US-004 | REQ-006 |
| Keep a stop | Survive a failed save and a large log | US-005 | REQ-007 |
| Keep a stop | Count resumes and bind a record | US-005 | REQ-008 |
| Run suites | Limit suites at once | US-006 | REQ-009 |
| Merge steps | Resolve both-side doc edits | US-007 | REQ-010, REQ-011 |
| Merge steps | Match exact paths and keep the list empty | US-007 | REQ-012, REQ-013 |

## Gaps

None.
