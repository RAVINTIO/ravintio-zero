---
title: "Requirement: REQ-002 - Enclosing rule grep"
summary: "The anchor edit cause greps for suites that read the rule around a new anchor."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Enclosing rule grep

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000887-plan-scan-causes-for-anchors-and-living-docs
**Source:** US-002 (backlog 0000849)
**Priority:** must-have

## User Story

As a plan author, I grep for suites that read the enclosing rule, so that I see failures early.

## Functional Requirements
- `piv-cause-anchor-edit` says what to do if a new anchor sits inside the text of an anchored rule.
- The action is a grep of `ravintio-zero/tests/` for `assert_rule {enclosing id}`, and a list of each match.

## Acceptance Criteria
- [ ] AC-1: Enclosing rule grep
  - Given the reference file in both trees
  - When `rule_text piv-cause-anchor-edit` runs
  - Then the text holds `inside the text` and `assert_rule {enclosing id}`
- [ ] AC-2: Listing instruction
  - Given the same bullet
  - When a plan author reads it
  - Then the text tells the author to list each match

## Dependencies
- REQ-001 edits the same bullet.
