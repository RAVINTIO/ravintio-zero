---
title: "Verification report - 0000735-watcher-relays-every-event"
summary: "What ran, what the watcher printed, and the outcome for each acceptance criterion."
---
# Verification report - 0000735-watcher-relays-every-event

## What ran

1. The new watcher ran with `--once --since-lines 0` and read-only against the live initiative run, from 02:20 UTC on 2026-12-05.
2. The same watcher then ran live against that run for 8 minutes, until the background time limit stopped it as planned. Four real steps were running.
3. The suite `test-0000735-req-001-watcher-events.sh` runs the watcher in the background against fixtures. It passed 55 of 55.

## Observed in the live run

| Event the watcher printed | Where the step wrote the line | Result |
|---------------------------|-------------------------------|--------|
| 02:24 `step 3: Complete: P2` | line 110 of the step 3 build log, with no `## Summary` heading | printed once |
| 02:26 `step 1: Complete: P2` | line 103, above `## Summary` at line 125 | printed once |
| 02:26 `step 5: Complete: P2` | line 108 of the step 5 build log | printed once |

Step 1 wrote its line above `## Summary`. The old watcher read only past its line count, so this position caused the miss.

## Criteria

| Criterion | Method | Outcome |
|-----------|--------|---------|
| AC-1: an inserted line prints once | Live run, step 1 line above `## Summary` | verified |
| AC-2: four steps, two with bulleted lines | The live run had four steps, but not every step wrote a line in the window. Only the suite fixture covers the full case. | not-verifiable outside the suite |
| AC-3: a bulleted `Blocked:` line prints once | Only the suite fixture covers it. No live step blocked. | not-verifiable outside the suite |
| AC-4: new events after the log moves | Only the suite fixture covers it. No live step archived in the window. | not-verifiable outside the suite |
| AC-5: another feature's archive stays unread | Only the suite fixture covers it. | not-verifiable outside the suite |
| AC-6: a restored log repeats nothing | Only the suite fixture covers it. | not-verifiable outside the suite |

AC-2 to AC-6 each have a passing suite case that runs the real watcher.

## Hook block

At 02:20 UTC `gate-write` blocked a write of a replay script to `.t/replay.mjs` in the step scratch folder. The script would have replayed the 0000613 logs. The agent wrote it by no other route. The read-only live run replaced it. Backlog entry 0000669 tracks the hook behaviour.

## Pre-existing behaviour seen

The live run printed two step 3 `Scope Lock` lines that only quote `Blocked:`. A step then added code marks to them, and the watcher printed the new text once more. The old watcher also treats any line with `Blocked:` as an event.
