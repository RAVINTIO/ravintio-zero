---
title: "Risk Register - Ship order and one full suite run"
summary: "Risks of step 14."
status: "active"
version: "0.1.0"
---
# Risk Register - Ship order and one full suite run

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000747-ship-order-and-suite-reuse
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A wrong reuse hides a failing suite | low | medium | The script exits 1 on any doubt. CI runs the full suite | mitigated |
| R-002 | operational | The skill text passes its total cap of 1720 lines | medium | low | Add at most 3 lines in total | open |
| R-003 | operational | The host drops the saved output before P3 | low | low | The check exits 1 and the suite runs | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | No suite result depends on files under `plan/current/` | P3 reuses a stale result. CI still catches it | open |
