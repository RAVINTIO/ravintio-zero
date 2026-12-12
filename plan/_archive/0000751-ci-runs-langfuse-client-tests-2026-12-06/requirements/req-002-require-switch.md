---
title: "Requirement: REQ-002 - Require switch"
summary: "A switch makes the client suite fail rather than skip if the packages are absent."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Require switch

**Feature:** 0000751-ci-runs-langfuse-client-tests
**Source:** US-002
**Priority:** must-have

## User Story

As a pack maintainer, I get a failed check if the real client tests cannot run, so that a pass always means they ran.

## Functional Requirements
- With `RAVINTIO_REQUIRE_LANGFUSE=1` and no package folder, the client suite fails and names `npm ci`.
- With any other value, the suite keeps its `SKIP` line and its exit code.

## Acceptance Criteria
- [ ] AC-1: the switch fails a missing install
  - Given a copy of the scripts with no `node_modules`
  - When the suite runs with `RAVINTIO_REQUIRE_LANGFUSE=1`
  - Then it exits non-zero
  - And its output names `npm ci`
- [ ] AC-2: no switch keeps the skip
  - Given the same copy
  - When the suite runs with no switch
  - Then it prints the `SKIP` line and exits 0

## Dependencies
- None
