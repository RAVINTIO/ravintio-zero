---
title: "Domain Glossary - Driver and watcher report every stop and suite"
summary: "Terms of step 21."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Driver and watcher report every stop and suite

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000840-driver-watcher-report-stops

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Stop record | The file `plan/.initiative-logs/step-{n}.stop.json` that holds a step's open stop line and its resolved count | record | ravintio-zero |
| Open stop | A `Blocked:` or `Question:` line with no later `Resolved:` line | live stop | ravintio-zero |
| Heartbeat | The line the watcher prints every 5 minutes for each running step | none | ravintio-zero |
| Suite slot | A lock file that lets one clean-clone suite run | slot | ravintio-zero |
| Shared doc list | `SHARED_DOCS`, the files whose both-side edits the resolver may merge | none | ravintio-zero |
| Resolver | The module `shared-doc-resolver.mjs` that merges listed docs | none | ravintio-zero |
