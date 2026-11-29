---
title: "Domain Glossary - Opt-in step sandbox tested live"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Opt-in step sandbox tested live

**Skill:** [plan](../skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000621-working-step-sandbox
**Version:** 0.156.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Step sandbox | The Claude Code sandbox that the driver turns on for one step session through `--settings` | sandbox | ravintio-zero |
| Sandbox flag | The environment variable `RAVINTIO_STEP_SANDBOX`. The value `1` turns the step sandbox on. | none | ravintio-zero |
| Sandbox settings | The JSON value that the driver passes to `claude -p --settings` | `--settings` value | ravintio-zero |
| Probe | The script `step-sandbox-probe.mjs` that runs a real `claude -p` session and reports push, `mktemp`, and blocked-write results | live probe | ravintio-zero |
| Probe branch | The throwaway branch `probe/{feature-id}` that the probe pushes and deletes | none | ravintio-zero |
| Step temp folder | The folder `{worktree}/.t` that the driver names in `RAVINTIO_STEP_TMP` | `.t` | ravintio-zero |
