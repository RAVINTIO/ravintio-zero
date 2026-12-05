---
title: "Requirement: REQ-001 - ordered late reply"
summary: "The late reply case writes the reply after the first hook read, with no fixed sleep."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - ordered late reply

**Feature:** 0000745-late-reply-test-marker
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I see the late reply case pass under load, so that the merge queue keeps running.

## Functional Requirements

- The late reply case of `test-0000320-req-004-final-reply-prefix.sh` holds no sleep and no background writer.
- A Node preload in the hook process appends the late reply after the first read of the transcript.
- The preload records each read of that transcript in a marker file.

## Acceptance Criteria

- [ ] AC-1: the reply arrives after the first read
  - Given a transcript with no final reply
  - When the preload appends the reply after the first hook read
  - Then the hook warns, logs the late reply, and the marker holds 2 reads
- [ ] AC-2: a missing reply ends within the bound
  - Given a transcript with no final reply
  - When the preload appends nothing
  - Then the hook exits 0 with no warning, and the marker holds 5 reads
- [ ] AC-3: the suite is stable under load
  - Given a parallel load on the machine
  - When the suite runs 20 times in a row
  - Then all 20 runs pass

## Dependencies

- None.
