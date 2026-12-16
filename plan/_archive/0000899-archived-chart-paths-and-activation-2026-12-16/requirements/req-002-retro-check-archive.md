---
title: "Requirement: REQ-002 - Retrospective check reads the archive"
summary: "Retrospective check reads the archive."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Retrospective check reads the archive

**Feature:** 0000899-archived-chart-paths-and-activation
**Source:** US-002
**Priority:** must-have

## User Story

As a coordinator, I run the retrospective check after archive, so that it lists the steps.

## Functional Requirements
- With no `--initiative` flag and no active chart, the script reads the newest delivered archived chart.
- Delivery step 2 in the roadmap standards names the `--initiative` flag.

## Acceptance Criteria
- [ ] AC-1: archived only
  - Given only archived charts, two of them delivered
  - When the script runs with no flag
  - Then it lists the steps of the newest delivered chart
- [ ] AC-2: no chart at all
  - Given no active chart and no delivered archive
  - When the script runs
  - Then it prints the missing file line and exits 2

## Dependencies
- None
