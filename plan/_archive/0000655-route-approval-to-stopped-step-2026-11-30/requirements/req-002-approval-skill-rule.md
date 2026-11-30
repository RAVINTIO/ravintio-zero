---
title: "Requirement: REQ-002 - Approval rule in the initiative skill"
summary: "The initiative skill forbids an uncommitted approval in a step worktree."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Approval rule in the initiative skill

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000655-route-approval-to-stopped-step
**Source:** US-002
**Priority:** must-have

## User Story

As a coordinator, I read one rule in the initiative skill, so that I never leave an approval uncommitted in a step worktree.

## Functional Requirements
- The `rm-ini-stops` rule of the initiative skill tells the coordinator to commit an approval on the step's `feat/` branch before the restart.
- The rule forbids an approval that stays uncommitted in a step worktree.
- The skill stays under 120 lines.

## Acceptance Criteria
- [ ] AC-1: Skill rule
  - Given the initiative skill in either pack tree
  - When a reader looks up rule `rm-ini-stops`
  - Then the rule names the commit on the `feat/` branch and forbids an uncommitted approval
- [ ] AC-2: Size cap
  - Given the edited skill
  - When the suite counts its lines
  - Then the count is below 120

## Dependencies
- REQ-001 defines the route that the skill rule cites.
