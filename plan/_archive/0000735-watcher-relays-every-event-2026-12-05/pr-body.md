## Summary

- The initiative watcher prints each new event line wherever a step writes it in its build log.
- After ship archives a concurrent step's log, the watcher reads that archived log.
- Cause: the watcher counted the lines it had read. A line inserted above `## Summary` added nothing past that count.

## Key decisions

- ADR-0382: the watcher counts how often it has seen each event text.
- The serial path keeps one such record for each build log heading.

## Validation results

- The new suite passed 55 of 55.
- The baseline passed 588 feature suites and 19 regression suites.
- The full suite did not run locally on the final code. This PR's CI runs it.

## Test plan

- `bash ravintio-zero/tests/test-0000735-req-001-watcher-events.sh`
- A read-only watcher run against the live initiative.

## Acceptance evidence

### Criteria

| Criterion | Suite case | Run outside the suite |
|-----------|-----------|------------------------|
| AC-1: an inserted line prints once | passed | verified in the live run |
| AC-2 and AC-3: four steps, bulleted stop | passed | not verifiable |
| AC-4 to AC-6: archived and restored logs | passed | not verifiable |

### Security

Overall risk is low, with no critical, high, or medium finding. Three findings are low and five are informational.

### For the reviewer

- `gate-write` blocked two writes of scratch files under `.t/`, one in P2 and one in P3. In P2 the unit then ran its commands separately with no log file. In P3 the agent dropped the script. Neither write happened by another route. Backlog entry 0000669 tracks the cause.
- A P2 review found that a later step's repeated line printed nothing on the serial path. This PR holds the fix, a test, and a postmortem.
- `block-forced-add` blocked one closing command that staged a file through a shell variable. The agent reran it with the literal path that the hook asks for.
- Backlog entries 0000754, 0000755, and 0000756 are new.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 484 (run 47467934843) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | primary | 2 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |

