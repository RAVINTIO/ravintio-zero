---
title: "Risk Register - 0000739-status-warns-uncommitted-entries"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - The status script warns about uncommitted entries

**Feature:** 0000739-status-warns-uncommitted-entries
**Version:** 0.195.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A stale local ref hides a clash in the status view | medium | low | The helper fetches the branch before it renumbers | accepted |
| R-002 | technical | The helper edits untracked files that git can't restore | low | medium | It writes only with `--apply`, after it checks every target | mitigated |
| R-003 | security | A tracked folder poses as a bare repo and supplies git config to the status script | low | high | Git runs only at a root with a `.git` entry, with the `reserve-id.mjs` guards | mitigated |
| R-004 | operational | A new entry whose id equals the base counter shows as a clash risk | medium | low | The line is true, because the next reservation takes that id | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A reference to a renumbered id inside an untracked entry means the untracked sibling | The reference moves to the wrong entry | open |
