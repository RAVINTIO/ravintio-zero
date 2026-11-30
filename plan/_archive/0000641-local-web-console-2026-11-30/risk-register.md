---
title: "Risk Register - Optional local web console"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Optional local web console

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000641-local-web-console
**Version:** 0.183.0
**Overall Risk Level:** medium

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | security | A web page in the browser sends a cross-site POST to the loopback server. | medium | high | Every request needs the token. Every POST checks `Origin` and fails closed. | open |
| R-002 | security | The log tail shows a token or key that a step printed. | medium | high | The reader strips token and key patterns and shows parsed lines only. | open |
| R-003 | operational | A driver stop through SIGTERM ends the running step sessions. | medium | medium | The page asks for a confirm field, and the docs name the effect. The pause control stays the gentle route. | open |
| R-004 | technical | The status JSON drifts from `initiative-status.mjs`. | low | medium | The console imports the reader. A test compares both on one fixture. | open |
| R-005 | technical | The two pack trees drift. | low | medium | The mirror check runs in the suite. | open |
| R-006 | operational | The `gh` poll runs more than once a minute and hits a rate limit. | low | low | One timer owns the poll, and a test counts calls. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `initiative-status.mjs` can export its reader with no change to its output. | The console copies the logic and a test pins the match. | open |
| A-002 | A test can bind port 0 and read the address back. | Tests use a fixed free port. | open |
| A-003 | A fake `gh` on `PATH` stands in for GitHub. | The poll test needs another seam. | open |
