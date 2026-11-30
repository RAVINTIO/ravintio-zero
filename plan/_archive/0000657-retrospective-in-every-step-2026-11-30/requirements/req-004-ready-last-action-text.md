---
title: "Requirement: REQ-004 - Ship and I-D Advance text for ready"
summary: "Ship and I-D Advance state that ready is the last action and that a failed read-back means Blocked."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - Ship and I-D Advance text for ready

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000657-retrospective-in-every-step
**Source:** US-003
**Priority:** must-have

## User Story

As a maintainer, I want a step to read `ready` back before it replies `Ready:`, so that a missing file never stops the driver.

## Functional Requirements
- Rule `rm-ship-initiative-ready` says `ready` is the last action of the step.
- The same rule says a failed read-back means `Blocked:`, never `Ready:`.
- The I-D Advance section of `roadmap-standards.md` states both points.
- Both pack trees carry the text.

## Acceptance Criteria
- [ ] AC-1: Ship text
  - Given the ship skill
  - When a reader looks up rule `rm-ship-initiative-ready`
  - Then it names the last action and the `Blocked:` stop on a failed read-back
- [ ] AC-2: Standards text
  - Given `roadmap-standards.md`
  - When a reader looks up I-D Advance
  - Then it states the same two points and keeps `I-D Advance: Ready: PR #{n}`

## Dependencies
- REQ-003
