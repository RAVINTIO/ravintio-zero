---
title: "Discovery - 0000740-restart-merges-initiative-tip"
summary: "Raw discovery findings for the driver change that merges the initiative tip into a restarted step worktree."
---
# Discovery - 0000740-restart-merges-initiative-tip

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | `feat/0000740-restart-merges-initiative-tip`, cut by the driver at 0be6828f, the initiative tip |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`, `docs/about.md`): `0.206.0`
- Prior features: step 4 (0000737), step 15 (0000748), step 16 (0000749) of initiative 0000733
- Constraining ADRs: ADR-0315 (`coordinator-merge.mjs`), 0000599 and 0000622 (the worktree refresh)
- Components: `ravintio-zero`, a component pack. Source in `src/ravintio-zero/`, mirrored to `ravintio-zero/`.
- Current behaviour:
  - `refreshWorktree` in `initiative-run.mjs` fast-forwards a reused step worktree onto the initiative ref.
  - It returns early when the step head is not an ancestor of the tip, so a step with its own commit stays behind.
  - `coordinator-merge.mjs` already merges a base ref, resolves conflicts on the shared files, and aborts on any other conflict.
  - `shared-files.mjs` holds the shared-file allowlist, and `id-collisions.mjs` renumbers ids.
  - `test-0000622-req-001-refresh-stale-worktree.sh` pins that a worktree with its own commit stays put.
- Queue: nine items name step 7. Each holds a backlog entry to file. See the build log.
