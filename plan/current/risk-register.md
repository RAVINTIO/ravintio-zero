---
title: "Risk Register - Codex setup in a fresh project"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Codex setup in a fresh project

**Overall Risk Level:** medium

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | Codex does not respond or reaches a usage limit in the real run | medium | medium | The script stops each call after 300 seconds | open |
| R-002 | security | The copied Codex sign-in stays in the temp folder after `--prepare` | medium | high | The script prints the delete command, and P3 runs it | open |
| R-003 | operational | The stale case needs a third model call | high | low | Ask the human at P3 | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A change in `.codex/hooks.json` makes the trust record stale | The stale case fails | open |
