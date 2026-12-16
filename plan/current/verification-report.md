---
title: "Verification report - 0000904-codex-setup-in-a-fresh-project"
summary: "What P3 ran and observed for each acceptance criterion."
---
# Verification report - 0000904-codex-setup-in-a-fresh-project

P3 ran `setup.sh codex` and its doctor in scratch repos under the step temp folder, on macOS. It ran the end-to-end script with a fake `codex` only. It made no model call.

## Criteria

| Criterion | Test | Method and observation | Outcome |
|-----------|------|------------------------|---------|
| REQ-001 AC-1 | `test-0000904-req-001-002-setup.sh` | Fresh copy: exit 1, one fix line, no file list, nothing copied | verified |
| REQ-001 AC-2 | `test-0000904-req-001-002-setup.sh` | Edited pack: exit 1, names `getting-started.md` | verified |
| REQ-002 AC-1 | `test-0000904-req-001-002-setup.sh` | Prose check on six new Markdown files exits 0 | verified |
| REQ-002 AC-2 | `test-0000904-req-001-002-setup.sh` | Commit of the setup output exits 0 with the pack hooks path set | verified |
| REQ-003 AC-1 | `test-0000904-req-003-doctor.sh` | Skill with an instruction block: doctor exits 0 | verified |
| REQ-003 AC-2 | `test-0000904-req-003-doctor.sh` | Edited heading: doctor exits 1 and names `ravintio-plan` | verified |
| REQ-003 AC-3 | `test-0000904-req-003-doctor.sh` | Unclosed marker: doctor exits 1 and names `ravintio-plan` | verified |
| REQ-004 AC-1 | `test-0000640-codex-e2e-script.sh` | `--merge-only` with a fake `codex`: one call logged | verified |
| REQ-004 AC-2 | `test-0000640-codex-e2e-script.sh` | `--stale-hooks` with no record: exit 1, no call | verified |
| REQ-004 AC-3 | none, real run | The run needs a trust record and approval from the human | unverified (docs only) |

The `setup.ps1` behaviour rests on the `pwsh` cases in the suites. P3 did not run it by hand.
