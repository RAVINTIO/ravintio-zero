---
title: "Discovery - 0000903-eval-clone-isolation"
summary: "Raw discovery findings for initiative 0000876 step 27."
---
# Discovery - 0000903-eval-clone-isolation

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `source in src/ beside plan/_archive/` |
| Git pre-flight | `feat/0000903-eval-clone-isolation, cut by the driver from f97b61d2` |
| Skills inbox | `empty` |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version: `0.230.0` (`product.yml`)
- Prior features: 0000734 added clone preparation, 0000642 added the runner, and 0000643 added the Langfuse report.
- Constraining ADRs: ADR-0374 (runner) and ADR-0384 (brief isolation).
- Component map: one component, `ravintio-zero`. The runner is `scripts/eval-run.mjs`.

## Findings

- Git ignores `.claude/` and `CLAUDE.md`, so a clone holds no installed skill or hook.
- `setup.sh claude-code` installs both from the files of the clone. It sets `core.hooksPath` in the clone.
- The runner writes sandbox settings to `.claude/settings.local.json`. Setup writes `.claude/settings.json`.
- The runner passes every environment variable except a blocklist.
- A process that a brief leaves running outlives the brief.
- Several eval suites pass stub variables to the brief command through the environment.
- Repo instructions: four files in `ravintio-overrides/instructions/`.
