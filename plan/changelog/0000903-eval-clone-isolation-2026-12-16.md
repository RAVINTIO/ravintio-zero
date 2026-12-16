# Changelog (0000903-eval-clone-isolation, 16 Dec 2026)

**Feature:** Eval clone isolation
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Each eval brief clone now holds the pack of `--ref`. A brief scores 0 if setup fails or the skill under test differs.
- The runner stops the process group of each brief before it reads results, also on a signal.
- Setup and each brief get listed variables only. `--pass-env {name}` adds one.

## Why

An eval score did not measure the skill under test. A brief also kept processes and variables that it did not need.

## Deviations

- The runner now commits the clone after setup, and checks run state before setup.
- The runner also stops briefs on `SIGHUP` and `SIGQUIT`.

## Validation results

The full suite passed with 685 feature suites and 19 regression suites. No model call ran.

## Skipped phases

None
