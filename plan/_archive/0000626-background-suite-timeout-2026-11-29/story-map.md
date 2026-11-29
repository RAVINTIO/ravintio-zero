---
title: "Story Map - 0000626-background-suite-timeout"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000626-background-suite-timeout

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Run the P0 baseline | Start the suite in the background with a `timeout` of 7200000 | US-001 | REQ-001 |
| Run the P3 clean clone | Start the suite in the background with the same `timeout` | US-002 | REQ-002 |
| Change the `timeout` of any other command | Edit other background commands | none | gap: out of scope |

## Gaps

- Change the `timeout` of any other command: the brief names two instructions, so the step is out of scope.
