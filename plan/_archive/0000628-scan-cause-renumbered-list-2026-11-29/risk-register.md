---
title: "Risk Register - Plan scan cause for a renumbered list"
summary: "Risks of adding one scan cause and merging one SKILL.md line."
status: "active"
version: "0.1.0"
---
# Risk Register - Plan scan cause for a renumbered list

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000628-scan-cause-renumbered-list
**Version:** 0.163.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A cap suite pins the scan at 22 lines and the new line adds one | low | medium | Merge the pointer line first and count the lines before commit | open |
| R-002 | technical | A suite pins the pointer sentence that the merge moves | low | low | Run the touched suites, update a pin and log a `Rework:` line | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Both pack trees stay identical | A mirror test fails and the step syncs the trees | open |
