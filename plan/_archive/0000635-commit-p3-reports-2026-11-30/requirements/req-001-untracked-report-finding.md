---
title: "Requirement: REQ-001 - Untracked P3 report finding"
summary: "resume-detect.mjs reports an untracked P3 report when the build log has no P3 block."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Untracked P3 report finding

**Skill:** [plan](../../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000635-commit-p3-reports
**Source:** US-003
**Priority:** must-have

## User Story

As a step agent, I want `resume-detect.mjs` to report an untracked P3 report with no P3 block, so that a resume knows P3 ran.

## Functional Requirements
- The script prints `untracked P3 report: no P3 block` once, after the `last phase` line.
- A report is `verification-report.md`, `security-report.md`, or `acceptance-evidence.md` in `plan/current/`.
- A report counts as untracked when `git status --porcelain` lists it with `??`.
- A line `### P3:` in `plan/current/build-log.md` silences the finding.
- A git failure or a folder with no repo prints nothing.

## Acceptance Criteria
<!-- rule: piv-template-empty-input -->
- [ ] AC-1: Finding prints
  - Given a repo with an untracked `security-report.md` and a build log with no P3 heading
  - When the script runs
  - Then it prints `untracked P3 report: no P3 block`
- [ ] AC-2: Finding stays silent
  - Given the same repo with a `### P3:` heading, or with the report tracked
  - When the script runs
  - Then it prints no such line
- [ ] AC-3: Empty input
  - Given a repo with no report in `plan/current/`, or a folder with no repo
  - When the script runs
  - Then it prints no such line and exits 0

## Dependencies
- None.
