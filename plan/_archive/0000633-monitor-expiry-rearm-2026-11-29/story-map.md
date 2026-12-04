---
title: "Story Map - 0000633-monitor-expiry-rearm"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000633-monitor-expiry-rearm

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Wait for the baseline suite | Run the suite as the background command and wait for its exit | US-001 | REQ-001 |
| Wait for the baseline suite | Re-arm an expired Monitor on the same end marker | US-001 | REQ-001 |
| Wait for the P3 suite | Read the same wait form in the validate skill | US-001 | REQ-001 |
| Change the Monitor tool | Remove the 10-minute expiry | none | gap: out of scope |

## Gaps

- Change the Monitor tool: the brief asks for a text rule, so the step is out of scope.
