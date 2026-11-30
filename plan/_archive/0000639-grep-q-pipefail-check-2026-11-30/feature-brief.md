---
title: "Feature Brief - Style test for grep -q under pipefail"
summary: "A style test fails on a new pipe into grep -q in a suite that sets pipefail."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Style test for grep -q under pipefail

**Feature ID:** 0000639-grep-q-pipefail-check

## Business Goal

`grep -q` exits at its first match. Under `set -o pipefail`, the writer in `printf ... | grep -q ...` can then fail with SIGPIPE, and the pipeline reports failure. This made the old-name guard fail at random in 0000561. A search finds 61 suites with 110 such lines. A style test must fail on a new hit, and each existing hit must be fixed or listed as reviewed with a reason. Source: backlog entry 0000597.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Style test for a pipe into `grep -q` under `pipefail` | As a maintainer, I run the suite, so that a new `| grep -q` in a suite that sets `pipefail` fails the run. | must-have | 1 |
| Fix or list each existing hit | As a maintainer, I read the existing suites, so that each hit is fixed or listed as reviewed with a reason. | must-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | The pack test suites |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Test suites and the reviewed-exceptions file | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Bash, Node |
| Runtime | Node |
| Framework | none |
| Frontend | none |
| Database | none |
| ORM | none |
| Testing | Shell test suites |
| IaC | none |
| Cloud | none |
| Compute | none |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- A style test in both test trees that scans the suites.
- A conversion of each existing hit that a test can check, so no `grep -q` reads a pipe.
- A reviewed-exceptions file that lists each hit left in place, with a reason.

### Out of Scope
- Pipes into `grep -q` in scripts outside the test suites.
- PowerShell suites, which have no `pipefail`.

### Deferred
Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Run time | The style test runs in under 5 seconds | One solo run |

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`. A new test goes in both test trees.

### Assumptions
- Replacing the `-q` option with an output redirect to `/dev/null` keeps each assertion's result.

## Scenario Paths

**Happy path:** The style test passes when no suite that sets `pipefail` pipes into `grep -q`, apart from the reviewed exceptions.

> A new `| grep -q` line in a suite that sets `pipefail` fails the style test and names the file and line.

**First-run path:** No state exists before the first run.

> The test reads the committed suites and the exceptions file.

**Error / sad path:** An unreadable suite or an exception that matches no line.

> The style test fails with the file name and the reason.

**Cross-session continuity:** None of the check state persists.

> A rerun after an interruption gives the same result.

## Acceptance Criteria

- [ ] A style test fails on a new `| grep -q` in a suite that sets `pipefail`.
- [ ] The change converts each existing hit or lists it as reviewed with a reason.
- [ ] A converted suite gives the same result in a solo run and in a full-suite run.
