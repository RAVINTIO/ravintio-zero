# Changelog (0000637-empty-input-criterion, 2026-11-29)

**Feature:** Empty-input prompt in the requirement template
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `requirement.template.md` has a new comment under `## Acceptance Criteria`. It asks the author for one criterion on the empty list of each list output. The rule anchor is `piv-template-empty-input`.
- One suite, `test-0000637-req-001-empty-input-prompt.sh`, checks the prompt. `docs/architecture-overview.md` names it.

## Why

In a consumer repo, `ccl restore` printed a blank first line for a job with no sessions. No criterion named the empty list, so no test ran that case. P3 found the defect. Backlog entry 0000602 filed the gap.

## Deviations

- `gate-write` blocked a write to `.t/` while no design existed. The baseline run started after the design, and the design lists `.t/`.
- The agent ran all three units inline and dispatched no subagent, because each unit is one small change.

## Validation results

- The new suite and the 8 impact suites pass.
- The base run passed 535 feature suites and failed 3. The 3 failures also fail on the base. The full suite on the change runs in CI.

## Skipped phases

None.
