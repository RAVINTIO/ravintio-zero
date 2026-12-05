---
title: "Discovery - 0000743-implement-preflight-and-linters"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000743-implement-preflight-and-linters

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | Branch `feat/0000743-implement-preflight-and-linters`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.194.0`
- Prior features (`plan/_archive/`): initiative 0000733 merged steps 1, 2, 3, 5, and 8 on 2026-12-05.
- Constraining ADRs (unless superseded): none found for this change.
- Component / data-ownership map (`docs/`): `ravintio-zero` owns the implement skill, the design template, and the pack tests.
- Repo instructions (`ravintio-overrides/instructions/`): local git permissions, prefer subagent decomposition, ship pushes and raises the PR, and standing setup refresh approval.
- Implement skill: it names affected tests and one full suite run. It names no lint command and no pre-flight check.
- Test pre-flight: `RAVINTIO_PREFLIGHT_ONLY=1 bash ravintio-zero/tests/run-tests.sh` fails on a file that `KNOWN_NON_SUITES` omits.
- Design template: the Stack line names no lint or format command.
- Docs trigger: `docs/manifest/how-zero-works.md.yml` lists the implement skill.
- Queue: no item names step 10.
