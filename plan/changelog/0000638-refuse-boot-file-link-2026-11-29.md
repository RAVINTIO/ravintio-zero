# Changelog (0000638-refuse-boot-file-link, 29 Nov 2026)

**Feature:** Setup refuses a link at a boot file path
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `setup.sh` and `setup.ps1` refuse a link at the boot file path (`CLAUDE.md` or `AGENTS.md`). The check covers the regenerate write and the override append. Setup prints `! Refused: {file} is a link, boot file not written`, skips both writes, and exits 0.
- One suite per shell covers a valid link, a broken link with an override, and a plain file. Each suite sits in both test trees.
- ADR-0365 records the decision. The architecture overview and the decisions index describe it.

## Why

A link at a boot file path sent the boot content to the link target. Entry 0000592 filed the gap from the security report of 0000551, which covered only the writing style outputs.

## Deviations

- The agent ran units U-001 and U-002 inline and dispatched no subagent, because each unit is one script and one suite.
- The marker line for the U-002 RED run carries a time after the run, because the agent wrote it after GREEN.
- The agent left the full local suite to CI, as the chart decision row allows.

## Validation results

- The new suites pass: 16 in the shell suite and 13 in the PowerShell suite.
- The five impact suites pass.
- The P0 baseline on the base commit fails three suites that the chart already names. No new failure.

## Skipped phases

None.
