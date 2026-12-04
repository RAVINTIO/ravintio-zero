---
title: "ADR 0377: Langfuse reporter for skill evaluation"
summary: "An optional reporter sends one trace per brief to a local Langfuse v4 over OpenTelemetry, and a file-based comparison needs no server."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000643-langfuse-skill-evaluation"
---
# ADR-0377 - Langfuse reporter for skill evaluation

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Component:** ravintio-zero
**File:** `docs/adr/0377-langfuse-reporter-for-skill-evaluation.md`
**Date:** 2026-11-30

## Context

The runner from ADR-0374 prints one score per brief and keeps only a score table. The maintainer wants to compare two skill commits and two models on the same briefs. Backlog entry 0000254 asks for Langfuse, self-hosted with Docker Compose. Every other pack script uses Node built-ins only.

A Langfuse v4 server accepts traces over OpenTelemetry only. Its `/api/public/ingestion` route rejects trace events from the version 3 JavaScript SDK. The version 6 SDK logs a failed upload and drops it.

## Decision

The reporter targets Langfuse v4 with version 6 of the Langfuse JavaScript SDK. The packages live in their own folder, `ravintio-zero/scripts/eval-langfuse/`. That folder pins exact versions in `package.json` and holds a lock file. Only `sdk.mjs` in that folder imports the packages. The runner loads it only when the maintainer passes `--langfuse`.

Traces go to `/api/public/otel/v1/traces` through an OpenTelemetry exporter. Each brief is one experiment item over the dataset `ravintio-skill-evaluation`. Scores go to `/api/public/scores`. The pack sets no `LANGFUSE_MIGRATION_V4_WRITE_MODE` bridge.

The runner exits 1 if Langfuse rejects any event or an upload fails, and it prints the server message. `sdk.mjs` records each export result itself, because the SDK does not throw on a failed upload.

The reporter reads `LANGFUSE_PUBLIC_KEY`, `LANGFUSE_SECRET_KEY`, and `LANGFUSE_BASE_URL` from the environment. It redacts a key in any message. The runner checks the keys before it runs any brief, so a missing key spends no model call.

Each run writes `results.json` in its output folder. The comparison command reads two of those files and needs no server.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Stay on Langfuse v3 and the `langfuse` 3 package | Fewer packages | The current server rejects its traces | The maintainer wants the latest releases |
| Run Langfuse v4 with `LANGFUSE_MIGRATION_V4_WRITE_MODE` | Keeps the old SDK | A temporary bridge that Langfuse plans to remove | The same reason |
| Call the Langfuse HTTP API with `fetch` | No package | The pack owns the OTLP encoding and the API client | The SDK is the supported path |
| Install the packages at the repo root | One `node_modules` | Every pack script resolves them, and consumers inherit them | The default run needs no package |
| Compare through the Langfuse UI only | No comparison script | A comparison needs a running server and the keys | `results.json` works offline |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | A new script folder, a comparison script, new runner options, and docs |

## Consequences

**Positive:**
- The default runner and CI stay free of the package.
- The maintainer compares two runs with no server.

**Negative:**
- The maintainer runs `npm ci` once in the reporter folder before the first `--langfuse` run.
- `--langfuse` needs Node.js 22 or later and a Langfuse server on version 4.
- The pack holds one more lock file, with several packages.

**Risks:**
- CI installs no package, so a break in `sdk.mjs` shows only in a local run.
- `@opentelemetry/api` stays one release behind. The SDK limits the `@opentelemetry/core` version, and the newest allowed one rejects the latest `api`.

## Related ADRs

- ADR-0374 - extends

## Supersedes

- none
