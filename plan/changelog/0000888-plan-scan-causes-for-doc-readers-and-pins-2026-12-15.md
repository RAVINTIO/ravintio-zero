# Changelog (0000888-plan-scan-causes-for-doc-readers-and-pins, 15 Dec 2026)

**Feature:** Plan scan causes for doc readers and pins
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The `Living doc edit` cause in `test-impact-causes.md` also lists suites that read the doc's `limits` and each edited rule anchor in `how-zero-works-trace.tsv`.
- A `Line window` cause lists suites that read a fixed line range of an edited file with `sed -n` or `head -`.
- A `Discovery rule` cause compares a new test file with `is_known_file` in `run-tests.sh`.
- A new rule `plan-human-stop-edits` in `plan-rules.md` lists the edits for each answer to a planned human stop. The Pack Index row names the trigger.
- The P3 test step says to run a full suite that can pass the task time limit detached.
- A new suite pins the text. The scan still holds 25 lines and the plan `SKILL.md` holds 213 lines.
- This step builds backlog entries 0000828, 0000856, 0000864, 0000676, and 0000700.

## Why

CI found suites that the plan scan never listed. They read a doc's limits, a line window, a doc by heading, or the runner's discovery rule. The scan now names them before P2 starts.

## Deviations

- Entry 0000856 asks to grep fixed line windows and 0000676 asks for a `sed -n` cause. Both share one `Line window` cause.
- The two doc-reader entries 0000864 and 0000828 share one extension of the `Living doc edit` cause.

## Validation results

- The new suite and 16 affected suites passed.
- The full suite in a clean clone passed: 664 passed, 0 failed.
- `docs-check.mjs check`, `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` pass.

## Skipped phases

None
