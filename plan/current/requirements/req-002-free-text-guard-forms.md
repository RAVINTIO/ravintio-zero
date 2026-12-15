---
title: "Requirement: REQ-002 - Free-text guard forms"
summary: "A plan rule lists the text forms of a guard that matches free text."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Free-text guard forms

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000890-plan-rules-for-guards-and-p3-runs
**Source:** US-002 (backlog 0000805)
**Priority:** must-have

## User Story

As a plan author, I list the text forms of a free-text guard. P2 then finds no new form.

## Functional Requirements
- `plan-guard-text-forms` covers a requirement that adds a guard on free text, such as a reply. The requirement lists the text forms under `## Bypass forms`.
- The rule names Markdown marks between and inside the words, extra or missing spaces, letter case, and a changed prefix.
- The rule gives each form one acceptance criterion and splits the requirement if the list needs more than three.
- The rule sits in `references/plan-rules.md` under the heading `Guard and hook changes`.

## Acceptance Criteria
- [ ] AC-1: Text forms rule
  - Given the reference file in both trees
  - When `rule_text plan-guard-text-forms` runs
  - Then the text holds `free text`, `Markdown marks`, `extra or missing spaces`, `letter case`, and `changed prefix`
- [ ] AC-2: Criterion for each form
  - Given the same rule text
  - When the suite reads it
  - Then the text holds `Bypass forms` and `one acceptance criterion for each`
- [ ] AC-3: Existing bypass rules hold
  - Given the edited reference file
  - When `rule_text plan-guard-bypass-list` and `rule_text plan-guard-bypass-separators` run
  - Then each rule keeps its text

## Bypass forms

This requirement edits a plan rule, not a guard. No row applies.

## Dependencies
- REQ-001, REQ-003, and REQ-005 edit the same file.
