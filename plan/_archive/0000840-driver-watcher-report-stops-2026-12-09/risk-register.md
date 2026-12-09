---
title: "Risk Register - Driver and watcher report every stop and suite"
summary: "Risks of step 21."
status: "active"
version: "0.1.0"
---
# Risk Register - Driver and watcher report every stop and suite

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops
**Overall Risk Level:** medium

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | security | The resolver widens the shared file list | medium | high | The list holds only files the human approved at the P3 stop | mitigated |
| R-002 | technical | The driver change breaks the live stop suites of step 4 | medium | medium | P2 runs `test-0000737-*` after each driver edit | accepted |
| R-003 | operational | The step edits the driver that runs it | low | medium | The driver prints a restart stop after a merge, as it does for other steps | accepted |
| R-004 | technical | The suite slot default of 2 has no measurement | medium | low | ADR 0396 records the gap and the chart field sets another value | accepted |
| R-005 | technical | The heartbeat reads `ps` and misses a suite on another OS | low | low | The suite flag is advisory and the log rule stays | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The stop record format of step 4 stays as it is | The status reader needs a format change | open |
| A-002 | `ps` lists a step's clean-clone processes | The heartbeat misses a running suite | open |
