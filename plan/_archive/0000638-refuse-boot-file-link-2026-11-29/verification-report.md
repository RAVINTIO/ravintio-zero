# Verification Report - 0000638-refuse-boot-file-link

## What ran

The agent ran each new suite and a direct `setup.sh claude-code` run in a scratch workspace outside the repo. The workspace held a committed copy of `ravintio-zero/` and a link `CLAUDE.md` to `victim.txt`. The host has `pwsh` 7.6.8, so the `.ps1` suites ran.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1: link refused | CLI: `setup.sh claude-code` on a linked `CLAUDE.md` | verified | Exit 0. Printed `! Refused: CLAUDE.md is a link, boot file not written`. `cksum` of the target was unchanged. The link stayed. |
| REQ-001 AC-1: codex | Suite `test-0000638-req-001-boot-file-link-sh.sh` | verified | Exit 0 for a linked `AGENTS.md` with an override. Target bytes unchanged. Both refusal lines printed. |
| REQ-001 AC-2: broken link and override | Both suites | verified | Setup created no `missing-target.txt`. The link stayed. |
| REQ-001 AC-3: plain file unchanged | Both suites | verified | No refusal line. The override text sat in `CLAUDE.md` once. |
| `setup.ps1` parity | Suite `test-0000638-req-001-boot-file-link-ps1.ps1` on `pwsh` | verified | 13 passed, 0 failed. |
