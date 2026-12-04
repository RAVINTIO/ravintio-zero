# Build report - 0000661-gate-write-bare-root-filename

**Run speed:** standard

## Phases

| Phase | Agents | Wall clock | Notes |
|-------|--------|------------|-------|
| P0 | 0 | 1 min | Light track, self-confirmed. |
| P1 | 0 | 1 min | Inline. Two units on one file. |
| P2 | 0 | 42 min | Inline TDD for three units. Most of the time was the full suite. |
| P3 | 1 | 34 min | One docs edit subagent. The clean-clone suite ran about 34 minutes. |
| P4 | 0 | not recorded | CI took 327 seconds. |

## Parallelism

None used. Units U-001 and U-002 edit one hook file, so they could not run at once. The baseline run and the full run overlapped for about 33 minutes.

## Self-corrections

- A first draft of the bare-entry rule matched the stripped form of `ravintio-zero/`. `test-gate-write-windows.mjs` failed. The fix marks a bare entry before the slash strip. The plan could not have avoided it.
- ADR 0371 collided with another step at the base merge. The agent renumbered it by hand. Entry 0000693 covers the gap.

## Improvement suggestions

- P0: a fork text of 27 words breaks the prose limit in the log. Filed as entry 0000695.
- P2: run the baseline and the full suite one after the other. A transient failure of `test-0000031-req-001-rename.sh` came during the overlap and did not repeat.

Postmortems: none

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 327 (run 46362573048) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 2 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000661-gate-write-bare-root-filename-2026-11-30.md
