---
title: "Discovery - 0000878-stop-lines-and-the-step-lifecycle"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000878-stop-lines-and-the-step-lifecycle

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `src/` holds source |
| Git pre-flight | `feat/0000878-stop-lines-and-the-step-lifecycle`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.212.0`
- Prior features (`plan/_archive/`): the latest are 0000877 (skill line cap headroom), 0000842 (docs stay current), and 0000840 (driver and watcher report stops).
- Constraining ADRs: ADR 0389 (0000737) governs `step-stops.mjs`. ADR 0384 and 0385 govern the status script.
- Component / data-ownership map: one component, `ravintio-zero`, with the source in `src/ravintio-zero/` mirrored to `ravintio-zero/`.

## Step findings

- Backlog entry 0000854: `RESOLVED_LINE` in `step-stops.mjs` matches only a bare `Resolved:` line, while `BLOCK_LINE` allows a list marker, an `hh:mm` time, and a short prefix. `initiative-status.mjs` holds the same bare pattern in `RESOLVED_COUNT`. Its `CLOSE` pattern already allows a prefix and drops the time first. The watcher `eventLine` matches `\bResolved:`.
- Backlog entry 0000866: `runStep` in `initiative-run.mjs` resolves only on the child `close` event. `readReply` already sees the `result` event, but nothing acts on it. The status script reads no step log.
- Backlog entry 0000869: `eventLine` and `newEvents` in `initiative-watch.mjs` count each event by its full text, so a changed time or wording prints again. `suiteRunning` matches only a process under `{worktree}/.t/ravintio-clean-clone-*`.
- The step builds all three entries, because none has a fix in the code.
- Baseline run: started in a clean clone at 2026-12-13T03:49:40Z. Output in `/tmp/step2-baseline.out`.
