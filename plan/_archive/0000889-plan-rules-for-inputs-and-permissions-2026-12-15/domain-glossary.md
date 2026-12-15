---
title: "Domain Glossary - Plan rules for inputs and permissions"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Plan rules for inputs and permissions

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000889-plan-rules-for-inputs-and-permissions
**Version:** 0.217.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Plan rule | One anchored rule in `plan-rules.md` that tells a plan author what to write. | none | ravintio-zero |
| Anchor | An HTML comment `<!-- rule: {id} -->` that names a rule. | rule anchor | ravintio-zero |
| Long-running script | A script that stays alive across several steps or runs, such as the watcher. | none | ravintio-zero |
| Host-written input | A file or stream that another program writes, such as a file that the host harness saves. | none | ravintio-zero |
| Contained process | A process that a unit runs and must limit, such as a model session in an eval runner. | sandboxed process | ravintio-zero |
| Permission by reference | A rule that permits an action by pointing to other text, such as a block message. | none | ravintio-zero |
| Living doc | A file under `docs/` that the run keeps current. | none | ravintio-zero |
| `update_when` glob | A pattern in a doc manifest. A changed file that matches it triggers an update of the doc. | trigger glob | ravintio-zero |
| Test impact row | One row of `## Test impact` in the execution plan. It names a cause, a test, and a unit. | none | ravintio-zero |
