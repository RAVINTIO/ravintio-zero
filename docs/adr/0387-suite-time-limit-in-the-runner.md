---
title: "ADR 0387: The runner limits each suite with an inline Perl program"
summary: "run-tests.sh stops a suite and its process tree at a time limit, with no new helper file."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0387 - The runner limits each suite with an inline Perl program

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000744-runner-named-suites
**Component:** ravintio-zero
**File:** `docs/adr/0387-suite-time-limit-in-the-runner.md`
**Date:** 2026-12-05T08:33:57Z

## Context

A stuck suite holds a step with no message. macOS has no `timeout` command. `helpers/timeout.sh` sends a signal to one process only, so a child process of the suite keeps running. Many suites copy `run-tests.sh` into a fixture with only some helper files.

## Decision

`run-tests.sh` holds a short Perl program. It starts the suite, and at the limit it lists the process tree with `ps`. It sends `TERM` to the tree, waits 2 seconds, then sends `KILL`. It exits 124 only for a timeout. The default limit is 1800 seconds. The slowest CI shard ran all its suites in 378 seconds, so the default is more than 4 times that.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Use `helpers/timeout.sh` | Exists | Leaves child processes, and fixtures lack the file | A stuck child keeps the runner waiting |
| Put the suite in a new process group | One signal stops the group | The runner must forward every signal, and orphans stay possible | More code for the same result |
| A Node helper file | Easy to read | Breaks fixtures that copy only the runner | Many suites would need edits |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | `run-tests.sh` gains a time limit and suite arguments |

## Consequences

**Positive:**
- A stuck suite fails with its name instead of holding the run.

**Negative:**
- The runner holds Perl code inside a Bash file.

**Risks:**
- A process that leaves the tree survives the limit.

## Related ADRs

- ADR-0344 - related
- ADR-0352 - related
