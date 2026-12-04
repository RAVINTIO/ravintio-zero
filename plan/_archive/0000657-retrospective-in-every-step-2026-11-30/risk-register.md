---
title: "Risk Register - Ship writes a retrospective in every step"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Ship writes a retrospective in every step

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000657-retrospective-in-every-step
**Version:** 0.176.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | A forced record slows a short step | medium | low | The skill writes a short record | open |
| R-002 | technical | Pins on `rm-ship-retro` and `rm-ship-initiative-ready` text fail | medium | low | U3 updates each pin and logs a `Pin update:` line | open |
| R-003 | technical | The two pack trees drift apart | low | medium | The same unit edits both trees, and `sync-installed.mjs --check` runs in the suite | open |
| R-004 | operational | The read-back fails on a slow disk and blocks a valid step | low | medium | The helper reads once after the rename, and the block names the path | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Ship commits the record, so the check reads it from the step branch | Delivery reports a false gap | open |
| A-002 | The run-mode record name starts with the feature id | The check misses records | open |
