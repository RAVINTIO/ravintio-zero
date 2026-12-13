---
title: "Feature Brief - Queue check reads and recovery"
summary: "The merge queue recovers held runs, reads run conclusions, and names billing failures. A restart keeps uncommitted tracked changes."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Queue check reads and recovery

**Feature ID:** 0000881-queue-check-reads-and-recovery

## Business Goal

An initiative stops today when GitHub holds CI runs in `queued`, when a check stays in progress after its run completed, or when a billing failure stops every job. A restart also stops a step that holds uncommitted tracked changes. Each stop needs a human, so unattended initiatives halt. This step lets the queue recover from the first two, names the third, and keeps the work in the fourth.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Queue recovers held runs (0000855) | As the queue, I push one empty commit when each run of the head commit stays `queued`, so that the checks start. | must-have | 1 |
| Queue reads the run conclusion (0000678) | As the queue, I read the conclusion of the workflow run when a check stays pending past a limit, so that a completed passing run counts as passed. | must-have | 1 |
| Billing failure named (0000689) | As the human, I read a `Blocked:` line that names a GitHub Actions billing failure and quotes the message, so that I know the cause. | should-have | 1 |
| Restart keeps tracked changes (0000827) | As the driver, I commit uncommitted tracked changes before the restart merge, so that the merge runs and the changes stay. | should-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| `ravintio-zero` | component-pack | existing | Scripts `merge-queue.mjs`, `initiative-activate.mjs`, `initiative-run.mjs`, and one new helper for billing failures |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Pack scripts and tests | `ravintio-zero` | none |

### Integration Points

| From | To | Method | Contract |
|------|-----|--------|----------|
| `merge-queue.mjs` | GitHub | `gh run list`, `gh api` | Existing `gh` CLI calls only |

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node.js ESM scripts, bash tests |
| Testing | Bash suites with a fake `gh` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- A held-run recovery in the queue wait, once per wait.
- A pending-past-limit read of the run conclusion in the queue wait.
- A helper that finds a billing failure message, used by the queue and the activate script, and a rule that tells a step to name it.
- A restart merge that commits uncommitted tracked changes first.

### Out of Scope
- Any change to a guard, hook, or check that lets more forms pass.
- Rerunning a workflow with `gh run rerun`.
- A new billing check outside the queue, the activate script, and the step rule.

### Deferred
- None.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Wait time | The held-run recovery adds at most one extra `MQ_NOCHECKS_MS` wait | Queue test with a fake `gh` |

## Constraints and Assumptions

### Constraints
- Every git and gh call takes an argument array.
- The queue never rewrites pushed history. The empty commit adds to the branch.
- Each edit lands in `src/ravintio-zero/` and mirrors to `ravintio-zero/`.

### Assumptions
- `gh run list --commit {sha} --json databaseId,status,conclusion,name` is available. Impact if wrong: the queue falls back to the old stop.

## Scenario Paths

**Happy path:** The queue pushes the version commit, GitHub lists no check, every run of the head reads `queued`, the queue pushes one empty commit, new runs start, and the merge goes on.

> The first wait passes with checks, or the recovery runs once and the second wait passes.

**First-run path:** No prior state exists. The recovery flag lives in the wait call and resets for each wait.

> Not applicable.

**Error / sad path:** The second wait also lists no check, so the queue stops and names the held run ids. A billing failure stops the queue with the GitHub message quoted.

> Stops are plain `Blocked:` lines.

**Cross-session continuity:** The empty commit sits on the PR branch. A rerun of the queue sees the new head and carries on.

> No partial write beyond one commit.

## Acceptance Criteria

- [ ] A fake `gh` that reports only `queued` runs leads to one empty commit and a second wait. A second failure names the held run ids.
- [ ] A check pending past `MQ_PENDING_MS` with every run `completed` and `success` counts as passed.
- [ ] A queue, activate, or step stop caused by a billing failure names it and quotes the GitHub message.
- [ ] A restart with an uncommitted tracked edit ends with the edit committed on the step branch, the tip merged, and a printed outcome.
- [ ] No guard, hook, or check passes a form it blocks today.
