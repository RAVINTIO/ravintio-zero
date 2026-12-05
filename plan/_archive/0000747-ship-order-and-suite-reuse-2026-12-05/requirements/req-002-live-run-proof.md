---
title: "Requirement: REQ-002 - Live-run proof"
summary: "A live-run stop names the output that proves the work."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Live-run proof

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000747-ship-order-and-suite-reuse
**Source:** US-002
**Priority:** should-have

## User Story

As a human at a live-run stop, I see the proof output, so that an exit code never passes alone.

## Functional Requirements

- The validate skill holds the rule `p3-live-run-output`.
- Each live-run stop names one output of the work under test.
- P3 reads that output before it logs the stop as passed.

## Acceptance Criteria

- [ ] AC-1: the stop names and reads a proof output
  - Given the validate skill in either pack tree
  - When a reader reads the rule `p3-live-run-output`
  - Then it requires one named output of the work under test
  - And it says that an exit code is not that output
  - And it requires a read of the output before the stop passes

## Dependencies

- none
