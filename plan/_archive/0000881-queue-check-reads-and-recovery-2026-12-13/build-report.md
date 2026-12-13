# Build report - 0000881-queue-check-reads-and-recovery

**Run speed:** standard

## Phases

| Phase | Wall clock (minutes) | Agents | Model tier |
|-------|----------------------|--------|------------|
| P0 Discovery | 3 | 0 | primary |
| P1 Plan | 2 | 0 | primary |
| P2 Implement | 15 | 0 | primary |
| P3 Validate and Accept | 2 | 0 | primary |
| P4 Ship | 12 | 0 | primary |

## Parallelism

No phase used parallelism. The plan put U1 and U3 in one batch, but the agent built them in turn in one context. The artifacts were small and shared one context, so a dispatch would have cost more than it saved.

## Self-corrections

- The queue stub in `test-0000464-req-001-002-queue-branches.sh` lacked `billing-failure.mjs`. A pin update fixed it. The failure was avoidable, because the plan's test impact scan could have listed the stub's import copy.
- The closing refresh found a merge with step 7. ADR 0402 collided and moved to 0404. The architecture overview also passed its word limit by 3 words. Both were unavoidable while steps run at once.

## Improvement suggestions

- P1: Add the stub-copy case to the test impact causes, so a new import in a script lists the suites that copy its imports.
- P3: Start the baseline run before other sessions fill the suite slots. This run waited more than 17 minutes and never produced a baseline.
- P4: A CI run of 565 seconds breached the 420-second workflow threshold. The Windows shards took up to 8 minutes.

## Inherited failures

Inherited failures: none. The baseline run did not finish, so `baseline-failures.md` holds `None.` and says so.

## Postmortems

Postmortems: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 565 (run 49115175956) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | primary | 3 | 0 |
| docs | primary | 1 | 0 |

Retrospective: plan/retrospectives/0000881-queue-check-reads-and-recovery-2026-12-13.md
