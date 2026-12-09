---
title: "Requirement: REQ-006 - scope of the check"
summary: "The check covers step sessions and Ready claims only."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - scope of the check

**Feature:** 0000749-hook-rejects-ready-without-file
**Source:** US-001
**Priority:** must-have

## User Story

As the human on the loop, I see a false `Ready:` reply rejected, so that each hand-off is real.

## Functional Requirements

- The hook leaves a session that is not a step session alone.
- The hook reads the transcript when the payload holds no reply.

## Acceptance Criteria

- [ ] AC-1: another session passes
  - Given `RAVINTIO_INITIATIVE_STEP` is unset and no ready file exists
  - When the reply holds a `Ready:` line
  - Then the hook prints no `block` decision
- [ ] AC-2: a mention passes
  - Given no ready file
  - When a `Blocked:` reply names `I-D Advance: Ready:` inside a sentence, with no PR number
  - Then the hook prints no `block` decision
- [ ] AC-3: the transcript claim blocks
  - Given a payload with a transcript path and no reply text
  - When the last transcript reply holds a `Ready:` line
  - Then the hook prints a `block` decision

## Dependencies

- REQ-001.
