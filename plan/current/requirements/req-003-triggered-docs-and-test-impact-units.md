---
title: "Requirement: REQ-003 - Triggered docs and Test impact units"
summary: "Two plan rules list each doc that a manifest glob triggers and give each Test impact edit to a unit."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Triggered docs and Test impact units

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000889-plan-rules-for-inputs-and-permissions
**Source:** US-005 and US-006 (backlog 0000774 and 0000786)
**Priority:** must-have

## User Story

As a plan author, I match unit files to `update_when` globs. I also give each Test impact edit to a unit. Ship then finds no doc or edit without an owner.

## Functional Requirements
- `plan-living-docs-triggers` says the plan matches the files of each unit against the `update_when` globs in `docs/manifest/`. It lists each doc that a glob triggers in the living docs unit.
- `plan-test-impact-unit` says each Test impact row that needs an edit becomes a unit or a checklist line.
- Both rules sit under the heading `Living docs and Test impact`.
- The Pack Index row in the plan `SKILL.md` names the six new triggers, keeps its three pinned terms, and adds no line.

## Acceptance Criteria
- [ ] AC-1: Triggered docs rule
  - Given the reference file in both trees
  - When `rule_text plan-living-docs-triggers` runs
  - Then the text holds `update_when`, `docs/manifest/`, `living docs unit`, and `docs-check.mjs ship`
- [ ] AC-2: Test impact unit rule
  - Given the reference file in both trees
  - When `rule_text plan-test-impact-unit` runs
  - Then the text holds `Test impact row`, `needs an edit`, `a unit or a checklist line`
- [ ] AC-3: Pack Index row
  - Given the plan `SKILL.md` in both trees
  - When the agent reads the row for `references/plan-rules.md` and counts the `SKILL.md` lines
  - Then the row names the six new triggers and the file keeps 213 lines

## Dependencies
- REQ-001 and REQ-002 edit the same file.
