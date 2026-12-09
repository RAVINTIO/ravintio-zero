---
title: "Acceptance Evidence - 0000739-status-warns-uncommitted-entries"
summary: "Checks, security result, execution evidence, and the docs edit pass for the autonomous gate."
---
# Acceptance evidence

## Checks

| Check | Result |
|-------|--------|
| Baseline on the base commit, clean clone | 593 feature suites and 19 regression suites passed, 0 failed |
| 131 suites that read a touched file, clean clone, final code | 131 passed, 0 failed |
| New suite `test-0000739-req-001-002-uncommitted-entries.sh` | 254 assertions passed at P2 close |
| `node --check` on both scripts | passed |
| `sync-installed.mjs --check` | passed |
| `docs-check.mjs` and `prose-check.mjs` on the changed docs | passed |
| `archetype-gates.mjs` | no gates installed |
| Full suite on the change | not run locally. CI runs it, per the chart decision on long full runs. |

Self-correct cycles in P3: 0.

## Security

No Critical or High finding. The report is `security-report.md`.

- Medium S-001: the `--apply` fetch obeys the local `.git/config` (`ravintio-zero/scripts/backlog-uncommitted.mjs:212`). The 0000738 report accepts the same exposure in `reserve-id.mjs`.
- Five Low and three informational findings stay open. Backlog 0000777 holds them.

## Execution evidence

The run verified all six acceptance criteria. The agent ran both scripts against a temporary repo with four untracked entries, as `verification-report.md` describes.

- The status view printed one warning for each untracked folder, and named the clash for the three low ids.
- `--apply` gave the three clashing entries ids 0000101 to 0000103 and rewrote the cross-reference.
- The tracked entry did not change, and git staged no file.

No criterion is `not-verifiable`. No program was missing.

## Docs edit pass

Changed docs: `docs/architecture-overview.md` and `docs/adr/0385-status-view-reads-git-for-uncommitted-entries.md`. The pass took 2 cycles, and `prose-check.mjs` ended with exit 0.

## Deviations

- One unit ran both the green and refactor phases of REQ-002.
- The REQ-001 improvement finding is backlog 0000775. No refactor unit applied it.
- `block-forced-add` blocked a command in four dispatched units. Each command held a shell variable in a `git add`.
- For the REQ-001 implementer, the agent then staged literal paths, as the block message says.
- The REQ-002 implementer and reviewer dropped their scratch probes.
- The security reviewer did not run the blocked staging again. Its later reproductions used new temporary repos with no commits.
