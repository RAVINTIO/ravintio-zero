---
title: "Domain Glossary - Build log check rejects out-of-order markers"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Build log check rejects out-of-order markers

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000617-build-log-marker-order
**Version:** 0.153.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Marker | A build log line that starts with `In progress:`, `RED:`, `GREEN:`, `Done:`, or `Complete:`. | progress marker | ravintio-zero |
| Unit | One piece of dispatched work, named in the text between a marker word and the opening parenthesis. | none | ravintio-zero |
| Batched markers | `RED:` and `GREEN:` lines of three or more units that carry one time. | none | ravintio-zero |
| Backdated RED | A `RED:` line timed before the `In progress:` line of the same unit. | none | ravintio-zero |
| Early Complete | A `Complete: P{n}` line timed before the first commit of the artefacts of phase n. | none | ravintio-zero |
| Phase artefacts | The files a phase writes, listed by path in check 10, with `plan/changelog` for P4. | artefacts | ravintio-zero |
