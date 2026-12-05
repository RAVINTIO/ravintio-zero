---
title: "Risk Register - 0000734-eval-scores-own-run"
summary: "Risks of the runner isolation change."
status: "active"
version: "0.1.0"
---
# Risk Register - 0000734-eval-scores-own-run

**Feature:** 0000734-eval-scores-own-run
**Version:** 0.190.0
**Overall Risk Level:** medium

## Risks

| ID | Category | Description | Likelihood | Impact | Mitigation | Status |
|----|----------|------------|------------|--------|-----------|--------|
| R-001 | technical | Stub tests cannot prove that a real `claude` start honours the clone settings | medium | medium | Use documented keys and `failIfUnavailable`. The human may run a live eval after delivery. | accepted |
| R-002 | security | A brief reads files outside its clone, because the sandbox limits writes and not all reads | low | medium | No network domain is allowed and the clone has no remote | accepted |
| R-003 | security | Managed settings on a machine widen a brief | low | low | User settings stay out. Managed settings belong to the machine owner. | accepted |

## Assumptions Logged as Risks

| ID | Assumption | Impact if Wrong | Status |
|----|-----------|----------------|--------|
| A-001 | The `claude` login does not depend on user settings | A maintainer with an `apiKeyHelper` there cannot run a brief | open |
