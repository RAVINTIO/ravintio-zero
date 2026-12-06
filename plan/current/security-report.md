---
title: "Security report - 0000751-ci-runs-langfuse-client-tests"
summary: "Security review of the Langfuse client CI job and the suite switch."
---
# Security report - 0000751-ci-runs-langfuse-client-tests

**Overall risk rating:** Low

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The job runs third-party package code on the runner | `.github/workflows/ravintio.yml`, job `eval-langfuse-client` | Low | `--ignore-scripts` stops install scripts. The lockfile fixes each version. The job has read-only contents and no secret, so a harmful package finds no token. The checkout keeps no token in `.git/config`. |
| The job installs from the npm registry on each run | `.github/workflows/ravintio.yml`, step `Install the locked Langfuse packages` | Low | `npm ci` fails if the lockfile and `package.json` differ, and it checks each package against the lockfile integrity hash. |
| The job runs pull request code, so a pull request can change the suite or the workflow | `.github/workflows/ravintio.yml` | Low | The event is `pull_request`, which gives a fork a read-only token and no secret. The job needs neither. |
| The suite runs the installed `eval-run.mjs`, not the source | `.github/workflows/ravintio.yml`, `EVAL_SCRIPTS` | Low | The `validate-branch` job fails a pull request if the installed copy differs from the source. |
| An env switch changes how the suite counts a missing install | `src/ravintio-zero/tests/test-0000643-req-007-rejected-upload.sh` | Low | `RAVINTIO_REQUIRE_LANGFUSE=1` makes the suite stricter. Any other value keeps the earlier result. |

## Review areas

- **Injection points:** the job builds no command from user input. The step `run` lines hold fixed text. No pull request field reaches a shell.
- **Credential handling:** the job uses no token, key, or secret. The suite unsets the Langfuse keys and uses placeholder keys against a local stub server.
- **Path traversal:** no path comes from user input.
- **Dependency risk:** no new package. The nine direct packages stay at their pinned versions. No Dependabot rule covers the npm lockfile, so upgrades stay manual. Backlog entry 0000812 covers the required check, and the upgrade gap is a known limit.
- **Data exposure:** the stub server listens on `127.0.0.1` and the job logs no key.

## Risk register

- R-001 (harmful package): mitigated as the first finding describes.
- R-002 (registry failure): accepted. A rerun clears it.
- R-003 (not a required check): open. Backlog entry 0000812 files it.

## Top actions before production

- A repository admin adds `eval-langfuse-client` to the required checks.

Critical findings: 0. High findings: 0.
