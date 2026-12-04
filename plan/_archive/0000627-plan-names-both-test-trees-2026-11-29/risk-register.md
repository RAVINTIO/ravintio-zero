---
title: "Risk Register - Plan lists both test trees for a new test"
summary: "Risks of editing one scan cause line."
status: "active"
version: "0.1.0"
---
# Risk Register - Plan lists both test trees for a new test

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000627-plan-names-both-test-trees
**Version:** 0.159.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A cap suite pins the scan at 22 lines and the edit adds a line | low | medium | Edit the existing line and count the lines before commit | open |
| R-002 | technical | A suite pins the old text of the new test file line | low | low | Run the touched suites, update a pin and log a `Rework:` line | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Both pack trees stay identical | A mirror test fails and the step syncs the trees | open |
