---
title: "Discovery - 0000639-grep-q-pipefail-check"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000639-grep-q-pipefail-check

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds the source |
| Git pre-flight | `feat/0000639-grep-q-pipefail-check`, cut by the driver from the initiative branch. The step makes no checkout. |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`, `product.yml`): `0.181.0`. Step bump is minor, so the plan version is `0.182.0`. The merge queue sets the released version.
- Prior features (`plan/_archive/`): the latest is `0000659-activate-waits-for-first-check` (2026-11-30). The related run is `0000561-old-name-guard-fails-in-full-suite` (2026-11-18), which fixed the old-name guard only.
- Constraining ADRs: none found that restrict this change.
- Component map: one component, `ravintio-zero`. It owns `src/ravintio-zero/` and the mirror at `ravintio-zero/`. The two trees hold the same files.

## Findings for this step

- Backlog entry 0000597 is the only entry. Its problem, wanted outcome, and check are clear.
- `ravintio-zero/tests/` holds 572 files. A scan finds 110 lines in 61 suites that pipe into `grep` with a `q` option. All 61 suites set `pipefail`.
- The hits use `-q`, `-qF`, `-Fq`, `-qE`, `-Eq`, `-qi`, `-qxF`, `-Fxq`, and `-q --`. The writers are mostly `printf` or `echo` of a variable. A few are `git log`, `sed`, `tail`, `head`, or a function that runs a script.
- `grep -q` exits at its first match. The writer then gets SIGPIPE if it still writes, and `pipefail` reports the pipeline as failed.
- The existing shape-check suites (`test-0000040-req-001-sh-shape-check.sh`, `test-0000351-req-003-shape-check.sh`) are the closest pattern for a static check over the tests folder.
- Chart rows: the nine `## Decisions` rows that name step 26 apply, including the row for many existing hits. No queue item names the step. No schema or dependency change.
- Baseline run: started at 2026-11-30T04:32:45Z.
