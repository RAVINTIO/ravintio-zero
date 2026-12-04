---
title: "Requirement: REQ-002 - P3 clean-clone timeout"
summary: "The P3 clean-clone rule names a background timeout of 7200000."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - P3 clean-clone timeout

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000626-background-suite-timeout
**Source:** US-002
**Priority:** must-have

## User Story

As a maintainer, I want the P3 rule to name the same `timeout`, so that the clean-clone run lasts past 10 minutes.

## Functional Requirements
- The `p3-clean-clone` rule in `ravintio-validate-and-accept/SKILL.md` names a background `timeout` of 7200000 for the clean-clone run.
- Both trees hold the same text.
- The `OS gap:` sentence stays unchanged.

## Acceptance Criteria
- [ ] AC-1: Timeout named
  - Given the validate skill in either tree
  - When a reader looks up rule `p3-clean-clone`
  - Then it names a background `timeout` of 7200000
- [ ] AC-2: OS gap text kept
  - Given the same rule
  - When a reader looks for the `OS gap:` sentence
  - Then it is still there

## Dependencies
- None
