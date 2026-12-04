---
title: "Domain Glossary - Langfuse skill evaluation"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Langfuse skill evaluation

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000643-langfuse-skill-evaluation
**Version:** 0.186.0

> The ubiquitous language for this feature. If the glossary says "Order", the code says `Order` - not "Purchase" or "Transaction". Never invent new terms without adding them here.

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Brief | A fixed feature request in `scripts/eval-briefs/` that the runner gives to the pipeline. | fixed brief | ravintio-zero |
| Rubric item | One scored measure of a run: `workflow`, `criteria`, `tool_calls`, `tokens`, or `cost_usd`. | score item | ravintio-zero |
| Trace | One Langfuse record of one brief run. | none | ravintio-zero |
| Experiment | A Langfuse group of traces for one skill commit and one model, over the dataset. | experiment run | ravintio-zero |
| Skill commit | The last commit in the clone that touched the skill's folder. | none | ravintio-zero |
| Results file | `results.json` in a runner output folder. It holds the full result of one run. | none | ravintio-zero |
| Reporter | The module in `scripts/eval-langfuse/` that sends traces and scores. | none | ravintio-zero |
