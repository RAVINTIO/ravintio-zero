---
title: "Requirement: REQ-003 - Resume reference names the finding"
summary: "The resume reference maps the new finding to a check that commits the reports and writes the P3 block."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - Resume reference names the finding

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000635-commit-p3-reports
**Source:** US-003
**Priority:** must-have

## User Story

As a step agent, I want the resume reference to name the finding and its action, so that a resume repairs the gap.

## Functional Requirements
- The findings table row for check 12 lists `untracked P3 report: no P3 block`.
- Check 12 tells the agent to commit each report by explicit path and write the P3 block with the end time unset.
- `docs/architecture-overview.md` names the finding in its Resume findings paragraph.

## Acceptance Criteria
<!-- rule: piv-template-empty-input -->
- [ ] AC-1: Table row
  - Given the reference
  - When a test reads the findings table
  - Then the check 12 row holds the finding line
- [ ] AC-2: Check text
  - Given rule `resume-open`
  - When a test reads it
  - Then it names the commit by explicit path and the P3 block
- [ ] AC-3: Docs
  - Given the architecture overview
  - When a test reads the Resume findings paragraph
  - Then it names the finding

## Dependencies
- REQ-001 names the finding line.
