# Changelog (0000634-fast-baseline-command, 29 Nov 2026)

**Feature:** Named fast baseline command
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `product.yml` takes an optional `baselineCommand` key.
- `scripts/baseline-command.mjs` prints that command, or the pack suite command when the key is absent. A blank value exits 1.
- The P0 baseline rule, the P2 full suite rule, and the P3 test step run the printed command. P0 falls back to the pack suite when the script exits 1.
- The product template and the testing standard describe the key. ADR-0365 records the decision.

## Why

A consumer repo with 425 suites spent about 2 hours on the P0 baseline, and CI never ran that suite. Backlog entry 0000603 asked for a named command.

## Deviations

- The agent ran units U1, U2, and U3 inline with no subagent, because each unit is small.
- The agent reviewed the changed docs inline and dispatched no docs edit subagent.
- The agent ran the 18 impact suites in a clean clone. CI runs the full suite, per the chart decision on the tool time limit.

## Validation results

- The 2 new suites and 16 impact suites pass in both trees.
- The P0 baseline run on the base commit shows the 3 known failures and no others.
- The agent verified all 7 acceptance criteria. The security review finds 0 critical and 0 high findings.

## Skipped phases

None.
