---
title: "Story Map - 0000751-ci-runs-langfuse-client-tests"
summary: "The backbone of activities and steps, with the requirement that covers each step."
---
# Story Map - 0000751-ci-runs-langfuse-client-tests

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Check a pull request | Install the locked packages and run the client suite | US-001 | REQ-001 |
| Check a pull request | Fail the check if the real client tests cannot run | US-002 | REQ-002 |

## Gaps

- None. US-002 follows from US-001, because a skipped test gives no failed check.
