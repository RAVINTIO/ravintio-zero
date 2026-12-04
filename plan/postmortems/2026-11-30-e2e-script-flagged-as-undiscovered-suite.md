---
title: "Postmortem: 2026-11-30 - e2e script flagged as an undiscovered suite"
summary: "The runner flagged the new Codex script as an undiscovered suite, so the agent renamed it and listed it as a known non-suite file."
status: "closed"
---
# Postmortem: 2026-11-30 - e2e script flagged as an undiscovered suite

> Path: `plan/postmortems/2026-11-30-e2e-script-flagged-as-undiscovered-suite.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000640-codex-end-to-end-test
**Date:** 2026-11-30

## Summary

The plan named the script `test-codex-setup.sh`. `run-tests.sh` flags a suite-shaped file in a subfolder as undiscovered, so the run failed. The agent renamed the script and listed it as a known non-suite file. The cost was one rework cycle.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-30T05:50:09Z | P2 started with the script named `test-codex-setup.sh` under `tests/e2e/`. | `plan/current/execution-plan.md` |
| 2026-11-30T05:54:58Z | The first unit finished. | build-log line `Done: test-0000640-codex-e2e-script` |
| 2026-11-30T05:55:03Z | The agent renamed the script to `codex-setup-e2e.sh` and added it to the runner's known list. | build-log `Rework:` line, commit dd330c4f |

First missed chance to catch it: P1. The plan named a file that the runner's discovery rule matches, and no plan check reads that rule.

## 5 whys

1. The runner flagged the script as undiscovered.
2. The name `test-*.sh` matches the runner's suite pattern, but the runner does not run files in a subfolder.
3. The plan chose the name without reading the discovery rule.
4. The plan template asks for a file path and says nothing about the runner's naming rule.
5. No plan check compares a new test file name with `run-tests.sh` discovery.

**Gap:** the plan phase has no check of new test file names against the runner's discovery rule.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Rename the script and list it as a known non-suite file. | done | step 27 | `ravintio-zero/tests/run-tests.sh` | `test-0000640-codex-e2e-script.sh` | dd330c4f |
| preventive | none, because one occurrence does not justify a new plan rule. The runner already fails fast on the mismatch. | none | none | none | none | none |
| detective | none, because `run-tests.sh` already flags the file at the first run. | none | none | none | none | none |
