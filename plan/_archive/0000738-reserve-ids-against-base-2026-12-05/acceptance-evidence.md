---
title: "Acceptance Evidence - 0000738-reserve-ids-against-base"
summary: "Checks, security findings, execution evidence, and the docs edit pass."
---
# Acceptance Evidence - 0000738-reserve-ids-against-base

## Checks

| Check | Result |
|-------|--------|
| New suite | 60 passed, 0 failed |
| Full local suite before the security fix | 607 passed, 1 failed. The failure, `test-0000031-req-001-rename.sh`, passed alone (backlog 0000760). |
| Touched suites in a clean clone after the fix | 973 checks passed, 3 failed, in `test-0000493-req-001-003-handoff.sh` |
| The 3 failures | The base commit 019a7576 fails the same suite the same way when run alone. Both earlier full runs passed it (backlog 0000761). |
| Full suite after the security fix | Not run locally. CI runs it, as the chart decision allows. |
| Baseline | 1 inherited failure, `test-0000037-req-008-non-array-hook-events.ps1` |
| Sync, docs, consistency, prose, and archetype checks | Passed. No archetype gates exist. |
| Lint and typecheck | The pack declares none. `node --check` passed on the script. |

Self-correct cycles: 1.

## Security

The review found one High fault, S-001, which allowed command execution from a hostile repo. This run fixed it. S-002 is an accepted Medium: git honours the local config of a copied folder. S-007 is an open Low on the timeout. See `security-report.md`.

## Execution

The step verified all six criteria by running the script in a scratch clone against GitHub. See `verification-report.md`.

## Docs edit pass

A fresh-context subagent made 3 edits in 1 cycle in `docs/architecture-overview.md`, `docs/how-zero-works.md`, and the changelog. `prose-check.mjs` exited 0.
