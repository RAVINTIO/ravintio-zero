---
title: "Risk Register - Route a human approval to a stopped step"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Route a human approval to a stopped step

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000655-route-approval-to-stopped-step
**Version:** 0.177.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | The skill edit makes the driver stop with `Restart:` after the merge | high | low | The initiative skill restarts the driver without asking | accepted |
| R-002 | technical | The two pack trees drift apart | low | medium | The agent edits both trees and `sync-installed.mjs --check` fails on a difference | open |
| R-003 | technical | The skill grows past 119 lines | low | medium | The sentence joins an existing rule, so the line count stays at 118 | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The coordinator knows the step worktree path | The commit lands on the wrong branch | open |
