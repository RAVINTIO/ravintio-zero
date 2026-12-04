---
title: "Risk Register - Queue refuses a step PR with plan/current"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Queue refuses a step PR with plan/current

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000615-queue-refuses-unarchived-plan
**Version:** 0.153.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | Thirteen existing queue suites build step branches with no archive, so the new check stops them. | high | medium | Each suite commits an archive build report in its fixture. A full queue suite run confirms the result. | open |
| R-002 | operational | A step that skips ship's archive now stops the queue, and the driver reports a queue failure for that step. | medium | low | The stop message names the missing archive. The step archives, pushes, and a rerun merges. | accepted |
| R-003 | technical | A feature id that prefixes another id matches the wrong archive folder. | low | medium | The check requires `{feature-id}-` followed by a date. A test uses a second feature id. | open |
| R-004 | technical | A suite pins merge-queue header text or the roadmap standards sentence that this step edits. | medium | low | The test impact scan lists the pins. The step updates each pin and logs a `Rework:` line. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `cmdRun` fetches the head ref before the check. | The listing fails and the queue stops with a git error. | open |
