---
title: "Risk Register - Codex end-to-end setup test"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Codex end-to-end setup test

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000640-codex-end-to-end-test
**Version:** 0.183.0
**Overall Risk Level:** low

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | Codex changes its trust record format, so a hand-made record stops matching | medium | medium | The script reports a stale record as `FAIL:` and the README names the re-trust steps | open |
| R-002 | technical | The model ignores the prompt and runs a different command | low | low | The checks read the stub log and the exit code, not the model's words | open |
| R-003 | security | The temp `CODEX_HOME` holds a copy of `auth.json` | high | low | Mode 600, never printed, and a trap deletes it on exit and on a stop signal | open |
| R-004 | operational | A run costs money on the person's OpenAI account | high | low | At most 3 calls, a cost notice prints first, and CI never runs the script | accepted |
| R-005 | technical | A repo-wide style test flags the new script | medium | low | Run the style tests in P2 | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | Codex keys hook trust by the absolute hook path | The trusted state fails with a `FAIL:` line that names the cause | open |
| A-002 | `codex exec` runs a shell command from the prompt without an approval stop | The merge checks cannot reach the command, so they print `FAIL:` | open |
