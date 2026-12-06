---
title: "Security Report - 0000740-restart-merges-initiative-tip"
summary: "No critical or high finding. The restart merge adds one medium operational stop and no new input path."
status: "active"
version: "0.1.0"
---
# Security Report - 0000740-restart-merges-initiative-tip

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A restart stops a step that holds uncommitted tracked changes, because `coordinator-merge.mjs` refuses a dirty tree | `ravintio-zero/scripts/initiative-run.mjs`, `mergeTip` | Medium | Not mitigated. The stop is fail-closed and loses no work. Backlog 0000827. |
| `COORDINATOR_MERGE_BIN` replaces the merge script, so a process that sets it runs another script | `ravintio-zero/scripts/initiative-run.mjs`, `mergeTip` | Low | Not mitigated. The driver already trusts `MERGE_QUEUE_BIN` the same way, and only the operator sets either variable. |
| The merge commit lands on the step branch before the PR | `ravintio-zero/scripts/initiative-run.mjs`, `mergeTip` | Low | Not mitigated. The merge queue merges the tip into the PR branch in the same form. Risk R-003. |

## Areas with no finding

- Injection: every call to `git` and `node` takes an argument array. The tip is a commit hash and the feature id comes from the chart and passes the `{7 digits}-{slug}` check in `coordinator-merge.mjs`.
- Data exposure: the `Blocked:` line holds one error line from the script, cut to the driver line limit. It holds no file content.
- Credentials: the change reads and stores none.
- Path traversal: the script paths come from the driver folder. The worktree path comes from the existing `prepareWorktree`.
- Dependencies: the change adds none.

## Overall rating

Low. There is no critical or high finding.

## Risk register

- R-001, merge left in progress: mitigated. The suite checks that no `MERGE_HEAD` stays.
- R-002, half-changed line after a renumber: open and accepted.
- R-003, merge commit before the PR: open and accepted.
