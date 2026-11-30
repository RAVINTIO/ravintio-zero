---
title: "Scope - Skill evaluation suite"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Skill evaluation suite

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000642-skill-evaluation-suite
**Version:** 0.183.0

## In Scope

- `eval-run.mjs` drives each brief through the pipeline with the `claude` command and prints a score per brief.
- The runner refuses to run in CI and refuses to spend model calls without `--yes`.
- Three fixed briefs under `ravintio-zero/scripts/eval-briefs/`.
- A standard that documents the score.
- Tests with a stub `claude` and docs updates.
- Both pack trees carry each change.

## Out of Scope

- Langfuse traces and scores. Step 30 builds them.
- Any CI job that runs the suite.
- Any change to a skill.

## Deferred

- A trend file across runs. It blocks nothing because the maintainer compares printed scores.
