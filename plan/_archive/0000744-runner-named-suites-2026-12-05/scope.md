---
title: "Scope - runner-named-suites"
summary: "In and out of scope for named suite runs and the suite time limit."
status: "active"
version: "0.1.0"
---
# Scope - runner-named-suites

**Feature:** 0000744-runner-named-suites
**Version:** 0.199.0

## In Scope

- Suite names as arguments of `run-tests.sh`
- A time limit for each suite that `run-tests.sh` runs, including the `.ps1` suites it runs with `pwsh`
- The implement skill rule, the test README, and the living docs

## Out of Scope

- Arguments or a time limit in `run-tests.ps1`
- CI workflow changes
- Suite speed

## Deferred

Nothing deferred.
