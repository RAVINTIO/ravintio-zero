---
title: "ADR 413: Split CI shards by suite weight"
summary: "Both test runners give each suite to the shard with the least recorded time, so the shards finish close together."
status: "proposed"
component: "ravintio-zero"
version: "0.1.0"
---
# ADR-0413 - Split CI shards by suite weight

**Feature:** 0000902-powershell-suites-and-ci-duration
**Component:** ravintio-zero
**File:** `docs/adr/0413-split-ci-shards-by-suite-weight.md`
**Date:** 2026-12-16

## Context

ADR-0284 runs suite k in shard `k mod n`. Suite times differ widely, so one Windows shard takes twice as long as another. Green runs take about 470 to 510 seconds against a target of 420. Each new suite also moves every later suite to another shard.

## Decision

Each runner reads a weights file beside it. `run-tests.sh` reads `shard-weights.tsv`, and `run-tests.ps1` reads `shard-weights-windows.tsv`. Each line holds a suite name and its seconds, and a `default` line covers unlisted suites. The runner takes suites from heaviest to lightest, with ties in run order. Each suite goes to the shard with the least total, and ties take the lowest shard. With no file, every suite weighs the same, so the split equals `k mod n`. The shard count stays 4 for each family, and the 420-second target stays.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Add shards | No new file | More runner minutes, and uneven shards stay | The measured totals fit 4 shards |
| Raise the target | No code change | Weakens a check | The chart bars a widening option |
| Read times from earlier CI runs | No manual update | Needs a cache and a token | It adds permissions to the workflow |

## Affected Components

| Component | Impact |
|-----------|--------|
| ravintio-zero | Both runners and two weights files |

## Consequences

**Positive:**
- The shards finish close together.

**Negative:**
- A person updates the weights when suite times drift.

**Risks:**
- A wrong split could skip a suite. A test asserts that each suite runs once.

## Related ADRs

- ADR-0284 - extends
