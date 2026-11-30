---
title: "Requirement: REQ-002 - Commit reports as they land"
summary: "The validate skill commits each P3 report by explicit path and logs the P3 block after the first."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-002 - Commit reports as they land

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000635-commit-p3-reports
**Source:** US-001, US-002
**Priority:** must-have

## User Story

As a step agent, I want P3 to commit each report and log its block, so that an early stop loses no report.

## Functional Requirements
- The skill holds one rule with the anchor `p3-commit-reports`.
- The rule names the three reports and tells the agent to commit each by explicit path as it lands.
- The rule tells the agent to log the `### P3: Validate and Accept` block after the first report.
- Both pack trees hold the same skill text, and the skill stays within its 200-line cap.

## Acceptance Criteria
<!-- rule: piv-template-empty-input -->
- [ ] AC-1: Rule names the reports
  - Given the validate skill
  - When a test reads the rule `p3-commit-reports`
  - Then the text names `verification-report.md`, `security-report.md`, and `acceptance-evidence.md`
- [ ] AC-2: Rule orders the steps
  - Given the same rule text
  - When a test reads it
  - Then it says to commit by explicit path and to log the P3 block after the first report
- [ ] AC-3: Trees match
  - Given both pack trees
  - When the sync check runs
  - Then the skill files are identical

## Dependencies
- None.
