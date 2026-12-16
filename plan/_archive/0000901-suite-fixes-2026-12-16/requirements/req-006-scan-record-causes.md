---
title: "Requirement: REQ-006 - scan-record-causes"
summary: "Requirement REQ-006 of 0000901-suite-fixes."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - scan-record-causes

**Feature:** 0000901-suite-fixes
**Source:** US-006
**Priority:** should-have

## User Story

As a planner, I read the test impact scan, so that fixtures match real records and restart paths.

## Functional Requirements

- The change meets each criterion below in both pack trees.

## Acceptance Criteria

- [ ] AC-1: template fixture
  - Given the scan reference
  - When a planner reads it
  - Then it asks for a fixture made from the real template for a record reader
- [ ] AC-2: each path
  - Given the scan reference
  - When a planner reads it
  - Then it asks for one case for each path to a changed decision, including a restart
- [ ] AC-3: no new line
  - Given the scan with both sentences
  - When the cap suites count its lines
  - Then the count stays at 25 or fewer

## Dependencies

- none
