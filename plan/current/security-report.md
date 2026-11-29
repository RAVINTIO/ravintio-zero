---
title: "Security Report - 0000622-restart-refreshes-stale-worktree"
summary: "Security review of the driver and watcher changes."
status: "active"
version: "0.1.0"
---
# Security Report - 0000622-restart-refreshes-stale-worktree

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|-----------|
| The driver trusts the check list that `gh` returns before it writes `ready` | `ravintio-zero/scripts/initiative-run.mjs`, `greenArchivedPr` | Low | The merge queue still checks the title, the archive, and CI before the merge. The driver requires a non-empty list and a passed state on every entry. |
| `gh` lists at most 100 files, so a `plan/current/` path beyond that stays hidden | `greenArchivedPr` | Low | `merge-queue.mjs` `checkArchived` reads the full tree and stops the merge. |
| The branch name reaches `gh` and `git` | `greenArchivedPr`, `refreshWorktree` | Low | The driver passes each as one argument to `spawnSync`, never to a shell. `FEATURE` validates the feature id first. |
| The `ready` write follows a symlink | `writeReady` | Low | `controlDir` refuses a symlinked area, and `writeReady` refuses a symlinked `ready` file. It writes a temp file with `wx` and renames it. |
| The watcher reads an archive folder by name | `initiative-watch.mjs`, `newestArchived` | Low | The folder name must start with the feature id. The existing symlink refusal stays. |

## Overall risk rating

Low. No critical or high finding.

## Top actions before production

- None. Entry 0000673 tracks a separate queue wait.

## Risk register check

- R-001: the code leaves the risk open by design. The queue guards it.
- R-002: the queue `checkArchived` guards it.
- R-003: the driver stops with the git error.
- R-004: the step updated the pins and logged a `Rework:` line.
