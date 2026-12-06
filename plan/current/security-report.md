---
title: "Security Report - 0000749-hook-rejects-ready-without-file"
summary: "No critical or high finding. The Ready check tightens a gap and keeps one medium fail-open limit."
status: "active"
version: "0.1.0"
---
# Security Report - 0000749-hook-rejects-ready-without-file

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The hook runs in advisory mode, so a missing or broken hook file lets a reply pass. A bad payload or an unreadable transcript also passes. | `ravintio-zero/hooks/enforcement/check-reply-writing.mjs`, `guard-run.mjs` advisory mode | Medium | Not mitigated. Before this change every reply passed. The driver still resumes a step with no ready file. Risk R-002. |
| The check confirms some PR number and does not compare it with the claimed one | `check-reply-writing.mjs`, `readyCheckPasses` | Low | Not mitigated. Backlog 0000804. |
| The claim patterns cannot match every wording, such as a paraphrase with no stage name | `check-reply-writing.mjs`, `READY_LINE_RE` and `READY_PR_RE` | Low | Not mitigated. The patterns cover the status form of the standard. |
| The hook runs a script from the project tree, so an edit to that script changes the result | `ravintio-zero/scripts/initiative-ready.mjs` | Low | `gate-write` blocks an edit with no confirmed design. The pass also needs the confirmation line. |

## Areas with no finding

- Injection: no reply text reaches a shell, an argument, or a path. The hook starts Node with a fixed argument array.
- Data exposure: the block reason never changes. It holds no reply text and no child output.
- Credentials: the change reads and stores none.
- Path traversal: the hook builds the script path from `CLAUDE_PROJECT_DIR` or the payload `cwd` and fixed segments.
- Denial of service: the child has a 10 second limit with `SIGKILL`. Both patterns ran in under 100 ms on long hostile input.
- Dependencies: the change adds none.

## Overall rating

Low. There is no critical or high finding.

## Risk register

- R-001, repeat rejection: open and accepted.
- R-002, advisory mode: open and accepted.
- R-003, quoted Ready line: open and accepted.
