---
title: "Domain Glossary - Guard advice and hook false positives"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Guard advice and hook false positives

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000886-guard-advice-and-hook-false-positives
**Version:** 0.221.0

> The ubiquitous language for this feature.

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Guard | A fail-closed hook that blocks a command or a write, such as `block-forced-add`. | hook block | ravintio-zero |
| Scratch repo | A throwaway git repo that a unit or suite builds under the suite scratch folder. | fixture repo | ravintio-zero |
| Scratch folder | The folder `$RAVINTIO_STEP_TMP`, or `$TMPDIR` when the first is unset. | suite scratch | ravintio-zero |
| Inert quote | A quoted span with no `$(` and no backtick. The shell runs nothing inside it. | none | ravintio-zero |
| Quote skip | The step that removes inert quotes from a `gh pr` or `gh issue` segment before the guard reads it. | none | ravintio-zero |
