---
title: "Requirement: REQ-004 - one-scan-cap"
summary: "Requirement REQ-004 of 0000901-suite-fixes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - one-scan-cap

**Feature:** 0000901-suite-fixes
**Source:** US-004
**Priority:** should-have

## User Story

As a maintainer, I change the scan cap in one place, so that one edit is enough.

## Functional Requirements

- The change meets each criterion below in both pack trees.

## Acceptance Criteria

- [ ] AC-1: one helper
  - Given the scan cap suites
  - When the guard suite searches them
  - Then each reads `SCAN_LINE_CAP` from `helpers/assert.sh`
- [ ] AC-2: literal cap fails
  - Given a suite line that compares `$LINES` with a number
  - When the guard search runs
  - Then it names that file

## Dependencies

- none
