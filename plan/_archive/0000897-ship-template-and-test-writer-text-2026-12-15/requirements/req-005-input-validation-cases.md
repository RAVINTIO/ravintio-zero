---
title: "Requirement: REQ-005 - Input validation cases"
summary: "The test writer covers each Input Validation line or says why no case can."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - Input validation cases

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000897-ship-template-and-test-writer-text
**Source:** US-005 (0000778)
**Priority:** must-have

## User Story

As a test writer, I cover each input validation line, so that no rule reaches green code untested.

## Functional Requirements

- The test writer adds one case for each `Input Validation` line.
- If no case can observe a line, the test file holds a comment that names it.

## Acceptance Criteria

- [ ] AC-1: Rule
  - Given the test writer skill
  - When a suite reads it
  - Then it asks for a case or a named note for each line

## Dependencies

- None.
