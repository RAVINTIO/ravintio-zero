# Changelog (0000624-setup-ignores-initiative-ack, 29 Nov 2026)

**Feature:** Setup ignores the initiative ack in consumers
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `ravintio-zero/.gitignore` holds `plan/.initiative-ack`.
- `setup.sh` and `setup.ps1` append `plan/.initiative-ack` and `plan/.prefix-misses.log` to an existing root `.gitignore` when the file lacks them.
- One suite covers the append in `setup.sh` and the required list in both scripts. ADR 0359 records the decision.

## Why

Nothing ignored `plan/.initiative-ack` in a consumer repo, so a broad `git add plan` could commit the human's ack. Backlog entry 0000604 filed the gap.

## Deviations

- The entry suggests adding the pack's required lines. The plan adds `plan/.prefix-misses.log` too, because the same gap left that log untracked-but-not-ignored.
- The agent ran units U-001 and U-002 inline and dispatched no subagent, because each unit is one small change.

## Validation results

- The new suite and the seven impact suites pass.
- The P0 baseline run result is in the build report.

## Skipped phases

None.
