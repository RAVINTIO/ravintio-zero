---
title: "Security Report - 0000614-step-temp-variable"
summary: "Security review of the temp folder variable, the runner folder, and the workspace guard."
---
# Security Report - 0000614-step-temp-variable

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The runner builds a folder name from `RAVINTIO_STEP_TMP`. The value comes from the driver, not from a user. | `tests/run-tests.sh` | Low | The runner uses the path only if it names an existing folder. It makes the folder with `mktemp -d`, mode 0700. |
| `rm -rf "$RUN_TMP"` removes the run folder. | `tests/run-tests.sh` `remove_run_tmp` | Low | It removes only the folder `mktemp` returned. The runner never removes `RAVINTIO_STEP_TMP` itself. |
| `require_workspace` signals `$$` with `TERM`. | `tests/helpers/assert.sh` | Low | It signals only the suite shell that sourced the helper. |
| Injection, credentials, path traversal, and dependencies. | none | none | The change adds no input parsing, no secret, and no dependency. |

Overall risk: low. No critical or high finding. R-001 to R-003 of the risk register stay open and low.
