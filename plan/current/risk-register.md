---
title: "Risk Register - Opt-in step sandbox tested live"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Opt-in step sandbox tested live

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000621-working-step-sandbox
**Version:** 0.156.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | The live probe fails on Claude Code 2.1.332 because the sandbox blocks SSH or `mktemp` | medium | low | The flag stays off by default. The Decisions row for step 8 ships the sandbox behind the flag and records the result in ADR-0352. | open |
| R-002 | operational | The probe push fails because a step session has no SSH key or remote | medium | low | The probe prints a failed push line and the step records it in ADR-0352. | open |
| R-003 | operational | The probe leaves `probe/0000621-working-step-sandbox` on `origin` after a failure | low | medium | The probe deletes the branch in a cleanup that runs on every exit. The step checks `git ls-remote` at the end. | open |
| R-004 | technical | A sandbox setting blocks a tool that a step needs | medium | medium | The sandbox is opt-in. The `Blocked:` prompt line makes a block visible. | open |
| R-005 | security | The probe prints the SSH agent socket path or key text | low | medium | The probe prints result words only and never the socket path. A test checks the output. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Claude Code 2.1.332 accepts `network.allowedDomains` and `network.allowUnixSockets` in `--settings` | The probe fails and the sandbox ships off by default | open |
| A-002 | `SSH_AUTH_SOCK` names the agent socket in a step session | Push fails in the sandbox. The probe reports it. | open |
