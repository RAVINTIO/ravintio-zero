---
title: "Feature Brief - The runner runs named suites"
summary: "run-tests.sh runs a list of named suites with the full run's environment and limits each suite's time."
status: "approved"
version: "0.1.0"
---
# Feature Brief - The runner runs named suites

**Feature ID:** 0000744-runner-named-suites

**Source:** backlog entry 0000726, "Run named suites with the runner environment".

## Business Goal

A step runs affected suites in a hand-written loop that does not set what `run-tests.sh` sets. One suite then failed 3 assertions on the temp path limit. One search also stopped responding. A named run through the runner removes the false failures, and a time limit ends a stuck suite.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| named-suites | As a step agent, I name suites to `run-tests.sh`, so that they run as in a full run | should-have | 1 |
| suite-time-limit | As a step agent, I get the name of a suite that passes its time limit, so that a stuck suite does not block the step | should-have | 1 |

## Scope Boundaries

### In Scope

- Suite names as arguments of `run-tests.sh`
- A time limit for each suite in `run-tests.sh`
- The implement skill and the test README

### Out of Scope

- Arguments or a time limit in `run-tests.ps1`

### Deferred

- Nothing deferred

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Time limit margin | The default limit of 1800 seconds is more than 4 times the slowest CI shard | CI job times |

## Acceptance Criteria

- [ ] A named run runs only the named suites, and each gets the environment of a full run.
- [ ] A name that matches no suite stops the run with exit 2 before any suite starts.
- [ ] A suite that sleeps past the limit fails, and the runner names it. This holds in quiet mode too.
- [ ] The runner also stops the child processes of that suite.
- [ ] The default limit is 1800 seconds. `RAVINTIO_SUITE_TIMEOUT` replaces it, and a bad value exits 2.
- [ ] The implement skill tells a step to run named suites through the runner.
