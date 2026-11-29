# Changelog (0000620-scan-cause-anchor-edits, 2026-11-29)

**Feature:** Plan scan cause for anchor edits
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The test impact scan has an `Anchor edit` cause with three greps. The first finds `wc -c` on the edited file. The second finds the files that setup renders into installs. The third finds ratchet suites that count `assert_` lines.
- A new suite checks the cause, the plan skill pointer, and that both trees match.
- Seven suites raise the scan size cap from 21 to 22 lines.
- ADR 0357 records the decision.

## Why

A rule anchor adds bytes and a comment to a file. A run that added about 400 anchors broke byte cap suites. It broke the setup copy of the boot templates. It also broke a ratchet suite. The plan scan had no cause for these consumers. Backlog entry 0000606 filed the gap.

## Deviations

- The agent ran units U-001 to U-004 inline in one tree. It used no subagent, because each unit is one small change.
- The new bullet made the scan 22 lines, so seven suites needed a pin update. The agent logged a `Rework:` line and wrote a postmortem, as the chart requires. Backlog entry 0000666 files the single-helper fix.

## Validation results

- The new suite and the 16 impact suites pass in both trees.
- The full suite runs in CI on the PR.

## Skipped phases

None.
