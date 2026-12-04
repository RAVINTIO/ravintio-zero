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
| R-004 | security | The Langfuse and OpenTelemetry packages add supply-chain exposure. | low | medium | The folder pins exact versions and commits a lock file. The default run never loads them. | open |
| R-005 | technical | The `gate-write` fix blocks a command that passed before. | low | low | The change only narrows the guard, because each target passes both the old and the new folder check. A write after a subshell `cd` that blocked before can still block. A `case` arm that holds a real subshell still passes, as it did before. | open |
| R-007 | technical | CI installs no package, so a break in `sdk.mjs` passes CI. | high | medium | The stub tests run the real SDK locally, and the human runs the live eval at P3. | open |
| R-008 | technical | `@opentelemetry/api` stays on 1.9.1, one release behind, because `@opentelemetry/core` 2 rejects 1.10. | high | low | The next Langfuse SDK release that accepts newer OpenTelemetry packages lifts the pin. | open |
| R-006 | technical | A pinned test or the pack mirror check fails on the new files. | medium | low | The plan lists each pin in the test impact table. The suite runs before P3. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The SDK reads `LANGFUSE_BASE_URL`. | Traces go to the wrong host. The reporter also passes the address to the SDK. | open |
| A-002 | A local stub server stands in for Langfuse in tests. | Only the live run shows a fault. | open |
| A-003 | The verification report holds an Outcome column in every run. | The criteria item reads null. | open |
