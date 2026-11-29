# Build report - 0000629-pin-update-marker

Run speed: standard.

## Phases

| Phase | Wall clock (min) | Agents | Model tier | Parallel batches |
|-------|------------------|--------|------------|------------------|
| P0 Discovery | 1 | 0 | primary | 0 |
| P1 Plan | 1 | 0 | primary | 0 |
| P2 Implement | 3 | 0 | primary | 0 |
| P3 Validate and Accept | 28 | 1 | primary | 0 |
| P4 Ship | 8 | 0 | primary | 0 |

P3 spent most of its time waiting for the baseline run, which took about 35 minutes under load from other steps.

## Parallelism

None used. Units U-001 and U-002 ran in order, because U-002 describes the finished U-001.

## Self-corrections

0. A stray `cat` held one command open in P2 and the agent stopped it. It changed no artifact, so it counts as no rework.

## Improvement suggestions

- P0: start the baseline run in a call that does not hold the shell, so the notification names the suite and not the commit.
- P2: `build-log-mark.mjs` writes lines before the `## Summary` heading. A hand-written `Done:` line placed earlier in the log then precedes its `RED:` line, and the check fails. Writing every marker with the script avoids it.

## Postmortems

Postmortems: none

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of the initiative fixes all three.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 316 (run 46304385273) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 1 | 0 |

Retrospective: plan/retrospectives/0000629-pin-update-marker-2026-11-29.md
