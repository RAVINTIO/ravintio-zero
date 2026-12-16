# Changelog (0000902-powershell-suites-and-ci-duration, 16 Dec 2026)

**Feature:** PowerShell suites and CI duration
**Version:** set by the merge queue at merge
**PR:** #364

## What changed

- Both test runners split shards by recorded suite time (ADR-0413).
- A `setup.ps1` crash in a test now prints its exit code and the PowerShell version.
- The workflow declares the `eval-langfuse-client` check name.
- Closes backlog entries 0000672, 0000679, 0000758, and 0000817.

## Why

Uneven shards kept a green CI run above the 420-second target.

## Deviations

- The unit ran inline, although it changes several files.

## Validation results

- Full suite: 703 passed, 0 failed.
- Security: one High finding, fixed in the run.
- CI, three attempts: 436, 402, and 371 seconds. A fourth run took 475 seconds, with one Windows shard at 463 (entry 0000933).
- After delivery, a repository admin adds `eval-langfuse-client` to the required checks.

## Skipped phases

None.
