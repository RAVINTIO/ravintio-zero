---
title: "Domain Glossary - Docs pass and validate order"
summary: "Terms for the docs pass, the reuse check, and the final summary block."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Docs pass and validate order

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000894-docs-pass-and-validate-order
**Version:** 0.218.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Docs edit pass | A loop that fixes changed user-facing docs until the prose check exits 0 | docs-edit | ravintio-zero |
| Suite reuse | P3 accepts the saved P2 full run when no file outside `plan/current/` changed | reuse | ravintio-zero |
| Final summary block | The runner lines from the last `Feature suites:` line to the exit line | none | ravintio-zero |
| Doc suite | A suite under `ravintio-zero/tests/` that names an edited doc | none | ravintio-zero |
