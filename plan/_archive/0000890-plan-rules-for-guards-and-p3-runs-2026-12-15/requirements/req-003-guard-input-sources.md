---
title: "Requirement: REQ-003 - Guard input sources"
summary: "A plan rule asks where a guard reads each input and lists each working tree read."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Guard input sources

**Skill:** [plan](../../skills/ravintio-plan/SKILL.md)
**Feature:** 0000890-plan-rules-for-guards-and-p3-runs
**Source:** US-003 (backlog 0000809)
**Priority:** must-have

## User Story

As a plan author, I list where a guard reads each input, so that a working tree read gets its own bypass row.

## Functional Requirements
- `plan-guard-input-source` covers a requirement that changes a guard. The plan asks where the guard reads each input, from a commit or from the working tree.
- The rule gives each working tree read a row under `## Bypass forms`, with one acceptance criterion.
- The rule names a deleted file and a file that becomes a link as examples.
- The rule sits in `references/plan-rules.md` under the heading `Guard and hook changes`.

## Acceptance Criteria
- [ ] AC-1: Input source rule
  - Given the reference file in both trees
  - When `rule_text plan-guard-input-source` runs
  - Then the text holds `reads each input`, `from a commit`, `working tree`, and `Bypass forms`
- [ ] AC-2: Examples
  - Given the same rule text
  - When the suite reads it
  - Then the text holds `deleted file` and `becomes a link`
- [ ] AC-3: One criterion for each read
  - Given the same rule text
  - When the suite reads it
  - Then the text holds `one acceptance criterion`

## Bypass forms

This requirement edits a plan rule, not a guard. No row applies.

## Dependencies
- REQ-001, REQ-002, and REQ-005 edit the same file.
