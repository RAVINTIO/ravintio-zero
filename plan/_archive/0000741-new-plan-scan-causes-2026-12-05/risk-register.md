---
title: "Risk Register - New plan scan causes"
summary: "Risks of adding three scan causes and raising the scan cap."
status: "active"
version: "0.1.0"
---
# Risk Register - New plan scan causes

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000741-new-plan-scan-causes
**Version:** 0.190.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A suite that the grep missed caps the scan at 22 lines | low | low | CI runs every suite, and the step updates the pin | open |
| R-002 | operational | A higher cap lets the scan grow and costs each plan more context | medium | low | Set the cap to the exact new line count, as ADR-0358 asks | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Both pack trees stay identical | A mirror test fails and the step syncs the trees | open |
