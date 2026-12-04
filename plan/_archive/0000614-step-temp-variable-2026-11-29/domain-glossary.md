---
title: "Domain Glossary - Step scratch uses RAVINTIO_STEP_TMP"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.153.0"
---
# Domain Glossary - Step scratch uses RAVINTIO_STEP_TMP

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000614-step-temp-variable
**Version:** 0.153.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Step folder | The `.t` folder in a step worktree, made by the driver | private temp folder | ravintio-zero |
| `RAVINTIO_STEP_TMP` | The environment variable that holds the step folder path | none | ravintio-zero |
| Run folder | The folder `run-tests.sh` makes for one run, which holds every suite's `TMPDIR` | `RUN_TMP` | ravintio-zero |
| Workspace | A temp folder where a suite builds a fake project | none | ravintio-zero |
