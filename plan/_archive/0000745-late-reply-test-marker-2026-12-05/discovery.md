---
title: "Discovery - 0000745-late-reply-test-marker"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000745-late-reply-test-marker

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | Branch `feat/0000745-late-reply-test-marker`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.198.0`
- Prior features (`plan/_archive/`): initiative 0000733 merged steps 1, 2, 3, 5, 6, 8, 9, 10, and 14 on 2026-12-05.
- Constraining ADRs (unless superseded): the reply prefix hook warns and never blocks (0000200 ADR-002).
- Component / data-ownership map (`docs/`): `ravintio-zero` owns the hook and its tests.
- Repo instructions (`ravintio-overrides/instructions/`): local git permissions, prefer subagent decomposition, ship pushes and raises the PR, and standing setup refresh approval.
- Late reply case: `test-0000320-req-004-final-reply-prefix.sh` starts a background writer that sleeps 0.12 seconds.
- Hook window: `check-reply-prefix.mjs` reads the transcript up to 5 times. The suite sets 50 milliseconds between reads, so the window is about 200 milliseconds.
- Race: under load, the writer can finish after the window. A writer that finishes before the first read passes without testing the reread.
- Test trees: `src/ravintio-zero/tests/` and `ravintio-zero/tests/` hold the same suite.
- Queue: no item names step 12.
