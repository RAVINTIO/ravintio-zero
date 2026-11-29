---
title: "Domain Glossary - Name the monitor expiry and re-arm"
summary: "Definitions of domain terms used within this feature."
status: "active"
version: "0.1.0"
---
# Domain Glossary - Name the monitor expiry and re-arm

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000633-monitor-expiry-rearm
**Version:** 0.162.0

## Terms

| Term | Definition | Aliases | Used In |
|------|-----------|---------|---------|
| Monitor | The tool that watches a command or file for events and wakes the session. It expires after 10 minutes with no event. | watch | ravintio-zero |
| re-arm | Start a Monitor again on the same end marker after it expires. | none | ravintio-zero |
| end marker | The line `done` that the suite command writes to its output file when it ends. | none | ravintio-zero |
| background command | A Bash call with `run_in_background` set. The harness wakes the session when it exits. | none | ravintio-zero |
