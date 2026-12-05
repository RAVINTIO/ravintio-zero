# Changelog (0000742-plan-batch-guard-pin-rules, 5 Dec 2026)

**Feature:** Plan rules for batches, guard bypasses, and pins
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The plan skill has a new reference, `references/plan-rules.md`, with a row in its Pack Index.
- Units that share a batch and run inline are one unit.
- A requirement that changes a guard or a hook lists its bypass forms, with one acceptance criterion for each.
- The requirement template has a conditional `## Bypass forms` section.
- A new or changed dependency gets a `Pin:` line in the build log. The plan compares the pin with the installed server, and a pin below the latest release states its reason.
- The new suite `test-0000742-req-001-003-plan-rules.sh` checks the rules, the Pack Index row, and the match of the two trees.
- The step pulls in backlog entries 0000681, 0000701, and 0000721.

## Why

Three runs needed rework that a plan rule can prevent.

## Deviations

None.

## Skipped phases

None.
