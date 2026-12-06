---
title: "Feature Brief - CI runs the real Langfuse client tests"
summary: "A CI job installs the locked Langfuse packages and runs the real client tests against the stub server."
status: "approved"
version: "0.1.0"
---
# Feature Brief - CI runs the real Langfuse client tests

**Feature ID:** 0000751-ci-runs-langfuse-client-tests

## Business Goal

CI installs no package, so the real client tests skip there. A package upgrade that breaks `sdk.mjs` passes CI today. After this feature, such an upgrade fails a pull request.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| CI client job | As a pack maintainer, I get a failed check if a package upgrade breaks `sdk.mjs`, so that no broken reporter merges | should-have | 1 |

## Scope Boundaries

### In Scope
- A job in `.github/workflows/ravintio.yml` that runs `npm ci --ignore-scripts --prefix ravintio-zero/scripts/eval-langfuse`, then the client suite
- A switch that makes the client suite fail rather than skip if the packages are absent
- The test docs that describe the CI jobs

### Out of Scope
- A new package, a package upgrade, a key, or a model call
- The consumer workflow template

### Deferred
- Making the new job a required check. Only a repository admin can set it. Until then, a red job does not block a merge on GitHub.

## Constraints and Assumptions

### Constraints
- The chart approves the exact install command, and the job uses no key.

### Assumptions
- The `ubuntu-latest` runner ships Node.js 22 or later.

## Scenario Paths

**Happy path:** A pull request opens. The job installs the locked packages, runs the client suite against the stub server, and passes.

**First-run path:** The runner starts with no package folder. `npm ci` fills it from the committed lockfile.

**Error / sad path:** If the install fails or leaves a package out, the job fails. If a real client test fails, the job fails.

**Cross-session continuity:** Not applicable. The job keeps no state between runs.

## Acceptance Criteria

- [ ] The new job runs the approved `npm ci` command and then the client suite, with read-only contents and no secret.
- [ ] With the switch on and no packages, the client suite exits non-zero and names `npm ci`.
- [ ] With the switch off and no packages, the client suite skips the real tests and passes.
- [ ] CI: the new job passes on the step PR and prints no `SKIP` line.
