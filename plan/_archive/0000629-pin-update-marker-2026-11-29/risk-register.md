---
title: "Risk Register - Pin update marker needs no postmortem"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Pin update marker needs no postmortem

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000629-pin-update-marker
**Version:** 0.162.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A step uses `Pin update:` to skip a postmortem for a real failure. | low | medium | The check passes the line only when the plan names the suite. A failure the plan did not predict stays a `Rework:` line. | open |
| R-002 | technical | An existing suite pins the text of check 8 or the marker list. | medium | low | The step runs the suites that `## Test impact` names first. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The plan names a suite by its file name. | The check finds no match, and the step names the file in the plan. | open |
