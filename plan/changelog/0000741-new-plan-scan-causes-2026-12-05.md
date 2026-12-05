# Changelog (0000741-new-plan-scan-causes, 5 Dec 2026)

**Feature:** New plan scan causes
**Version:** set by the merge queue at merge
**PR:** 314

## What changed

- The plan's Test impact scan has a `Driver environment` cause. It lists the suites that diff or print the child environment of the driver.
- A `Rule edit` cause greps the tests for `assert_rule {id}` for each edited rule anchor.
- A `New pack folder` cause lists two suites to check. It asks for a folder row in the README pack table. It also lists `README.md` in `## Component Paths`.
- The ten suites that cap the scan size allow 25 lines in place of 22.
- The new suite `test-0000741-req-001-003-new-scan-causes.sh` checks these points:
  - the causes
  - the scan size
  - the match of the two trees
- The architecture overview describes the causes.
- The step pulls in backlog entries 0000665, 0000684, and 0000698.

## Why

Three runs lost time in CI or P2. The scan missed the suites that their changes broke.

## Deviations

- The ship docs check asked for an update to `docs/how-zero-works.md`, which the plan did not list. Step 6 of that doc says that the execution plan holds the tests at risk.
- Sibling merges put the PR in conflict on shared backlog files. The step merged the initiative branch three times. Its new backlog entry is 0000774.

## Validation results

- The baseline run of the base commit passed 588 feature suites and 19 regression suites.
- The new suite and 24 impact suites pass in a clean clone.
- The step left the full run on `HEAD` to CI.

## Skipped phases

None.
