---
title: "Discovery - 0000642-skill-evaluation-suite"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000642-skill-evaluation-suite

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs, and `src/` holds source |
| Git pre-flight | `feat/0000642-skill-evaluation-suite`, cut by the driver from the initiative branch |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.182.0`
- Prior features (`plan/_archive/`): latest is 0000659-activate-waits-for-first-check (2026-11-30). Step 26 added a style test for `grep -q` under pipefail.
- Constraining ADRs: none bar a local evaluation runner.
- Component map: one component, `ravintio-zero`. The pack lives in `src/ravintio-zero/` and mirrors to `ravintio-zero/`.

## Step inputs

- Backlog entry: 0000174, skill evaluation suite against fixed briefs.
- Wanted outcome: the runner runs locally on request, never in CI, on the maintainer's Claude account. One command runs at least 3 fixed briefs and prints a score per brief.
- Existing scoring input: `ravintio-zero/scripts/workflow-metrics.mjs` derives five metrics from a run folder (0000100).
- Decision rows naming step 29: the runner runs locally on request, never in CI, on the maintainer's Claude account.
- Queue items naming step 29: none.
- Baseline: started in the background on the base commit. The agent records the result before P3.
- Repo instructions: four files in `ravintio-overrides/instructions/`.
