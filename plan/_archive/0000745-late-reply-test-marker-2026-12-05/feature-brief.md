---
title: "Feature Brief - The late-reply test waits on a marker"
summary: "The late reply test case orders the write after the first hook read, with no fixed sleep."
status: "approved"
version: "0.1.0"
---
# Feature Brief - The late-reply test waits on a marker

**Feature ID:** 0000745-late-reply-test-marker

## Business Goal

The late reply case of `test-0000320-req-004-final-reply-prefix.sh` sleeps 0.12 seconds. It failed in CI under load, which stopped the merge queue on PR #292 for about two hours.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Ordered late reply | As the human on the loop, I see the late reply case pass under load, so that a slow CI machine does not stop the merge queue | should-have | 1 |

## Scope Boundaries

### In Scope

- The late reply case of the suite, in both test trees

### Out of Scope

- A change to `check-reply-prefix.mjs`, its reread count, or its wait
- Other suites that use a fixed sleep

### Deferred

- Nothing deferred

## Acceptance Criteria

- [ ] The late reply case writes the reply only after the first transcript read of the hook, with no fixed sleep.
- [ ] A marker file proves that the write followed a read, and the case fails without the marker.
- [ ] With the late reply removed, the hook run ends within its reread bound and the late reply assertions fail.
- [ ] The suite passes 20 runs in a row under a parallel load.
- [ ] The installed copy of the pack matches the source, and the full suite passes in CI.

## Source entries

- 0000718, The late-reply test waits on a marker, not a fixed sleep
