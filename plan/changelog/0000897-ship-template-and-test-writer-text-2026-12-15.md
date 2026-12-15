# Changelog (0000897-ship-template-and-test-writer-text, 15 Dec 2026)

**Feature:** Ship, template, and test writer text
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- An initiative step commits the CI duration marker to `plan/current/build-log.md` before the archive.
- Ship Step 4 commits `plan/current/` changes before it removes the folder.
- A version bump now needs its `component.yml` under `## Component Paths`.
- A number or time input states a lower and an upper bound, with a case past each.
- The test writer covers each `Input Validation` line, or names it in a comment.
- The iteration log is now `plan/changelog/{feature-id}-{date}-iteration.md`.

## Why

Each gap caused a failed command, a design change, a lost record, or an untested rule.

## Deviations

None.

## Validation results

A clean clone ran the full suite with 674 feature suites and 19 regression suites passing.

## Skipped phases

None.
