---
title: "Acceptance Evidence - 0000749-hook-rejects-ready-without-file"
summary: "Checks, security findings, and execution evidence for the Ready check."
status: "active"
version: "0.1.0"
---
# Acceptance Evidence - 0000749-hook-rejects-ready-without-file

## Checks

| Check | Result |
|-------|--------|
| Requirement coverage | 18 of 18 criteria hold a test and a hand trigger |
| `prose-check.mjs check`, `pack-facts.mjs --check`, `sync-installed.mjs --check`, `docs-check.mjs check` | clean |
| Node syntax check | clean |
| Archetype gates | none installed |
| Affected suites in a clean clone | 90 passed, 0 failed |
| Baseline on the base commit | 603 feature suites and 19 regression suites passed |
| Full suite on this branch | not run locally, because the chart leaves it to CI |
| Self-correction cycles in P3 | 0 |

## Security

No critical or high finding. One medium finding stays open: the hook runs in advisory mode, so a broken hook lets a reply pass. See `plan/current/security-report.md`.

## Execution

The agent ran the hook through `guard-run.mjs`, as setup wires it. All 18 criteria behaved as written. No live Claude Code session ran the new hook. The claim that the host honours the `block` decision: unverified (docs only).

## Docs edit pass

One cycle changed `docs/architecture-overview.md`, `docs/dependency-graph.md`, and the changelog. `prose-check.mjs` exited 0.

## For the human

- After setup copies the hook, a step session that claims `Ready:` with no ready file cannot end on that reply.
- `plan/backlog/0000797-ready-claim-pr-number-unchecked/` records that the hook does not compare PR numbers.
