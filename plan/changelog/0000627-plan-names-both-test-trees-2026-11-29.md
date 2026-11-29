# Changelog (0000627-plan-names-both-test-trees, 29 Nov 2026)

**Feature:** Plan lists both test trees for a new test
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The `New test file` cause of the plan's Test impact scan has a `Source copy` sentence. It tells the plan to list the file under `src/ravintio-zero/tests/` as a second write target.
- One suite, `test-0000627-req-001-new-test-source-copy.sh`, checks the sentence, the scan size, and the match of the two trees.
- The architecture overview describes the sentence.
- The step pulls in backlog entries 0000590 and 0000596, which ask for the same change.

## Why

Two earlier steps wrote a new test to `ravintio-zero/tests/` only. CI failed `sync-installed.mjs --check` with `extra: tests/...`. The check skips during an initiative, so the local suite missed it.

## Deviations

- The agent ran units U-1 and U-2 inline and dispatched no subagent, because each unit is one small change.
- The sentence sits on the existing cause line. A new line would break seven suites that cap the scan at 22 lines.

## Validation results

- The new suite and the eleven impact suites pass.
- A clean-clone run of `HEAD` failed only the 3 baseline suites, which the build report lists.

## Skipped phases

None.
