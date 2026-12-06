---
title: "Acceptance Evidence - 0000740-restart-merges-initiative-tip"
summary: "Checks, security findings, and execution evidence for the restart merge."
status: "active"
version: "0.1.0"
---
# Acceptance Evidence - 0000740-restart-merges-initiative-tip

## Checks

| Check | Result |
|-------|--------|
| Requirement coverage | 8 of 8 criteria hold a test and a fixture run |
| `prose-check.mjs check`, `pack-facts.mjs --check`, `sync-installed.mjs --check`, `docs-check.mjs check` | clean |
| Archetype gates | none installed |
| Affected suites | 51 passed, 0 failed |
| New suite `test-0000740-req-001-restart-merge.sh` | 26 assertions passed |
| Baseline on the base commit | 614 feature suites and 19 regression suites passed |
| Full suite on this branch | not run locally, because the chart leaves it to CI |
| Self-correction cycles in P3 | 0 |

## Security

No critical or high finding. One medium finding stays open: a restart stops a step that holds uncommitted tracked changes. See `plan/current/security-report.md`.

## Execution

The agent ran the driver from the pack against a real git fixture for each criterion. All 8 criteria behaved as written. No live initiative run restarted a step with a real `claude` session.

## Docs edit pass

One cycle in the main session, with no subagent. It changed `docs/architecture-overview.md` and `docs/dependency-graph.md`. `prose-check.mjs` exited 0.

## For the human

- After the pack copy reaches the root, a restarted step with commits of its own starts on the initiative tip.
- `plan/backlog/0000827-restart-merge-blocks-on-uncommitted-changes/` records that a dirty worktree stops at restart.
- The agent filed the nine queue items as backlog entries 0000818 to 0000826.
