---
title: "Retrospective: 2026-12-05 - The status script warns about uncommitted entries"
summary: "The step shipped the warning and the helper. Guard blocks in dispatched units and a long baseline run slowed it."
status: "open"
---
# Retrospective: 2026-12-05 - The status script warns about uncommitted entries

> Blameless: a cause names a gap in a process, check, standard, or tool.

**Mode:** run
**Subject:** 0000739-status-warns-uncommitted-entries
**Date:** 2026-12-05

## Summary

The step shipped the status warning and the renumber helper in PR 315, with no `Blocked:` stop. It logged two rework lines.

## What helped

- A dispatch prompt that fixed the exact output lines gave REQ-001 green code on the first attempt (build log `GREEN: REQ-001`, commit `33bf9633`).
- The 131 touched suites ran in about 8 minutes and passed. CI then passed the full suite (build log P2 `Tests run:` line, CI run 47483079783).
- A review in a fresh context found raw paths in the output before the security review ran (postmortem `2026-12-05-blocked-line-printed-absolute-paths.md`).

## What slowed the work

- The baseline run started at 04:21 and ended after 05:06, beside the suites of other steps. P3 waited for it (build log P0 and P3). Backlog 0000668 already covers this.
- `block-forced-add` blocked a command in four dispatched units (build log `Hook block` lines).
- The step edited marker lines in the build log by hand, and some landed out of order (commit `bceb1288` and later log edits).
- The longest CI run took 484 seconds, over the 420 second threshold (`build-report.md`). The record holds no cause for it.

## Keep

- Fix the exact output contract in each test and code dispatch prompt (build log `GREEN: REQ-001`).

## Change

- Give dispatched units a supported way to build scratch repos (build log `Hook block` lines).
- Let the mark script write every marker kind (commit history of the build log).

## Actions

| Change | Owner | Lives in | Verified by | Filed as |
|--------|-------|----------|-------------|----------|
| A scratch repo helper for dispatched units | pack maintainer | `ravintio-zero/tests/helpers/` | a suite for the helper | 0000779 |
| Progress lines from the mark script | pack maintainer | `ravintio-zero/scripts/build-log-mark.mjs` | a suite for the new kinds | 0000780 |
