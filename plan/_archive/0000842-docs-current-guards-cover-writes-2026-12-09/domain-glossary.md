---
title: "Domain Glossary - Docs stay current and guards cover step writes"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.211.0"
---
# Domain Glossary - Docs stay current and guards cover step writes

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000842-docs-current-guards-cover-writes
**Version:** 0.211.0

> The ubiquitous language for this feature.

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Step session | A session that the initiative driver starts with `RAVINTIO_INITIATIVE_STEP=1`. | step | ravintio-zero |
| Worktree | The real path of the step session's `cwd`. It holds the step's files. | step worktree | ravintio-zero |
| Main tree | The repo's main working tree. It holds the worktrees and the control folders. | main working tree | ravintio-zero |
| Allowed target | A path outside the worktree that a step may still write, such as its scratch folder. | none | ravintio-zero |
| Manifest | The file in `docs/manifest/` that fixes the scope and limits of one doc. | doc manifest | ravintio-zero |
| Trigger | A glob in `update_when`. A branch that changes a matching file must also change the doc. | update trigger | ravintio-zero |
| History word | A word such as `once` or `used to` that describes the past in a living doc. | change word | ravintio-zero |
| Archive commit | The ship commit that moves `plan/current/` to `plan/_archive/`. | none | ravintio-zero |
