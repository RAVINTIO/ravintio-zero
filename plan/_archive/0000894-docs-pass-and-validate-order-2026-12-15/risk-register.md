---
title: "Risk Register - Docs pass and validate order"
summary: "Risks of reordering P2 and P3 work and of tightening the reuse check."
status: "active"
version: "0.1.0"
---
# Risk Register - Docs pass and validate order

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000894-docs-pass-and-validate-order
**Version:** 0.218.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A skill edit breaks a suite that pins the rule text | medium | low | The plan lists each pinning suite and runs it | open |
| R-002 | technical | A stricter reuse check refuses a good run | low | low | P3 then runs the suite once | accepted |
| R-003 | operational | Free skill lines run out | low | medium | Put new text in `implement-docs.md`, never raise the cap | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The skills hold 156 free lines under the 1720 cap | A unit must first move rule text to a reference | open |
