# Security Report - Langfuse skill evaluation

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000643-langfuse-skill-evaluation
**Wave:** none
**Version:** 0.186.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero (the pack source under `ravintio-zero/` and its mirror under `src/ravintio-zero/`)
**Review Scope:** code review, dependency audit, threat model

The review of the Langfuse v4 rework found 0 critical, 0 high, 0 medium, and 13 low findings. A fresh agent ran probes with fake keys against loopback stubs. The step then fixed the findings that the table marks `mitigated`.

Earlier findings S-001 to S-018 from the first P3 run stay as that run closed them, with these changes. F-06 and F-08 reopened forms of S-001. F-01 reopened part of S-012. F-04 and F-05 narrowed S-004. F-10 reopened part of S-015.

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| F-01 | low | config | ravintio-zero | The cleartext check in `ravintio-zero/scripts/eval-langfuse/index.mjs` read the text prefix, so `http:host` passed it. | Check the parsed URL. | mitigated |
| F-02 | low | data-exposure | ravintio-zero | `OTEL_EXPORTER_OTLP_HEADERS` reached the Langfuse upload through `sdk.mjs`. | Hide the exporter variables while the client builds. | mitigated |
| F-03 | low | data-exposure | ravintio-zero | A password in `LANGFUSE_BASE_URL` could print in an error line. | Refuse a URL with a credential. | mitigated |
| F-04 | low | data-exposure | ravintio-zero | The child `claude` process runs as the same user, so it can read the parent process or the Langfuse `.env` file. | State the limit. A full fix needs a separate report process. | accepted: the header of `eval-run.mjs` and the standard state the limit |
| F-05 | low | data-exposure | ravintio-zero | The child environment kept other `LANGFUSE_` variables and an `OTEL_` variable that held a key. | Drop both. | mitigated |
| F-06 | low | injection | ravintio-zero | `gate-write.mjs`: `esac` used as a `case` pattern let a new write pass. | Check the old folder too. | mitigated |
| F-07 | low | injection | ravintio-zero | `gate-write.mjs`: a `)` inside `${...}` counted as a subshell close. | The same fix. | mitigated |
| F-08 | low | injection | ravintio-zero | `gate-write.mjs`: `time -p case` hid the `case` keyword. | The same fix. | mitigated |
| F-09 | low | injection | ravintio-zero | `gate-write.mjs`: a real subshell inside a `case` arm does not restore the folder. The earlier hook passed it too. | Track parentheses inside `case` arms. | accepted: it allows nothing new |
| F-10 | low | injection | ravintio-zero | A brief named `..md` or `...md` put its clone outside its own folder. | Skip dot names. | mitigated |
| F-11 | low | config | ravintio-zero | Any 2xx score response counted as success. | Require a score result. | mitigated for scores. A 200 page on the trace route alone still passes. |
| F-12 | low | data-exposure | ravintio-zero | The REST client follows a redirect to another host. It drops `Authorization` and still sends the public key header. | Refuse redirects if the SDK allows it. | accepted: the maintainer names the server, and the secret key does not follow |
| F-13 | low | data-exposure | ravintio-zero | `LANGFUSE_LOG_LEVEL=debug` made the SDK print the public key. | Hide the log variables while the client builds. | mitigated |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| `@langfuse/client`, `@langfuse/otel`, `@langfuse/tracing` | 6.2.0 | none | low | none |
| `@opentelemetry/api` | 1.9.1 | none | low | accept-risk: one release behind because of a peer limit |
| `@opentelemetry/core`, `sdk-trace-base`, `sdk-trace-node` | 2.12.1 | none | low | none |
| `@opentelemetry/exporter-trace-otlp-http`, `otlp-exporter-base` | 0.223.2 | none | low | accept-risk: the Langfuse packages need a version below 0.300.0 |

`npm audit` reported 0 vulnerabilities for the 19 packages in the lock file. The lock sets no install script flag.

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| Key sent to another host or in cleartext | A wrong server address | ravintio-zero | low | high | Parsed URL check and explicit address | A redirect carries the public key (F-12) |
| Key read by the evaluated agent | The child process reads the parent or the `.env` file | ravintio-zero | low | medium | The child gets no key variable | Same user access (F-04) |
| Write outside the design | A shell form that the tokenizer misreads | ravintio-zero | low | medium | Both folder checks must pass | Forms that the earlier hook also missed |

## Recommendations

1. Treat the briefs and the `--repo` project as trusted input, as the standard states.
2. Run the real client tests in CI (backlog entry 0000702).
