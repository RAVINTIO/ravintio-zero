---
title: "Feature Brief - Ship order and one full suite run"
summary: "Fix the ship docs check order, name proof output for live runs, and reuse one full suite run."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Ship order and one full suite run

**Feature ID:** 0000747-ship-order-and-suite-reuse

Built from backlog entries 0000723, 0000729, and 0000730 by step 14 of initiative 0000733.

## Business Goal

Stop three faults in the late phases of a run. Ship fails its own docs check on a fresh ADR. A live run passed on an exit code while it built nothing. A step runs the full suite more often than it must, at about 30 minutes a run.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| ADR index order | As a step agent, I index the run's ADRs before the ship docs check, so that the check passes on a fresh ADR | should-have | 1 |
| Live-run proof | As a human at a live-run stop, I see which output proves the run did its work, so that an exit code alone never passes | should-have | 1 |
| Suite reuse | As a step agent, I reuse the P2 full suite run in P3 when the tested tree has not moved, so that the step saves a run | should-have | 1 |

## Target Architecture

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | Phase skills and pack scripts |

## Stack

Markdown skills, Node.js ESM scripts with no new packages, and Bash test suites. CI is GitHub Actions. Build target is local.

## Scope Boundaries

### In Scope
- Ship accepts the run's ADRs and indexes them before `docs-check.mjs ship`.
- P3 names one proof output for each live-run stop and reads it before it passes the stop.
- P3 reuses the P2 full suite run when a script confirms that the tested tree has not moved.

### Out of Scope
- The P0 baseline run
- CI jobs
- Running named suites, which step 11 builds
- The changelog path clash in entry 0000781

### Deferred
- None.

## Acceptance Criteria

- [ ] In the ship skill, the rule that accepts and indexes ADRs sits before the docs check rule.
- [ ] The validate skill requires a named proof output for each live-run stop, read before the stop passes.
- [ ] `clean-clone-test.mjs` prints the commit it tests and the command it runs.
- [ ] A new script exits 0 only for a finished full-suite run whose tested tree matches `HEAD` outside `plan/current/`.
- [ ] The script exits 1 with a reason in every other case.
- [ ] The implement skill runs its full suite in a clean clone, and the validate skill reuses that run only on exit 0.
