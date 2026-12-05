---
title: "Risk Register - A step never rewords a command past a guard"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - A step never rewords a command past a guard

**Feature:** 0000736-never-reword-past-a-guard
**Version:** 0.190.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | security | A step reads the Write tool route as a way to run a blocked action. | low | high | The route rule covers file content only and forbids a script that runs the blocked action. | mitigated |
| R-002 | security | The `rm-shell-guards` advice to use a script reads as a way round a guard. | low | medium | Backlog entry 0000754 holds the fix. | accepted |
| R-003 | technical | A parallel step uses the 63 free bytes of the orchestrator skill first. | medium | low | The unit adds 14 bytes to `SKILL.md` and puts the rule in a reference file. | open |
| R-004 | operational | The text is an instruction only, so a step can still try to evade a guard. | low | medium | Auto mode and the fail-closed hooks stay in place. | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A blocked step follows the block message to `hook-enforcement.md`. | A step misses the route. | open |
