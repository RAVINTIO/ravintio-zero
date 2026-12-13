---
title: "Requirement: REQ-003 - The skill total leaves headroom under the cap"
summary: "The skill files total 1600 lines or fewer and the cap stays at 1720."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - The skill total leaves headroom under the cap

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000877-skill-line-cap-leaves-headroom
**Source:** US-001
**Priority:** must-have

## User Story

As a pack maintainer, I move rule text into `references/` files, so that the skills fit well under the cap. (0000787)

## Functional Requirements
- The total of `skills/*/SKILL.md` is 1600 lines or fewer in both trees.
- Both existing cap suites keep the number 1720.
- A new suite pins the 1600-line headroom line and the 1720 cap together.

## Acceptance Criteria
- [ ] AC-1: The total leaves 120 lines
  - Given the pack skill folder
  - When the suite counts the lines of every `SKILL.md`
  - Then the total is at most 1600
- [ ] AC-2: The cap stays
  - Given the two existing cap suites
  - When a test reads their limit
  - Then each still holds 1720

## Dependencies
- REQ-001 and REQ-002.
