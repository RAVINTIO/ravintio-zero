# Changelog (0000655-route-approval-to-stopped-step, 30 Nov 2026)

**Feature:** Route a human approval to a stopped step
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The roadmap standards hold the rule `rm-approval-route`. The coordinator commits a human approval on the step's `feat/` branch in its worktree before the restart.
- The initiative skill tells the coordinator to commit the approval and never leave it uncommitted.
- A new suite pins both rules in both pack trees. ADR-0368 records the decision.
- Backlog entry 0000687 records that the watcher missed phase events. The agent filed it and did not fix it.

## Why

A step that stopped for an approval never saw the approval PR. An uncommitted `Resolved:` line made auto mode refuse the step. Backlog entry 0000650 asked for one route.

## Deviations

- The agent ran each unit inline with no subagent, because each unit applies agreed text to one file.
- The queue id 0000682 collided with an initiative entry, so the watcher entry took id 0000687.
- The agent logged the RED lines of U-STD and U-SKILL after the edit. The U-TEST failing run covered them.

## Validation results

The new suite passes in both trees. The pack suite in a clean clone shows 549 feature suites and 19 regression suites passed, 0 failed. The security review finds 0 critical and 0 high findings.

## Skipped phases

None.
