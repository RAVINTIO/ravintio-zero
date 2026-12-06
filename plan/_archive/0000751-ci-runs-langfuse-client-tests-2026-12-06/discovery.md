---
title: "Discovery - 0000751-ci-runs-langfuse-client-tests"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000751-ci-runs-langfuse-client-tests

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | Initiative step. The driver cut `feat/0000751-ci-runs-langfuse-client-tests` from the initiative branch |
| Skills inbox | Four `custom-*.md` override files and no `SKILL.md` |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`product.yml` and `docs/about.md`): `0.201.0`
- Latest features (`plan/_archive/`): `0000745-late-reply-test-marker`, `0000746-build-log-check-fixes`, `0000747-ship-order-and-suite-reuse`
- Constraining decisions:
  - A workflow runs pack scripts and tests from `src/ravintio-zero/` (`test-0000397-req-003-ci-uses-source.sh`).
  - Each action names a commit (`test-0000394-req-002-pinned-actions.sh`).
  - Every pull request job skips the `closed` event.
- Component map: one component, `ravintio-zero`. The pack source is `src/ravintio-zero/` and the installed copy is `ravintio-zero/`.

## Findings for this step

- `test-0000643-req-007-rejected-upload.sh` skips its real client tests if `scripts/eval-langfuse/node_modules` is absent. It then passes.
- No job in `.github/workflows/ravintio.yml` installs packages, so those tests skip in CI.
- `run-tests.sh` removes every `RAVINTIO_` variable from each suite, apart from a short allowlist.
- `scripts/eval-langfuse/package.json` requires Node.js 22 or later. No job in `ravintio.yml` sets up Node.js.
- The consumer template `hooks/ravintio.yml` carries `validate-branch` and `release-tag` only.
