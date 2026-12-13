# Changelog (0000881-queue-check-reads-and-recovery, 13 Dec 2026)

**Feature:** Queue check reads and recovery
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `merge-queue.mjs` lists the runs of the PR head when no check appears. If every run reads `queued`, it pushes one empty commit and waits again, once. The second stop names the held run ids.
- The queue reads the run conclusion when a listed check stays pending past `MQ_PENDING_MS`. A head whose runs all completed with `success` counts as passed, and the pipeline wait still runs.
- A new `billing-failure.mjs` finds a GitHub Actions billing failure in check annotations. The queue and `initiative-activate.mjs` quote the GitHub message in their stop line.
- `initiative-run.mjs` commits uncommitted tracked changes of a step worktree before the restart merge and prints a `Saved:` line.
- The roadmap standards rule `rm-queue-reads-runs`, the architecture overview, ADR-0402, and ADR-0403 describe the behaviour.

## Why

GitHub held CI runs in `queued` for 4.5 hours and stopped an initiative. A check stayed in progress after its run completed. A billing failure showed only as a generic stop. A restart stopped a step that held uncommitted tracked changes. Backlog entries 0000855, 0000678, 0000689, and 0000827 asked for the fixes.

## Deviations

- The step pins `test-0000464-req-001-002-queue-branches.sh` to copy `billing-failure.mjs` into its queue stub, and logged a `Pin update:` line.
- The rule for the step to name a billing failure lives in the roadmap standards. No skill text changed.

## Validation results

- 170 suites that name the changed files ran. 169 passed. `test-0000031-req-001-rename.sh` failed because step scratch held clean clones that name the old folder. CI runs the full suite.
- Security review: overall risk low, no critical or high finding.
- `docs-check.mjs check` and `prose-check.mjs check` both exit 0.

## Skipped phases

None
