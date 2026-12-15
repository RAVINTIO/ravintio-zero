---
title: "Requirement: REQ-004 - Numeric bounds"
summary: "A numeric input gets a lower and an upper bound and a case past each."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Numeric bounds

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000897-ship-template-and-test-writer-text
**Source:** US-004 (0000874)
**Priority:** should-have

## User Story

As a plan agent, I state both bounds for a number or time, so that a huge value gets a test.

## Functional Requirements

- The `## Input Validation` section of the requirement template asks for both bounds.
- The section applies to a requirement that takes a number or time.
- The test writer covers one value past each bound.

## Acceptance Criteria

- [ ] AC-1: Template bounds
  - Given the requirement template
  - When a suite reads `## Input Validation`
  - Then one line asks for a lower and an upper bound, and the condition names a number or time
- [ ] AC-2: Writer cases
  - Given the test writer skill
  - When a suite reads it
  - Then it asks for one case past each bound

## Dependencies

- None.
