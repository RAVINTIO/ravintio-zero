---
title: "Risk Register - 0000638-refuse-boot-file-link"
summary: "Technical and security risks with their mitigations."
status: "active"
version: "0.172.0"
---
# Risk Register - 0000638-refuse-boot-file-link

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000638-refuse-boot-file-link
**Version:** 0.172.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The new refusal line breaks a suite that asserts on the full setup output. | low | low | Run the setup suites in P2 and the full suite in CI. | open |
| R-002 | technical | The `setup.ps1` change cannot run on this macOS host. | medium | medium | The `.ps1` test skips when it cannot make a link. CI runs it on Windows. | open |
| R-003 | security | A path that setup writes after the boot file writes through a link that the new check missed. | low | high | Existing 0000551 tests cover the Codex block. The new test covers the append. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Both boot files sit at the repo root. | A nested boot file behind a linked folder still gets written. | open |
