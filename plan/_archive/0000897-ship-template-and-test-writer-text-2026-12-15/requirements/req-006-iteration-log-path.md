---
title: "Requirement: REQ-006 - Iteration log path"
summary: "The iteration log has its own file name, apart from the PR changelog."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-006 - Iteration log path

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000897-ship-template-and-test-writer-text
**Source:** US-006 (0000781)
**Priority:** should-have

## User Story

As a reviewer, I keep the iteration log after ship, so that both records survive.

## Functional Requirements

- The implement rule and the iteration log guide name `plan/changelog/{feature-id}-{date}-iteration.md`.
- The ship changelog keeps its path.

## Acceptance Criteria

- [ ] AC-1: Distinct paths
  - Given the implement rule and the ship rule
  - When a suite compares the two paths
  - Then they differ, and the suite fails if they match
- [ ] AC-2: Guide agrees
  - Given the iteration log guide
  - When a suite reads it
  - Then it names the same path as the implement rule

## Dependencies

- None.
