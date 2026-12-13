---
title: "Risk Register - Build log mark script and template"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Build log mark script and template

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000891-build-log-mark-script-and-template
**Version:** 0.213.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A suite pins the text of the implement skill rule or the template that this step edits. | medium | low | The step lists the suites under Test impact and updates each pin in the same step. | open |
| R-002 | technical | `Close` rounds a wall clock that `build-log-check.mjs` rejects. | low | medium | A test runs the check on a closed block. | open |
| R-003 | technical | A new suite exists in one test tree only, so `sync-installed.mjs --check` fails. | medium | low | Each unit writes both trees and runs the sync check. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A closed block always holds a `Complete: P{n}` line. | The open-block search picks the wrong block. | open |
