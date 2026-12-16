---
title: "Verification report - 0000899"
summary: "Observed behaviour for each acceptance criterion."
---
# Verification report

The scripts ran from the installed pack in this worktree. Activation ran in temp repos with a stand-in `gh`.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 to AC-3 | `test-0000899-req-001-chart-link-check.sh` runs the script in temp repos | verified | 9 assertions pass, with exit codes 1, 0, and 2 |
| REQ-001 on this branch | ran the script against the initiative branch | verified | printed `chart-link-check: clean`, exit 0 |
| REQ-002 AC-1 | ran the script on a copy of the archive with no active chart | verified | `all 22 steps have a retrospective`, exit 0 |
| REQ-002 AC-2 | suite runs it with no chart | verified | exit 2 |
| REQ-003 AC-1 to AC-3 | suite runs activation and then the status script | verified | log moved, `no live stops`, lock kept logs, symlink refused |
| Delivery rule text | rule assertion on `rm-delivery-steps` | verified | names `--initiative` |
| CI workflow step | the PR run | not-verifiable | runs only on GitHub, checked at the PR |
