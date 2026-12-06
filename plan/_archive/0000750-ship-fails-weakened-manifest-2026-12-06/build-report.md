---
title: "Build Report - 0000750-ship-fails-weakened-manifest"
summary: "Assessment of the run from its build log."
status: "active"
version: "0.1.0"
---
# Build Report - 0000750-ship-fails-weakened-manifest

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 4 | sonnet | 65 |
| P3 Validate and Accept | 2 | sonnet | 42 |
| P4 Ship | 0 | primary | 0 when the log closed, before the CI wait |

## Parallelism

P2 ran its subagents in sequence, because each TDD phase reads the one before. The baseline and the P2 full suite ran at the same time. The security review and the docs edit pass ran in one batch in P3.

## Self-corrections

Three `Rework:` lines name REQ-001 and REQ-003:

- A suite fixture could make two commits with one id. A fixture check would have caught it.
- Ship turned itself off on an uncommitted delete of the schema. The P1 bypass list named no schema form, so the P1 gap was avoidable.
- Ship ignored a schema that the branch replaced with a link. The security review found it in P3, and the same P1 gap caused it.

## Suggestions

- P1: ask where a guard reads each input, from a commit or from the working tree. Backlog entry 0000809 files the rule.
- P2: have the test-writer commit two fixture commits with different messages.
- Ship: `id-collisions.mjs` is a module with no command line, and its function fails after a manual rename. The chart decision names it as a command.

## Other events

- `block-forced-add` blocked one commit call that passed a variable to `git add`. The call did not run. The step reran it with literal paths.
- The base merge conflicted on both id counters, the backlog index, and both `component.yml` copies. The step renumbered ADR 0389 to 0391 and four backlog ids by hand.
- The step ran the P2 full suite once and the P3 full suite once, because the P3 fix moved the tree.

## Postmortems

- `plan/postmortems/2026-12-06-guard-read-the-working-tree-for-its-schema.md`

## Inherited failures

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 2 (REQ-003) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 373 (run 47607351609) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | primary | 2 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 3 |

Retrospective: plan/retrospectives/0000750-ship-fails-weakened-manifest-2026-12-06.md
