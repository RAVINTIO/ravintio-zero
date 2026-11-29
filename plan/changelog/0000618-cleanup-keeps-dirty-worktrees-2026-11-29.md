# Changelog (0000618-cleanup-keeps-dirty-worktrees, 29 Nov 2026)

**Feature:** Cleanup keeps worktrees with unsaved work
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `initiative-cleanup.mjs` runs `git worktree remove` without `--force`. It first checks each step worktree.
- A worktree with uncommitted or untracked files stays, and the script prints `Kept: {path} has uncommitted files`. Ignored files such as `.t/` do not count.
- A worktree with commits that `origin` lacks stays, and the script prints `Kept: {path} has unpushed commits`. A repo with no `origin` remote skips this check.
- A failed git check keeps the folder and prints the error. A folder that git does not read as a worktree stays.
- Two suites cover the paths, one for each requirement, in both test trees.
- The `rm-delivery-cleanup` rule and the delivery line in `docs/architecture-overview.md` name the kept worktrees.

## Why

The script removed every step worktree with `--force`, which drops unsaved files. A step that ended with uncommitted work would lose it at delivery. Backlog entry 0000610 filed the gap.

## Deviations

- The script keeps a branch only when `origin` lacks its commits, and skips the check without an `origin` remote. The 0000581 fixture repos have no remote.
- The agent ran units U-1 and U-2 inline and dispatched no subagent, because each unit is small.

## Validation results

- The two new suites pass, 12 checks each. The 0000581 cleanup suite passes with 28 checks.
- The baseline run on the base commit has 3 failing suites. The baseline file lists all 3 as inherited.
- CI runs the full suite, per the chart decision.

## Skipped phases

None.
