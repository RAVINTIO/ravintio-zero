# Changelog (0000895-p0-start-order-and-baseline-timing, 15 Dec 2026)

**Feature:** P0 start order and baseline timing
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Rule `p0-start-sentinel` says the agent writes `plan/.feature-id`, `plan/.run-mode`, and `plan/.run-speed` each in its own Write call, before any file under `plan/current/`.
- `build-log-check.mjs` has check 15. A `Run mode:` or `Run speed:` line in `plan/current/build-log.md` needs `plan/.run-mode` or `plan/.run-speed`.
- `build-log-check.mjs` has check 16. A `Suite run:` line must read `Suite run: {baseline | P3} ended ({ISO-8601 timestamp}, {minutes} minutes)`.
- Rule `p0-start-baseline`, the P3 test step, and the ship build assessment name the `Suite run:` line.
- `baseline-failures.mjs` strips the ISO-8601 timestamp that starts each line of a CI log. Rule `p0-start-baseline` names the CI route.
- Step 2 of the feature run list in `docs/how-zero-works.md` names the CI log.
- Three new suites pin the checks and the text. Both trees carry each file.
- This step builds backlog entries 0000668, 0000685, 0000714, and 0000790.

## Why

A guard blocked a combined write at P0 start, and a log could hold a run mode with no run file. A slow suite run showed only as a long P3 wall clock. The baseline run added about 34 minutes to a step. These changes fix the order, check the files, log the durations, and let a step read the baseline from CI.

## Deviations

- Entry 0000714 had partial coverage, because rule `p0-start-sentinel` already named the sentinel call. The step added the three run files and the Write tool.
- The first baseline launch wrote into the worktree and `gate-write` blocked it before the design existed. The agent wrote the output to a `/tmp` folder from `mktemp -d`.
- The step ran no full local suite on the branch head. The chart decision row leaves it to CI.

## Validation results

- 22 affected suites passed.
- The baseline run on the base commit passed 665 feature suites and 19 regression suites. It took 34 minutes.
- `docs-check.mjs check`, `docs-check.mjs ship`, `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` pass.
- No critical or high security finding.

## Skipped phases

None
