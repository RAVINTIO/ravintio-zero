---
title: "Requirement: REQ-007 - bad rename item"
summary: "A rename item that cannot be compared never passes the check."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-007 - bad rename item

**Feature:** 0000748-advance-waits-for-pipeline
**Source:** US-007
**Priority:** must-have

## User Story

As a coordinator, I get a failure for a rename item that cannot be compared, so that a typing slip never passes.

## Functional Requirements

- The title rule is a fail-closed check. It parses no command, so no command tokenizer form reaches it.

## Acceptance Criteria

- [ ] AC-1: an empty or repeated line blocks
  - Given an item with an empty `**Chart title:**` line, or two such lines
  - When `check` runs
  - Then it prints the `Blocked:` line and exits 1
- [ ] AC-2: a list marker does not hide the line
  - Given the line written as a list item, such as `- **Chart title:** X`
  - When `check` runs
  - Then it compares `X` as for a plain line
- [ ] AC-3: an unreadable chart is an error
  - Given a rename item and no readable chart row on the base ref
  - When `check` runs
  - Then it exits 2 and names the reason

## Dependencies

- REQ-006
