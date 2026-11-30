---
title: "Risk Register - Rule 7 reads Done fields in any order"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Rule 7 reads Done fields in any order

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000653-rule-7-done-field-order
**Version:** 0.173.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | The early refusal blocks a valid flow, such as an inline unit logged with no markers under older skill text | low | medium | The refusal names the missing marker and the command that writes it | open |
| R-002 | technical | The two pack trees drift apart | low | medium | The same unit edits both trees, and `sync-installed.mjs --check` runs in the suite | open |
| R-003 | technical | Two existing suites call `Done` with no RED line and fail | high | low | The unit updates both pins and logs a `Pin update:` line | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | No archived log needs a new pass of the check | Ship would fail an old log, but ship reads only the current log | open |
