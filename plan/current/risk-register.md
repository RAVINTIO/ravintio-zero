---
title: "Risk Register - Ready reply check"
summary: "Risks of a Stop hook that rejects a reply."
status: "active"
version: "0.1.0"
---
# Risk Register - Ready reply check

**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A session repeats a rejected reply until the host cap ends the turn | low | low | The reason names the `Blocked:` way out | accepted |
| R-002 | technical | The hook runs in advisory mode, so a missing or broken hook file lets the reply pass | low | medium | The driver still resumes a step with no ready file | accepted |
| R-003 | operational | A reply quotes a full `Ready:` line with a PR number while no file exists | low | low | The session rewords its own reply | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Claude Code honours a `block` decision from a `Stop` hook | The reply ends the turn as before | open |
