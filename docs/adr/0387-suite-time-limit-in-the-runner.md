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

`run-tests.sh` holds a short Perl program that starts the suite. At the limit, the program does these steps:

1. Lists the process tree of the suite with `ps`.
2. Sends `TERM` to the tree.
3. Waits 2 seconds.
4. Sends `KILL` to the tree.

The program exits 124 only for a timeout. The default limit is 1800 seconds. The slowest Bash shard in CI ran all its suites in 378 seconds. The default is more than 4 times that.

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
- Without `perl`, the runner sets no time limit.

**Risks:**
- A process that leaves the tree survives the limit.

## Related ADRs

- ADR-0344 - related
- ADR-0352 - related
