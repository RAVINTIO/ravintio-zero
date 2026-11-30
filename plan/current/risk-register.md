---
title: "Risk Register - Langfuse skill evaluation"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Langfuse skill evaluation

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that identifies a new risk)
**Feature:** 0000643-langfuse-skill-evaluation
**Version:** 0.186.0
**Overall Risk Level:** medium

> Every entry must be specific to this feature. Do not produce generic risks.

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | security | A Langfuse key reaches a tracked file, a log, or an output file. | low | high | The reporter reads keys from the environment only and redacts them in errors. REQ-004 tests the output and the tracked files. | open |
| R-002 | operational | The maintainer sets no keys, so no live trace exists at P3. | medium | medium | The step waits at P3 for the human. The reporter tests use a fake client. | open |
| R-003 | technical | The `claude -p` JSON output lacks cost or usage fields. | medium | low | A missing field becomes null. The live run at P3 shows the real shape. | open |
| R-004 | security | The new `langfuse` package adds supply-chain exposure. | low | medium | The folder pins one version and commits a lock file. The default run never loads the package. | open |
| R-005 | technical | The `gate-write` fix blocks a command that passed before. | low | low | The change only narrows the guard. Tests cover the three subshell forms, the case form, and the redirect form. A redirect after `)` now blocks if either folder is outside the design. | open |
| R-006 | technical | A pinned test or the pack mirror check fails on the new files. | medium | low | The plan lists each pin in the test impact table. The suite runs before P3. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The SDK reads `LANGFUSE_BASEURL` and no `LANGFUSE_HOST`. | Traces go to the wrong host. The guide names the variable the SDK reads. | open |
| A-002 | A fake client can stand in for the SDK in tests. | The tests need a local HTTP stub. | open |
| A-003 | The verification report holds an Outcome column in every run. | The criteria item reads null. | open |
