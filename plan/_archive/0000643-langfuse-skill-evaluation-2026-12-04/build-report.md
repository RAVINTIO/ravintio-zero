# Build report - 0000643-langfuse-skill-evaluation

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (min) |
|-------|--------|------|------------------|
| P0 Discovery | 0 | primary | 3 |
| P1 Plan | 1 | primary | 3 |
| P2 Implement | 4 | primary | 54 |
| P3 Validate and Accept | 3 | primary | 5499 |
| P4 Ship | 0 | primary | 1 |

P3 includes the human stop from 2026-11-30 to 2026-12-04, and the rerun of P1 to P3 for Langfuse v4.

## Parallelism

- P2 ran three units in one batch, then the dependent units.
- P3 ran agents for the security review and the docs edit pass.
- The rerun of P2 ran its three units in order, because each one depended on the client shape before it.

## Self-corrections

| Cycle | Avoidable |
|-------|-----------|
| First P3 security findings on REQ-001, REQ-002, and REQ-005 | Yes. The plan listed no bypass cases for the guard change. |
| Langfuse v4 rejected the version 3 events (REQ-001, REQ-002) | Yes. A check against the registry and the server finds it. |
| Second security findings on REQ-001, REQ-002, REQ-004, REQ-005, and REQ-007 | Yes. A guard change that keeps the old check avoids the guard findings. |

## Suggestions

- P1: check each pinned major against the registry and the target server.
- P3: read the output of the work under test before a live run passes.
- P4: merge the initiative branch before the PR, so id collisions show early.

## Postmortems

- `plan/postmortems/2026-11-30-guard-fix-widened-two-forms.md`
- `plan/postmortems/2026-12-04-old-client-and-silent-upload-failure.md`
- `plan/postmortems/2026-12-04-restore-allowed-new-writes.md`
- `plan/postmortems/2026-12-04-eval-scored-runs-that-built-nothing.md`

Inherited failures: none

## Open items

- No live brief run built anything, so the live scores measure no skill. Backlog entry 0000722 holds the runner fault.
- Nobody has checked the traces in the Langfuse web page.
- `docs/langfuse-local-install.md` needs a doc manifest of type how-to. Step 31 adds doc manifests.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 3 (REQ-001) | 2 | breach |
| `Blocked:` stops | 1 | 1 | ok |
| Mid-pipeline design changes | 1 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 422 (run 47269673564) | 420 | breach |

Breaches: 2. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | primary | 6 | 0 |
| docs | inline | 1 | 0 |
| docs | primary | 1 | 0 |
| test | inline | 1 | 0 |
| unclassified | unclassified | 0 | 10 |

Retrospective: plan/retrospectives/0000643-langfuse-skill-evaluation-2026-12-04.md
