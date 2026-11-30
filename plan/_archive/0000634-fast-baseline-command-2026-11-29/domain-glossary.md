---
title: "Domain Glossary - Fast baseline command"
summary: "Terms for the baseline command feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Fast baseline command

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000634-fast-baseline-command
**Version:** 0.172.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| baseline command | The shell command that P0, P2, and P3 run for the baseline and the full suite. | full-suite command | ravintio-zero |
| `baselineCommand` | The optional `product.yml` key that holds the baseline command. | none | ravintio-zero |
| pack suite | The command `RAVINTIO_TEST_QUIET=1 bash ravintio-zero/tests/run-tests.sh`. | none | ravintio-zero |
