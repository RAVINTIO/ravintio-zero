---
title: "Verification Report - 0000618-cleanup-keeps-dirty-worktrees"
summary: "Execution evidence for the acceptance criteria of REQ-001 and REQ-002."
---
# Verification Report - 0000618-cleanup-keeps-dirty-worktrees

## Set-up

The step needs no service. The agent ran the two new suites in the installed tree and in the source tree. It also ran the script by hand in a scratch repo that held two worktrees, one with an untracked file.

## Criteria

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1: an uncommitted file keeps the worktree | Ran `test-0000618-req-001-keep-uncommitted-worktrees.sh`. Ran the script in a scratch repo with an untracked file. | verified | The suite exits 0 with 12 passed. The script printed `Kept: plan/.initiative-worktrees/step-1 has uncommitted files` and `git worktree list` still showed it. |
| REQ-001 AC-2: an ignored file does not keep the worktree | Same suite, with a file under `.t/`. | verified | The script printed `Removed:` for the worktree and the folder was gone. |
| REQ-001 AC-3: a failed git check keeps the folder | Same suite, with a plain folder under `plan/.initiative-worktrees/`. | verified | The folder stayed and a `Kept:` line named it. |
| REQ-002 AC-1: an unpushed commit keeps the worktree | Ran `test-0000618-req-002-keep-unpushed-worktrees.sh` with a bare `origin`, with and without an upstream. | verified | The suite exits 0 with 12 passed. Both worlds printed `has unpushed commits`. |
| REQ-002 AC-2: a clean, pushed worktree goes | Same suite, after a push. | verified | The folder was gone and `git worktree list` showed one line. |
| REQ-002 AC-3: a repo with no origin skips the check | Same suite, and the 0000581 suite, whose repos have no `origin`. | verified | The worktree was removed. The 0000581 suite exits 0 with 28 passed. |
| U-2: the docs name the kept worktrees | Searched both `roadmap-standards.md` copies and `docs/architecture-overview.md` for `Kept:`. Ran `test-0000581-req-005-delivery-text.sh`. | verified | Each file holds the new sentence. The pin suite exits 0 with 4 passed. |

## Not verifiable

None.
