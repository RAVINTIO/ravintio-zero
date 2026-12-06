---
title: "Scope - CI runs the real Langfuse client tests"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - CI runs the real Langfuse client tests

**Feature:** 0000751-ci-runs-langfuse-client-tests
**Version:** 0.202.0

## In Scope

- The `eval-langfuse-client` job in `.github/workflows/ravintio.yml`
- The `RAVINTIO_REQUIRE_LANGFUSE` switch in the client suite, in both test trees
- A new suite for the job and the switch, in both test trees
- The test docs and the architecture overview

## Out of Scope

- A new package, a package upgrade, a key, or a model call
- The consumer workflow template
- Dependabot updates for the npm lockfile

## Deferred

- Making `eval-langfuse-client` a required check. Until an admin sets it, a red job does not block a merge on GitHub.
