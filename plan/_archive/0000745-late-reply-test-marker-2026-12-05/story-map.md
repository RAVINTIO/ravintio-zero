---
title: "Story Map - 0000745-late-reply-test-marker"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000745-late-reply-test-marker

> Each row is one step under an activity. The Requirement cell names a requirement or a gap.

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Run the suite under load | Order the late reply after the first hook read | US-001 | REQ-001 |
| Run the suite under load | Fail within a bound when no reply arrives | US-001 | REQ-001 |
| Change the hook | Change the reread count or wait | none | gap: out of scope |

## Gaps

- A hook change is out of scope, because the failure sits in the test fixture.
