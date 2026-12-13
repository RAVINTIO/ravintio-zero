---
title: "Domain Glossary - Refused writes and strict mode"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Refused writes and strict mode

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md) (updated by any agent that introduces a new domain term)
**Feature:** 0000885-refused-writes-and-strict-mode
**Version:** 0.213.0

> The ubiquitous language for this feature.

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Open stop | A `Blocked:` line in the build log with no later `Resolved:` line. | stop | ravintio-zero |
| Refusal | A hook block, or a stop that follows one, on a write. | block | ravintio-zero |
| Write route | A way to write a file: the Write tool, a redirect, `tee`, `sed -i`, or a heredoc into a file. | route | ravintio-zero |
| Ack | The file `plan/.orchestrator-ack`. It holds the session id that the strict banner asks for. | acknowledgement | ravintio-zero |
| Strict banner | The text that `check-orchestrator-presence.mjs` prints in strict mode for an unacked session. | STRICT MODE banner | ravintio-zero |
| Quiet path | A condition that makes a guard print nothing or pass. The chart row forbids a new one. | none | ravintio-zero |
