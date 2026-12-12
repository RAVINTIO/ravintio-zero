---
title: "Risk Register - Docs stay current and guards cover step writes"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.211.0"
---
# Risk Register - Docs stay current and guards cover step writes

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Version:** 0.211.0
**Overall Risk Level:** medium

> Every entry must be specific to this feature. Do not produce generic risks.

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | The worktree rule refuses a write that a step needs, such as a write to its control folder or scratch folder. | medium | medium | REQ-015 lists each allowed folder and a suite covers each. | open |
| R-002 | security | A write form that the tokenizer reads gets past the new rule. | low | medium | REQ-011 to REQ-014 list each bypass form with a criterion. The change adds a refusal only, so a miss leaves today's behaviour. | open |
| R-003 | technical | The paragraph limit and the history words rule flag docs other than the overview. | medium | low | The limit is optional per manifest. The history rule runs in the existing `check`, and `test-0000644-req-007` pins that existing docs pass. The rewrite unit fixes each flagged doc. | open |
| R-004 | technical | The overview rewrite drops a fact that a suite pins. | medium | medium | The plan lists each suite that reads the overview. The unit runs them before the commit. | open |
| R-005 | operational | Six parallel units in batch 1 conflict in the shared test runner or the pack mirror. | low | low | Each unit writes its own files and its own new suite. The pack mirror copy runs per unit. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A step session carries `RAVINTIO_INITIATIVE_STEP=1` in the hook's environment. | The rule never applies. | open |
| A-002 | The hook's `cwd` is the worktree root. | The rule treats a subfolder as the worktree. | open |
