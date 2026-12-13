# Changelog (0000880-closing-push-waits-for-the-pipeline-run, 13 Dec 2026)

**Feature:** Closing push waits for the pipeline run
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- Rule `rm-advance-closing-refresh` tells a step to merge the initiative branch, rebuild the shared files, and push once before the closing push. The ship step text repeats it.
- Rule `rm-advance-pipeline-wait` and item 7 name the `pipeline-wait: conflict` line and exit 2.
- `merge-queue.mjs` runs `pipeline-wait.mjs` after every listed check passes. Exit 1 or 2 stops the queue.
- `initiative-run.mjs` runs the same wait with a 60-second limit before it queues an open, green, archived PR. Any other exit keeps the resume rule.
- `MQ_PIPELINE_WAIT_BIN` and `RAVINTIO_PIPELINE_WAIT_BIN` replace the script path for tests.
- ADR-0401 and `docs/architecture-overview.md` describe the waits.

## Why

The check list of a PR can omit the pipeline run. A partial list then let the queue and the driver go on early. Backlog entries 0000812, 0000815, and 0000822 asked for the fix.

## Deviations

- Entry 0000815 had work in place from commit `34d70039`, so this step added only the standards text.
- The agent changed `test-0000622-req-002-queue-green-archived-pr.sh` so its stub `gh` lists `headRefOid`, and logged a `Pin update:` line.
- The test helper `assert.sh` gains a default wait stub for the 17 queue suites.

## Validation results

- 26 touched and pinned suites passed. CI runs the full suite.
- Security review: overall risk low, no critical or high finding.
- `docs-check.mjs check` and `prose-check.mjs check` both exit 0.

## Skipped phases

None.
