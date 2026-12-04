---
title: "Risk Register - Setup ignores the initiative ack in consumers"
summary: "Technical and operational risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Setup ignores the initiative ack in consumers

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000624-setup-ignores-initiative-ack
**Version:** 0.159.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | A consumer `.gitignore` with no final newline joins the first appended line to its last rule. | medium | medium | Setup adds a newline before it appends, and AC-2 tests that case. | open |
| R-002 | technical | `setup.sh` and `setup.ps1` drift, so Windows installs keep the gap. | low | medium | Both files carry the same two-line list, and the test reads both. | open |
| R-003 | operational | A suite pins the `already exists at root, skipped` line. | low | low | The scan found no such pin. The step logs a `Rework:` line if CI finds one. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | `plan/.prefix-misses.log` also belongs in the required list. | A consumer still tracks the log, and a later step extends the list. | open |
| A-002 | A test can copy the pack into a temp repo and run `setup.sh`. | The test calls a harness, and the step logs it. | open |
