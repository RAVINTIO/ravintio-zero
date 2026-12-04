---
title: "Domain Glossary - Ship archive writes literal git add paths"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Ship archive writes literal git add paths

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000636-ship-literal-add-paths
**Version:** 0.172.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| literal path | A path written out in full in the command, with no shell variable or substitution. | none | ravintio-zero |
| block-forced-add | The Bash hook that exits 2 on a forced `git add` and on a variable in a `git add` segment. | forced-add guard | ravintio-zero |
| archive folder | The folder `plan/_archive/{feature-id}-{YYYY-MM-DD}/` that ship Step 4 creates. | none | ravintio-zero |
