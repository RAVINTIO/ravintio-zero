---
title: "Requirement: REQ-003 - Missing anchors"
summary: "Each rule that a step describes carries an anchor."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Missing anchors

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000753-trace-process-reference
**Source:** US-003
**Priority:** must-have

## User Story

As a maintainer, I anchor each rule that a step describes, so that no step lacks a source.

## Functional Requirements
- A rule that supports a step and has no anchor gets one, in both trees.
- A step that no rule supports leaves the doc, and the trace drops its row.

## Acceptance Criteria
- [ ] AC-1: No step lacks an anchor
  - Given the 59 doc steps
  - When `check` runs on the real doc
  - Then it prints no failure
- [ ] AC-2: The trees match
  - Given an anchor added to `src/ravintio-zero/`
  - When `sync-installed.mjs --check` runs
  - Then it reports no difference

## Dependencies
- None.
