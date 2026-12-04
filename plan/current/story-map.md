---
title: "Story Map - 0000643-langfuse-skill-evaluation"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000643-langfuse-skill-evaluation

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Install Langfuse | Follow the install guide | US-004 | REQ-006 |
| Install Langfuse | Set the keys in the environment | US-003 | REQ-004 |
| Run an evaluation | Name the skill, model, and ref | US-001 | REQ-002 |
| Run an evaluation | Send one trace per brief | US-001 | REQ-001 |
| Run an evaluation | Keep keys out of files and logs | US-003 | REQ-004 |
| Compare runs | Print two result sets side by side | US-002 | REQ-003 |
| Guard writes | Check a write after a subshell `cd` | US-005 | REQ-005 |
| Run an evaluation | Fix the late-reply test wait | none | gap: out of scope |
| Run an evaluation | Stop a step from rewording past a guard | none | gap: out of scope |

## Gaps

- Fix the late-reply test wait: the queue item files it as backlog entry 0000718 with no build.
- Stop a step from rewording past a guard: the queue item files it as backlog entry 0000719 with no build.
