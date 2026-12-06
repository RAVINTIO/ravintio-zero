---
title: "Domain Glossary - Trace each process reference step to a rule"
summary: "Terms of step 20."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Trace each process reference step to a rule

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000753-trace-process-reference

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Rule anchor | A `<!-- rule: {id} -->` comment that starts a rule in a skill, standard, or template | anchor | ravintio-zero |
| Rule text | The anchor line and the lines after it, up to a blank line, a heading, or the next anchor | none | ravintio-zero |
| Trace | The file that maps each doc step to one anchor, a step hash, and a rule hash | trace file | ravintio-zero |
| Step hash | A hash of the doc step sentence | none | ravintio-zero |
| Rule hash | A hash of the rule text with the anchor comment removed | none | ravintio-zero |
