---
title: "Risk Register - Activation waits for the first CI check"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Activation waits for the first CI check

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000659-activate-waits-for-first-check
**Version:** 0.177.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A slow CI start passes the 120 second limit and blocks a valid activation | low | low | `RAVINTIO_ACTIVATE_CHECK_WAIT` raises the limit, and a rerun resumes at the PR step | open |
| R-002 | technical | Two existing suites use a fake `gh` that lists no check, so they block | high | low | The unit updates both fakes and logs a `Pin update:` line for each | open |
| R-003 | technical | The two pack trees drift apart | low | medium | One unit edits both trees, and `sync-installed.mjs --check` runs in the suite | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `gh pr checks --json name --jq length` prints a count, or exits non-zero, while no check exists | The wait ends at once and the script acts as it does today | open |
