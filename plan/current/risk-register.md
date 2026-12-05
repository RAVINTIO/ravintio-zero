---
title: "Risk Register - Plan rules for batches, guard bypasses, and pins"
summary: "Risks of adding three plan rules."
status: "active"
version: "0.1.0"
---
# Risk Register - Plan rules for batches, guard bypasses, and pins

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000742-plan-batch-guard-pin-rules
**Version:** 0.195.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A parallel step adds skill lines and the total passes 1720 | medium | low | Add one line only. CI fails and the step moves text. | open |
| R-002 | operational | A plan skips the new reference | low | medium | The Pack Index row names each topic that triggers the read | open |
| R-003 | security | A bypass list looks complete and misses a form | medium | medium | The rule asks for other forms the change touches, and P3 still reviews | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Both pack trees stay identical | A mirror test fails and the step syncs the trees | open |
