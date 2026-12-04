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
- `ravintio-zero/scripts/eval-langfuse/index.mjs` exports `missingKeys(env)`, `baseUrlProblem(env)`, `redact(text, env)`, `loadClient(env, modulePath)`, and `reportRun(client, run)`.
- `sdk.mjs` in the same folder is the only module that imports packages. It builds the client from the version 6 Langfuse JavaScript SDK and OpenTelemetry.
- `missingKeys` returns the names of `LANGFUSE_PUBLIC_KEY` and `LANGFUSE_SECRET_KEY` that the environment lacks.
- The client sends traces over OTLP to `/api/public/otel/v1/traces` and scores to `/api/public/scores`. It sends no event to `/api/public/ingestion` and calls no `dataset-run-items` route.
- `reportRun` records one experiment item trace per brief row. Each trace holds the tags `skill:{name}`, `commit:{sha}`, and `model:{name}`.
- `reportRun` adds one score for each rubric item that a row holds. The items are `workflow`, `criteria`, `tool_calls`, `tokens`, and `cost_usd`. It skips an item that is null.
- `reportRun` creates the dataset `ravintio-skill-evaluation` and one dataset item per brief. The experiment name is `{skill}@{commit7}-{model}`.
- `reportRun` flushes the traces and sends the scores before it returns the count of traces.
- `baseUrlProblem` reads the parsed URL. It refuses `http://` on a host that is not loopback, and a URL with a user name or password.
- While it builds the client, `loadClient` hides the `OTEL_EXPORTER_OTLP_` variables, `LANGFUSE_LOG_LEVEL`, and `LANGFUSE_DEBUG`.
- `package.json` in the folder pins each package to an exact version. The folder holds a lock file.

## Acceptance Criteria
- [ ] AC-1: one tagged trace per brief
  - Given a fake client and a run with three brief rows
  - When `reportRun` runs
  - Then the client records three traces
  - And each trace holds the tags `skill:{name}`, `commit:{sha}`, and `model:{name}`
- [ ] AC-2: one score per present rubric item
  - Given a row with a workflow score and a null cost
  - When `reportRun` runs
  - Then the trace gets a `workflow` score and no `cost_usd` score
- [ ] AC-3: empty run
  - Given a run with no brief rows
  - When `reportRun` runs
  - Then the client records no trace and `reportRun` returns 0

## Dependencies
- The packages `@langfuse/client`, `@langfuse/otel`, `@langfuse/tracing`, and the `@opentelemetry/*` packages that `package.json` pins.
- A Langfuse server on version 4.
