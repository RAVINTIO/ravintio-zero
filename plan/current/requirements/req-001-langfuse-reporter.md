---
title: "Requirement: REQ-001 - Langfuse reporter"
summary: "The reporter sends one tagged trace per brief with a score per rubric item."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-001 - Langfuse reporter

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Source:** US-001
**Priority:** must-have

## User Story

As a maintainer, I run the runner with `--langfuse`, so that each brief yields one trace. The trace carries the skill, its commit, and the model.

## Functional Requirements
- `ravintio-zero/scripts/eval-langfuse/index.mjs` exports `missingKeys(env)`, `loadClient(env)`, and `reportRun(client, run)`.
- `missingKeys` returns the names of `LANGFUSE_PUBLIC_KEY` and `LANGFUSE_SECRET_KEY` that the environment lacks. `LANGFUSE_BASEURL` is optional.
- `loadClient` imports the `langfuse` package from the folder's own `node_modules`. It builds the client from the three variables.
- `reportRun` creates one trace per brief row. Each trace holds the tags `skill:{name}`, `commit:{sha}`, and `model:{name}`.
- `reportRun` adds one score for each rubric item that a row holds. The items are `workflow`, `criteria`, `tool_calls`, `tokens`, and `cost_usd`. It skips an item that is null.
- `reportRun` also creates the dataset `ravintio-skill-evaluation`, one dataset item per brief, and one dataset run item per trace. The run name is `{skill}@{commit7}-{model}`.
- `reportRun` flushes the client before it returns and returns the count of traces.
- `ravintio-zero/scripts/eval-langfuse/package.json` pins `langfuse` at 3.39.2. The folder holds a lock file.

## Acceptance Criteria
- [ ] AC-1: one tagged trace per brief
  - Given a fake client and a run with three brief rows
  - When `reportRun` runs
  - Then the client gets three traces and three dataset run items
  - And each trace holds the tags `skill:{name}`, `commit:{sha}`, and `model:{name}`
- [ ] AC-2: one score per present rubric item
  - Given a row with a workflow score and a null cost
  - When `reportRun` runs
  - Then the trace gets a `workflow` score and no `cost_usd` score
- [ ] AC-3: empty run
  - Given a run with no brief rows
  - When `reportRun` runs
  - Then the client gets no trace and `reportRun` returns 0

## Dependencies
- The `langfuse` npm package, approved for step 30 in the initiative chart.
