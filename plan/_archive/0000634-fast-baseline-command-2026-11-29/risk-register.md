---
title: "Risk Register - Fast baseline command"
summary: "Risks of a named baseline command."
status: "active"
version: "0.1.0"
---
# Risk Register - Fast baseline command

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000634-fast-baseline-command
**Version:** 0.172.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A named command skips checks that the pack suite ran, so a defect reaches CI. | low | medium | The key is optional, and the maintainer owns the value. | accepted |
| R-002 | technical | A text edit breaks a suite that pins the baseline wording. | medium | low | The plan lists each pinning suite under Test impact. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A consumer names one shell command. | A repo with several commands joins them with `&&`. | open |
