---
title: "Risk Register - 0000620-scan-cause-anchor-edits"
summary: "Technical risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000620-scan-cause-anchor-edits

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000620-scan-cause-anchor-edits
**Version:** 0.156.0
**Overall Risk Level:** low

> Every entry must be specific to this feature. Do not produce generic risks.

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | Seven suites cap the scan at 21 lines, so the new bullet fails them. | high | low | Raise each cap to 22 and log a `Rework:` line. | open |
| R-002 | technical | Step 14 edits the same reference file and a later merge conflicts with the new bullet. | medium | low | Step 14 runs after this step and reads the file from the branch tip. | open |
| R-003 | technical | The new bullet breaks the sentence-length check of the prose hook. | low | low | Run the prose check on both files before the commit. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The scan holds 21 non-empty lines today. | The caps need another value. | open |
