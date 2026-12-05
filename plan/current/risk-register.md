---
title: "Risk Register - 0000735-watcher-relays-every-event"
summary: "Risks of the watcher fix."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000735-watcher-relays-every-event

**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A reworded old event line prints again | low | low | The line carries new text, so the repeat is information | accepted |
| R-002 | technical | The live suite fails on a slow runner | medium | medium | Wait on watcher output with a 60 second bound | mitigated |
| R-003 | security | The archive read follows a symlink out of the worktree | low | medium | Reuse the symlink refusal for each path part | mitigated |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A new event differs in text or adds one more copy | A line removed and written again unchanged prints once | open |
