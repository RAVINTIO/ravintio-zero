---
title: "Requirement: REQ-002 - Permission exclusions and contained process"
summary: "Two plan rules ask for exclusion criteria on a permission by reference and abuse cases for a contained process."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Permission exclusions and contained process

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000889-plan-rules-for-inputs-and-permissions
**Source:** US-002 and US-003 (backlog 0000765 and 0000770)
**Priority:** must-have

## User Story

As a plan author, I read the text that a permission points to. I also list what a contained process leaves behind. P3 then finds no late abuse case.

## Functional Requirements
- `plan-permission-exclusions` says a requirement that permits an action by reference to other text makes the plan read that text. The plan writes one acceptance criterion for each action the permission must exclude.
- `plan-contained-process-cases` says a unit that contains or sandboxes another process lists what that process can leave behind and what the parent hands it. Each case gets one acceptance criterion.
- Both rules sit under the heading `Permissions and contained processes`.

## Acceptance Criteria
- [ ] AC-1: Permission exclusions rule
  - Given the reference file in both trees
  - When `rule_text plan-permission-exclusions` runs
  - Then the text holds `by reference`, `reads that text`, `must exclude`, and `one acceptance criterion for each`
- [ ] AC-2: Contained process rule
  - Given the reference file in both trees
  - When `rule_text plan-contained-process-cases` runs
  - Then the text holds `contains or sandboxes`, `leave behind`, `hands it`, and `one acceptance criterion for each case`
- [ ] AC-3: Guard rules keep their text
  - Given the edited reference file
  - When `rule_text plan-guard-bypass-list` runs
  - Then the text matches the base and `test-0000742-req-001-003-plan-rules.sh` passes

## Dependencies
- REQ-001 and REQ-003 edit the same file.
