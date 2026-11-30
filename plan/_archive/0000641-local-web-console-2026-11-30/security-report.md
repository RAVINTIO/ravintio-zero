# Security Report - Optional local web console

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000641-local-web-console
**Version:** 0.183.0

> It is advisory. The review makes no code changes.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review, dependency audit, threat model

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | medium | data-exposure | ravintio-zero | `console-read.mjs` redacts known token and key shapes only. A step log line with another secret shape shows in the page. | Treat the console as private to the machine. Extend `SECRETS` when a new shape appears. | accepted |
| S-002 | medium | config | ravintio-zero | The token sits in the URL query, so browser history keeps it. | The token is new at each start and the server binds to loopback. Restart the console to rotate it. | accepted |
| S-003 | low | availability | ravintio-zero | In `console-server.mjs`, a failing snapshot after the event stream wrote its headers reached `send` and threw inside the catch. The process could stop. | Fixed in P3. The catch now ends the response when headers are sent. | mitigated |
| S-004 | low | config | ravintio-zero | `driverStop` in `console-control.mjs` sends SIGTERM, and the driver ends its sessions on that signal. | The control needs `confirm: true` and the docs say so. Pause stays the gentle route. | accepted |
| S-005 | informational | injection | ravintio-zero | The page builds its DOM with `textContent` only. A test fails on `innerHTML`, `document.write`, or `eval(`. | None. | mitigated |

Checked and found sound:

- Token compare uses `timingSafeEqual` in `console-server.mjs`.
- The `Host` check blocks DNS rebinding. The `Origin` check blocks cross-site POST.
- `queueAdd` limits the destination to `plan/`, with no `..` and no driver folder. It writes with the `wx` flag.
- Readers refuse a symlink at any plan path. `folderBytes` never follows a symlink.
- No control passes request text to a shell. Every child process takes an argument list.

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none added | n/a | none | n/a | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Cross-site POST | A web page posts to `127.0.0.1` | console-server | medium | high | Token, `Origin`, JSON content type | none |
| DNS rebinding | A hostile name resolves to `127.0.0.1` | console-server | low | high | `Host` check, token | none |
| Secret in log tail | A step prints a secret | console-read | medium | medium | Pattern redaction | Unknown shapes (S-001) |

## Recommendations

1. Keep the console on a private machine and stop it when it is not in use.
2. Extend the redaction patterns when a step log shows a new secret shape.
