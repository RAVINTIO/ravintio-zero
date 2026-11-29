# Build report - 0000622-restart-refreshes-stale-worktree

Run speed: standard.

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 2 |
| P2 Implement | 0 | primary | 19 |
| P3 Validate and Accept | 1 | primary | 17 |
| P4 Ship | 0 | primary | 19 |

## Parallelism

None applied. U-1 and U-2 edit the same script. The plan batched U-1 with U-3, but the units were small, so the agent ran every unit inline.

## Self-corrections

2. Both came from a pin the scan did not name.

- The watcher pins `heartbeat: step N,` needed an update. The plan could have named the pinned text.
- A CI shard failed because a header comment pushed text past line 200 of the driver. A scan cause for line-range pins would have found it. Entry 0000676 files that cause.

## Suggestions

- P0: the baseline run died once because the launch put it in a subshell. Start it as the background command itself.
- P1: the Output order cause could name the pinned prefix of each changed line.
- P3: run the suites that read `sed -n` ranges of an edited script before the push.

## Postmortems

- `plan/postmortems/2026-11-29-heartbeat-pins-in-watcher-suites.md`
- `plan/postmortems/2026-11-29-driver-header-line-pin.md`

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of the initiative fixes these three.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-002) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 419 (run 46310730833) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 3 | 2 |
| docs | inline | 1 | 0 |
Retrospective: plan/retrospectives/0000622-restart-refreshes-stale-worktree-2026-11-29.md
