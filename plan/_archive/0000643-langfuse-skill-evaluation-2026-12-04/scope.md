---
title: "Scope - Langfuse skill evaluation"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Langfuse skill evaluation

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Version:** 0.186.0

> All three sections must be present. If "Deferred" is empty, state "Nothing deferred."

## In Scope

- A reporter that sends one tagged trace per brief, with a score per rubric item, to a self-hosted Langfuse v4.
- A non-zero exit when Langfuse rejects an event or an upload fails.
- Runbook commands that work in zsh and bash.
- Runner options `--skill`, `--model`, `--ref`, `--langfuse`, and `--langfuse-module`, and a `results.json` in each output folder.
- A comparison command that prints two result sets side by side.
- Tests that show no Langfuse key reaches a tracked file, an output file, or a log.
- A `gate-write` fix that restores the folder when a subshell closes, with tests in both trees and an update to ADR-0372.
- The Langfuse install guide in `docs/`, a link from the architecture overview, and an update to the evaluation standard.
- Backlog entries 0000718 and 0000700, filed from the queue with no build.

## Out of Scope

- Any CI job that runs the runner.
- Langfuse Cloud.
- Langfuse v3, and any `LANGFUSE_MIGRATION_V4_WRITE_MODE` bridge.
- A change to the three fixed briefs.
- A build of entries 0000718 and 0000700.

## Deferred

- A doc manifest for `docs/langfuse-local-install.md`. It waits for step 31.
- A live trace run on the maintainer's machine. It waits at P3 for the human to set the keys and approve the paid calls.
