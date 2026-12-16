# Changelog (0000900-doc-trigger-guards, 16 Dec 2026)

**Feature:** Doc trigger guards
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `docs-check.mjs ship` reads the doc trigger manifests at `HEAD`.
- A doc glob with `**` now matches a file name that holds a line break.
- `ship` prints a name with a control character or line break in escaped form.
- The Ready check blocks a claim that names another PR number (entry 0000804).

## Why

An uncommitted manifest edit or an odd file name could hide a stale doc (entries 0000807 and 0000808). A step reply could also report the wrong PR.

## Deviations

None.

## Validation results

The full pack suite passed in a clean clone: 679 feature and 19 regression suites. The security review found no critical or high issue.

## Skipped phases

None.
