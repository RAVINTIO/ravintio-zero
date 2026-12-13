---
title: "Requirement: REQ-003 - The plan bypass rule lists the write routes"
summary: "The plan-guard-bypass-separators rule names the heredoc, tee, and redirect forms for a gate-write change."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - The plan bypass rule lists the write routes

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000885-refused-writes-and-strict-mode
**Source:** US-003
**Priority:** should-have

## User Story

As a planner, I list the heredoc, `tee`, and redirect forms for a `gate-write` change, so that each form gets a criterion. (0000803)

## Functional Requirements
- `plan-rules.md` rule `plan-guard-bypass-separators` keeps its current forms.
- The rule adds a sentence for a change to `gate-write`. It lists a heredoc into a file, `tee`, and a redirect into a temp folder as forms.
- The rule keeps its anchor and stays one rule.

## Acceptance Criteria
- [ ] AC-1: The rule names the new forms
  - Given `plan-rules.md`
  - When a suite reads the rule `plan-guard-bypass-separators`
  - Then the text names "heredoc", "`tee`", and "redirect into a temp folder"
- [ ] AC-2: The rule keeps its old forms
  - Given the same rule
  - When a suite reads it
  - Then the text still names parentheses, `case` patterns, redirects, and brace groups

## Dependencies
- REQ-002 (the same route names).
