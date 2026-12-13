---
title: "Domain Glossary - Skill line cap leaves headroom"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Skill line cap leaves headroom

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000877-skill-line-cap-leaves-headroom
**Version:** 0.212.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Line cap | The 1720-line limit on the total of all `skills/*/SKILL.md` files. | size cap | ravintio-zero |
| Headroom | The lines a skill total leaves under the cap. | free lines | ravintio-zero |
| Rule anchor | The `<!-- rule: {id} -->` comment that names a rule. `rule_text` finds it in `skills/`, `standards/`, and `templates/`. | anchor | ravintio-zero |
| Reference file | A markdown file under a skill's `references/` folder that holds rule text moved out of `SKILL.md`. | reference | ravintio-zero |
| Pack Index | The table in a skill that names the reference file to read before each topic. | none | ravintio-zero |
