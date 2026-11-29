---
title: "Risk Register - Background suite runs pass a long timeout"
summary: "Technical risks and assumptions for the timeout text change."
status: "active"
version: "0.1.0"
---
# Risk Register - Background suite runs pass a long timeout

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000626-background-suite-timeout
**Version:** 0.153.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A frozen-line or size-cap test fails when the reference grows. | medium | low | The step adds a new line and keeps every base line. The unit runs the suites that the scan lists. | open |
| R-002 | technical | The `src/ravintio-zero/` and `ravintio-zero/` trees drift. | low | medium | Each unit edits both trees. `test-0000493-req-004` and a final diff catch drift. | open |
| R-003 | technical | The new sentence breaks the prose check. | low | low | The unit runs the prose check on each edited file. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The host accepts a background `timeout` of 7200000. | The text names a limit that the host rejects. | open |
