---
title: "ADR 0390: A step waits for the pipeline run of the PR head"
summary: "A script reads the workflow runs of the head commit, so ready and activation never follow a partial check list."
status: "accepted"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0390 - A step waits for the pipeline run of the PR head

**Feature:** 0000748-advance-waits-for-pipeline
**Component:** ravintio-zero
**File:** `docs/adr/0390-a-step-waits-for-the-pipeline-run.md`
**Date:** 2026-12-06

## Context

`gh pr checks --watch` exited 0 on PR 295 while the pipeline run listed no job (entry 0000690). It judges only the checks that GitHub lists at that moment. The chart of initiative 0000733 approves a wait that reads `gh run list --branch {branch}`.

## Decision

`pipeline-wait.mjs` reads the runs of the branch and keeps those of the head commit. It judges the newest run of each workflow. It exits 0 only when each one finished with no failure. If the repo holds `.github/workflows/ravintio.yml`, a run of that workflow must exist. I-D Advance and `initiative-activate.mjs` call the script after their check watch.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Wait for a named job such as `validate-branch` | Short | Later jobs may still be pending, and consumers rename jobs | One job is not the run |
| Wait for a fixed number of checks | No new script | The number changes with each workflow edit | It goes stale |
| Add the wait to `initiative-ready.mjs` | A step cannot skip it | The helper then needs a long wait and `gh` | The step must still edit code when CI fails |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | One new script, one changed script, and changed advance text |

## Consequences

**Positive:**
- `ready` follows a finished pipeline.

**Negative:**
- A step adds one call before `ready`, and a repo with no listed run waits until the timeout.

**Risks:**
- A path filter on a consumer pipeline stops the run, and the wait times out.

## Related ADRs

- ADR-0298 - related-to
- ADR-0311 - related-to

## Supersedes

- none
