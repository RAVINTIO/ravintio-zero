# Changelog (0000887-plan-scan-causes-for-anchors-and-living-docs, 15 Dec 2026)

**Feature:** Plan scan causes for anchors and living docs
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `test-impact-causes.md` holds five extended causes. Both trees carry the same file.
- `piv-cause-anchor-edit` says a new anchor goes after the last bullet of the rule above it. It also says to grep for `assert_rule {enclosing id}` when an anchor sits inside an anchored rule.
- `piv-cause-reference-edit` says to grep for `orch_section` with each edited heading. It also says to grep for suites that count an added row or item.
- `piv-cause-new-test-file` lists `test-0000314-req-003-suite-keeps-step-logs.sh`.
- `piv-cause-diff-reader` has a sub-label `Git in a caller's repo`. It asks for a test with an embedded bare repository.
- `piv-cause-fixture-pinned` has a sub-label `Living doc edit`. It asks for a grep of the tests for each edited file under `docs/`.
- A new suite pins the six changes. ADR-0405 records the design.
- Step 6 of `docs/how-zero-works.md` says the P1 plan lists at-risk tests.
- This step builds backlog entries 0000757, 0000762, 0000768, 0000783, 0000784, and 0000849.

## Why

A P2 full run found suites that the plan scan missed. Each miss cost a rework loop. The new greps put those suites in the plan.

## Deviations

- Entry 0000784 asked for a higher scan cap and a new cause. The chart says to widen no check. The step kept the cap at 25 and folded the new causes into existing bullets.
- The plan merged the test unit and the edit unit into one unit, U1.

## Validation results

- The full clean-clone suite passed with 654 suites. The base commit passed with 653.
- 22 affected suites passed.
- Security review: overall risk low, two informational findings.
- `docs-check.mjs check`, `prose-check.mjs check`, `pack-facts.mjs --check`, and `sync-installed.mjs --check` pass.

## Skipped phases

None
