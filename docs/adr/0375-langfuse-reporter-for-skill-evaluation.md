---
title: "ADR 0375: Langfuse reporter for skill evaluation"
summary: "An optional reporter sends one trace per brief to a local Langfuse, and a file-based comparison needs no server."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
feature: "0000643-langfuse-skill-evaluation"
---
# ADR-0375 - Langfuse reporter for skill evaluation

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Component:** ravintio-zero
**File:** `docs/adr/0375-langfuse-reporter-for-skill-evaluation.md`
**Date:** 2026-11-30

## Context

The runner from ADR-0374 prints one score per brief and keeps only a score table. The maintainer wants to compare two skill commits and two models on the same briefs. Backlog entry 0000254 asks for Langfuse, self-hosted with Docker Compose. The initiative chart approved the `langfuse` npm package and the Langfuse images for step 30. Every other pack script uses Node built-ins only.

## Decision

The `langfuse` package lives in its own folder, `ravintio-zero/scripts/eval-langfuse/`, with a pinned `package.json` and a lock file. The reporter in that folder loads the package only when the maintainer passes `--langfuse`. The default run never loads it.

The reporter reads `LANGFUSE_PUBLIC_KEY`, `LANGFUSE_SECRET_KEY`, and `LANGFUSE_BASEURL` from the environment. It redacts a key value in any error message. The runner checks the keys before it runs any brief, so a missing key spends no model call.

Each run writes `results.json` in its output folder. The comparison command reads two of those files and needs no server. The reporter also creates a dataset, one item per brief, and one dataset run per skill commit and model, so Langfuse can compare runs.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Call the Langfuse HTTP API with `fetch` | No package | The pack owns the API client and its changes | The chart approved the package |
| Install the package at the repo root | One `node_modules` | Every pack script resolves it, and consumers inherit it | The default run needs no package |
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
- The pack holds one more lock file.

**Risks:**
- The package changes its variable names. The install guide and a test name the variables, so a change shows at the next upgrade.

## Related ADRs

- ADR-0374 - extends

## Supersedes

- none
