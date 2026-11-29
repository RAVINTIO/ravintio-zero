# Security Report - Opt-in step sandbox tested live

**Skill:** [validate-and-accept](../skills/ravintio-validate-and-accept/SKILL.md)
**Feature:** 0000621-working-step-sandbox
**Version:** 0.156.0

> It is advisory - the review makes no code changes. All findings require human review before action.

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** ravintio-zero
**Review Scope:** code review, threat model

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | config | ravintio-zero | With the sandbox on, `ravintio-zero/scripts/step-sandbox-settings.mjs:30` lists the `SSH_AUTH_SOCK` socket. A model-driven step session can then use every key in that agent. | The flag is off by default. Use an agent that holds only a deploy key for the repo. | accepted |
| S-002 | low | data-exposure | ravintio-zero | `step-sandbox-settings.mjs:16` allows the host `github.com` for any repo, so a session could push to a repo other than `origin`. The sandbox adds no limit on the remote. | The `merge-guard` hook and the human review of the PR still apply. Name the repo host path in a later step if needed. | accepted |
| S-003 | low | injection | ravintio-zero | `step-sandbox-probe.mjs:124` puts the scratch path into the model prompt. A scratch path with a space would split the command. The path comes from `mkdtempSync`, not from the user. | None needed. The feature id and model name pass a strict pattern check (`parseArgs`, line 67). | mitigated |
| S-004 | low | config | ravintio-zero | `step-sandbox-probe.mjs` pushes and deletes a branch on the real `origin`. A crash between the push and the delete leaves the branch. | A cleanup runs on every exit and deletes the branch (lines 98 to 108). The live run left none. | mitigated |

## Dependency Audit

| Package | Current Version | Known CVEs | Severity | Action Required |
|---------|----------------|------------|----------|----------------|
| none | none | none | low | none |

## Threat Model

| Threat | Attack Vector | Affected Component | Likelihood | Impact | Existing Mitigation | Gap |
|--------|--------------|-------------------|------------|--------|--------------------|----|
| A session reads or prints the SSH agent socket path | The probe or driver echoes arguments | ravintio-zero | low | low | The probe prints result lines only, and a test checks stdout and stderr | The driver step log stores the `claude` stream, which can hold the settings JSON |
| A sandboxed session writes outside its folders | A model-driven command | ravintio-zero | medium | medium | The sandbox allows writes to four folders only. The live probe saw writes to `/tmp` and the home folder fail. | None |
| A step runs on after a blocked write | The model ignores the failure | ravintio-zero | medium | low | The prompt sentence tells the session to stop with `Blocked:`. The driver stops on that line. | The sentence is advice to a model, not a hard check |

## Recommendations

1. Keep `RAVINTIO_STEP_SANDBOX` off until the probe passes on each supported Claude Code version.
2. Use an SSH agent with a repo-scoped key when the sandbox is on.
3. The step log holds the driver's `--settings` value. Treat step logs as private, as the roadmap standards already say.

## Risk register cross-reference

- R-001 and R-002: the live probe passed, so neither happened.
- R-003: the branch cleanup works. `git ls-remote` listed no probe branch after the run.
- R-004: open. The sandbox is opt-in.
- R-005: mitigated by the test in `test-0000621-req-003-probe.sh`.
