---
title: "Discovery - 0000746-build-log-check-fixes"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000746-build-log-check-fixes

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | Branch `feat/0000746-build-log-check-fixes`, cut by the driver from the initiative branch at `94f09830` |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md` and `product.yml`): `0.198.0`
- Prior features (`plan/_archive/`): initiative 0000733 merged steps 1, 2, 3, 5, 6, 8, 9, 10, and 14 on 2026-12-05.
- Constraining ADRs (unless superseded): ADR-0232, ADR-0285, ADR-0353, ADR-0355, ADR-0366.
- Component / data-ownership map (`docs/`): `ravintio-zero` owns the build log scripts, the implement skill, and the pack tests.
- Repo instructions (`ravintio-overrides/instructions/`): local git permissions, prefer subagent decomposition, ship pushes and raises the PR, and standing setup refresh approval.
- Check 6 of `build-log-check.mjs` already fails a time later than its commit. It allows 60 seconds, and its message omits the commit time.
- Check 13 reads `{added}..HEAD` without `--first-parent --no-merges`. Check 10 has both flags.
- Check 7 runs only as part of the full check, which fails an unfinished log. `build-log-mark.mjs Done` refuses an inline or docs unit with no markers. A hand-written `Done:` line skips that refusal.
- Queue: no item names step 13.
