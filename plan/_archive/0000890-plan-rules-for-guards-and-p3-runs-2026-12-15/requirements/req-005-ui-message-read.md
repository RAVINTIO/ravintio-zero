---
title: "Requirement: REQ-005 - UI message read"
summary: "A plan rule reads the code that draws a named UI message and lists that file."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-005 - UI message read

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000890-plan-rules-for-guards-and-p3-runs
**Source:** US-005 (backlog 0000821)
**Priority:** should-have

## User Story

As a plan author, I read the code that draws a named UI message. The branch-point reads table then lists that file.

## Functional Requirements
- `plan-ui-message-read` covers a requirement that names a message that a UI shows. The plan reads the code that draws it in the named screen state.
- The rule says another element can hide the message in that state.
- The rule lists that file in the `## Branch-point reads` table, with the unit that edits it.
- The rule sits in `references/plan-rules.md` under the heading `UI messages`.
- The plan `SKILL.md` Pack Index row names the new triggers and adds no line.

## Acceptance Criteria
- [ ] AC-1: UI message rule
  - Given the reference file in both trees
  - When `rule_text plan-ui-message-read` runs
  - Then the text holds `names a message`, `screen state`, `hide the message`, and `Branch-point reads`
- [ ] AC-2: Pack Index row
  - Given the plan `SKILL.md` in both trees
  - When the suite reads the row that names `references/plan-rules.md`
  - Then the row holds `P3 run`, `free text`, `working tree read`, and `UI message`
- [ ] AC-3: No new skill line
  - Given the plan `SKILL.md`
  - When `wc -l` counts it
  - Then the count is 213

## Dependencies
- REQ-001, REQ-002, and REQ-003 edit the same file.
