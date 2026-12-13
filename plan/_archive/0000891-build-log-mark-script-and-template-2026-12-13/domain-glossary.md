---
title: "Domain Glossary - Build log mark script and template"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Build log mark script and template

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000891-build-log-mark-script-and-template
**Version:** 0.213.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Open block | The last `### P{n}:` block in the build log that has no `Complete: P{n}` line. | open phase block | ravintio-zero |
| Closed block | A phase block with a filled `End` and a `Complete: P{n}` line. | none | ravintio-zero |
| Marker | A build log line of kind `RED`, `GREEN`, `Done`, `In progress`, `Tests run`, or `Rework`. | progress line | ravintio-zero |
| Close command | `build-log-mark.mjs Close P{n}`, which closes the named block. | none | ravintio-zero |
