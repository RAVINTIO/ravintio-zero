# Build report - 0000634-fast-baseline-command

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock |
|-------|--------|-----------|------------|
| P0 Discovery | 0 | primary | 1 minute |
| P1 Plan | 0 | primary | 2 minutes |
| P2 Implement | 0 | primary | 2 minutes |
| P3 Validate and Accept | 0 | primary | 26 minutes |
| P4 Ship | 0 | primary | not recorded |

## Parallelism

The agent dispatched no subagent. Units U1 and U2 shared one batch in the plan and ran one after the other inline, because each unit is small.

## Self-corrections

- One rework on REQ-002. CI found two suites that pin old skill wording. The plan scan could have avoided it, so the failure was avoidable.

## Improvement suggestions

- P1: the Test impact scan lists suites that read a rule by id. Backlog entry 0000682 files it.

Postmortems: plan/postmortems/2026-11-29-plan-scan-missed-rule-pinning-suites.md

Inherited failures:

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of the initiative fixes all three.

Retrospective: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-002) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 0 | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |
