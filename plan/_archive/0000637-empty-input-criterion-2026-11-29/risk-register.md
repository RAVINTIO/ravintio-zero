---
title: "Risk Register - Empty-input prompt in the requirement template"
summary: "Risks for the empty-input prompt step."
status: "active"
version: "0.1.0"
---
# Risk Register - Empty-input prompt in the requirement template

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000637-empty-input-criterion
**Version:** 0.172.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A test pins the template text near the new prompt and fails | low | low | Run `test-0000170-req-002-gherkin-criteria.sh` and `test-0000010-pack-quality-improvements.sh` before the full suite | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The author reads comments in the template | The prompt has no effect | open |
