---
title: "Domain Glossary - Closing push waits for the pipeline run"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Closing push waits for the pipeline run

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000880-closing-push-waits-for-the-pipeline-run
**Version:** 0.213.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Closing push | The last push of a step before `ready`. It carries the archive. | | ravintio-zero |
| Pipeline run | The workflow run of `RAVINTIO Strict Pipeline` for the PR head commit. | | ravintio-zero |
| Pipeline wait | `pipeline-wait.mjs`, which waits until the pipeline run for a commit has finished. | | ravintio-zero |
| Shared file | A file that many steps change and that `shared-files.mjs` resolves or regenerates. | | ravintio-zero |
