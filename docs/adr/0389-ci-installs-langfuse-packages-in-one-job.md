---
title: "ADR 389: CI installs the Langfuse packages in one job"
summary: "One CI job installs the locked Langfuse packages with install scripts off and runs the real client tests."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0389 - CI installs the Langfuse packages in one job

**Feature:** 0000751-ci-runs-langfuse-client-tests
**Component:** ravintio-zero
**File:** `docs/adr/0389-ci-installs-langfuse-packages-in-one-job.md`
**Date:** 2026-12-06

## Context

The real client tests for `scripts/eval-langfuse/sdk.mjs` run only after `npm ci`. CI installs no package, so those tests skip there and the suite passes. An install in CI runs third-party code on the runner. The human approved one install command at the chart of initiative 0000733.

## Decision

A separate job, `eval-langfuse-client`, runs `npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse` and then the client suite. The job has read-only contents and no secret. It sets `RAVINTIO_REQUIRE_LANGFUSE=1`, so a missing install fails the suite.

The suite comes from `src/ravintio-zero/tests/`. The job sets `EVAL_SCRIPTS` to the installed scripts folder, because the approved command installs beside it. The suite derives the runner path from that folder, so no workflow text names the runner, as `test-0000642-req-001-002-runner.sh` requires. The `validate-branch` job fails a pull request if the installed copy differs from the source.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Install in each Bash shard | No new job | Four jobs run third-party code and every suite sees the packages | It widens the exposure |
| Install under `src/ravintio-zero/` | No `EVAL_SCRIPTS` setting | The command differs from the approved one | The chart approves one exact command |
| Add `actions/setup-node` | A fixed Node.js version | One more action to trust and update | The runner already ships Node.js |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | One CI job and one suite switch |

## Consequences

**Positive:**
- A package upgrade that breaks `sdk.mjs` fails a check.

**Negative:**
- Each pull request push depends on the npm registry.

**Risks:**
- The runner image can change its Node.js version.

## Related ADRs

- None
