---
title: "Requirement: REQ-004 - A plan records the free lines under the cap"
summary: "The plan skill points to a rule that records the free lines when a unit edits a skill."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-004 - A plan records the free lines under the cap

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000877-skill-line-cap-leaves-headroom
**Source:** US-002
**Priority:** must-have

## User Story

As a pack maintainer, I get the free lines recorded in the plan for a skill edit, so that parallel steps see the headroom. (0000787)

## Functional Requirements
- `references/plan-rules.md` holds a rule `plan-skill-free-lines` under a new heading.
- The rule says to count the lines of `skills/*/SKILL.md`. It says to write `Free lines under the cap: {n} of 1720` under `## Test impact`. It says to move rule text to a reference file when a unit adds lines past the cap.
- The Pack Index row for `plan-rules.md` names a unit that edits a skill.
- `ravintio-plan/SKILL.md` gains no line.

## Acceptance Criteria
- [ ] AC-1: The rule holds its key terms
  - Given the anchor `plan-skill-free-lines`
  - When `rule_text` reads it
  - Then it holds `1720`, `Free lines under the cap`, and `Test impact`
- [ ] AC-2: The Pack Index names the trigger
  - Given `ravintio-plan/SKILL.md`
  - When a test reads the Pack Index row for `references/plan-rules.md`
  - Then the row names a unit that edits a skill, and the file holds no more lines than at the base commit

## Dependencies
- None.
