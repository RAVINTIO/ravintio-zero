---
title: "Requirement: REQ-001 - driver environment cause"
summary: "The scan names suites that diff the driver's child environment."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - driver environment cause

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000741-new-plan-scan-causes
**Source:** US-001
**Priority:** must-have

## User Story

As a pack maintainer, I want the scan to list suites that diff the driver's child environment, so that CI finds no late failure.

## Functional Requirements

- `test-impact-causes.md` holds a `Driver environment` cause with the anchor `piv-cause-driver-environment`.

## Acceptance Criteria

- [ ] AC-1: the cause names its trigger and suite
  - Given the cause list in either pack tree
  - When a reader reads the rule `piv-cause-driver-environment`
  - Then it names a variable added to or removed from the driver's child environment
  - And it names `test-0000151-req-013-roadmap-telemetry-labels.sh`

## Dependencies

- none
