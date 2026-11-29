# Changelog (0000614-step-temp-variable, 29 Nov 2026)

**Feature:** Step scratch uses RAVINTIO_STEP_TMP
**Version:** set by the merge queue at merge
**PR:** pending, updated at Step 9

## What changed

- The driver sets `RAVINTIO_STEP_TMP` to `{worktree}/.t` for each step session.
- `run-tests.sh` makes its run folder under `$RAVINTIO_STEP_TMP` if it names an existing folder. It sets `GIT_CEILING_DIRECTORIES` to the run folder.
- `require_workspace` in `helpers/assert.sh` stops a suite when `mktemp` returns nothing. `commit_workspace_pack`, 19 `make_workspace` helpers, and both copies of `test-0000034-req-001` call it.
- The implement skill, the testing standards, the roadmap standards, ADR-0352, the decisions index, and the architecture overview name the variable.
- Five new suites, `test-0000614-req-001` to `req-005`, in both test trees.

## Why

Claude Code's Bash tool replaces `TMPDIR`, so the private `.t` folder went unused. A failed `mktemp` on 2026-11-26 let suites commit fixtures into two step branches.

## Deviations

The ADR-0352 revision moved from unit U5 into U4, because the REQ-004 test checks it. The execution plan reflects this.

## Validation results

All five new suites and 37 related suites pass. The baseline holds 4 inherited failures. CI runs the full suite.

## Skipped phases

None.
