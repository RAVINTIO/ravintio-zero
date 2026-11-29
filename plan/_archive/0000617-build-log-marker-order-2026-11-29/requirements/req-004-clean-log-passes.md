---
title: "Requirement: REQ-004 - Clean log passes"
summary: "build-log-check.mjs reports no new finding on the archived log of a clean step."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Clean log passes

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000617-build-log-marker-order
**Source:** US-004
**Priority:** must-have

## User Story

As the ship gate, I pass a log with ordered markers, so that a clean step ships with no false finding.

## Functional Requirements
- The three new checks add no finding to a log whose markers are in order.
- The test copies one archived log of a clean step to a folder outside git and runs the check on it.
- The test names the three new check messages and asserts that none appears.

## Acceptance Criteria
- [ ] AC-1: An archived clean log has no new finding
  - Given the archived build log of step 0000583
  - When the check runs on a copy outside git
  - Then the output holds no batch, backdate, or early-complete finding

## Dependencies
- REQ-001, REQ-002, and REQ-003
