---
title: "Domain Glossary - Marker script inserts inside the phase block"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Marker script inserts inside the phase block

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000630-marker-insert-position
**Version:** 0.168.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Marker line | A `RED:`, `GREEN:`, or `Done:` line that `build-log-mark.mjs` writes to the build log | progress marker | ravintio-zero |
| Phase block | The text of one `### P<n>` heading, up to the divider that precedes the next block or `## Summary` | none | ravintio-zero |
| Summary divider | The `---` line that precedes the `## Summary` heading | divider | ravintio-zero |
