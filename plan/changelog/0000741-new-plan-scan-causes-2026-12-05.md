# Changelog (0000741-new-plan-scan-causes, 5 Dec 2026)

**Feature:** New plan scan causes
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The plan's Test impact scan has a `Driver environment` cause. It lists the suites that diff or print the child environment of the driver.
- A `Rule edit` cause greps the tests for `assert_rule {id}` for each edited rule anchor.
- A `New pack folder` cause lists two suites, a README table row, and `README.md` in `## Component Paths`.
- The ten suites that cap the scan size allow 25 lines in place of 22.
- One new suite, `test-0000741-req-001-003-new-scan-causes.sh`, checks the causes, the scan size, and the match of the two trees.
- The architecture overview describes the causes.
- The step pulls in backlog entries 0000665, 0000684, and 0000698.

## Why

Three runs lost time in CI or P2, because the scan missed the suites that their changes broke.

## Deviations

None.

## Validation results

- The new suite and 24 impact suites pass.

## Skipped phases

None.
