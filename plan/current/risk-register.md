---
title: "Risk Register - Name the monitor expiry and re-arm"
summary: "Technical risks and assumptions for the suite wait text change."
status: "active"
version: "0.1.0"
---
# Risk Register - Name the monitor expiry and re-arm

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000633-monitor-expiry-rearm
**Version:** 0.162.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A frozen-line or size-cap test fails when a rule grows. | medium | low | The step adds sub-bullets and keeps every base line. The unit runs the suites that the scan lists. | open |
| R-002 | technical | The `src/ravintio-zero/` and `ravintio-zero/` trees drift. | low | medium | Each unit edits both trees. `test-0000493-req-004` and a final diff catch drift. | open |
| R-003 | technical | The new text breaks the prose check. | low | low | The unit runs the prose check on each edited file. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The Monitor tool keeps its 10-minute expiry with no event. | The sub-bullets name a limit that no longer holds. | open |
