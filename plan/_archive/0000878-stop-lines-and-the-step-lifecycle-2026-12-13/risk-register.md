---
title: "Risk Register - Stop lines and the step lifecycle"
summary: "Technical, operational, and security risks with their mitigations."
status: "active"
version: "0.1.0"
---
# Risk Register - Stop lines and the step lifecycle

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000878-stop-lines-and-the-step-lifecycle
**Version:** 0.213.0
**Overall Risk Level:** medium

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | operational | The driver signals a process that is not part of the step session. | low | high | The driver signals only pids found by a parent walk from its own child. The suite checks that an unrelated process survives. | open |
| R-002 | technical | The driver ends a session before it flushes its last events. | medium | medium | The driver waits a grace period after the `result` event. It stops the session only if the child has not exited by then. | open |
| R-003 | technical | A pinned suite reads the old `RESOLVED_LINE` or watcher event text. | medium | low | Run every suite that names the three scripts. Update each pin and log a `Pin update:` line. | open |
| R-004 | technical | Keying events by phase hides a second `Resolved:` line in one phase. | low | low | Blocked and Question lines keep their full text. The driver reads the build log itself. | open |
| R-005 | technical | The ended-session check reads a large step log. | low | low | The status script reads only the last 64 KB of the log. | open |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | A leftover wait loop descends from the `claude -p` child. | The child ends and the process stays. The queue still runs. | open |
| A-002 | `ps -axo pid=,ppid=` lists the process tree on macOS and Linux. | The driver stops the child only. | open |
