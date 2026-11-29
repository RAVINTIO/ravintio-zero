---
title: "Risk Register - Queue resolves living doc conflicts"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Queue resolves living doc conflicts

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000616-queue-resolves-living-docs
**Version:** 0.163.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A wider allowlist resolves a conflict that needed a human. | low | medium | The hunk rule accepts only `Last updated:` lines and added rows. Any other hunk aborts the merge. | open |
| R-002 | technical | The `src/*/docs/*.md` pattern matches a doc whose rows are not append-only. | low | medium | Each side must keep every base row, or the hunk stops the queue. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Component doc conflicts are `Last updated:` lines or added rows. | The queue stops, as it does today. | open |
