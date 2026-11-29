# Verification report - 0000624-setup-ignores-initiative-ack

## What ran

Each check ran `setup.sh claude-code` from a copy of the pack in a scratch repo under `$RAVINTIO_STEP_TMP`. The repo held one commit. The agent removed each scratch repo afterwards. No service started. The PowerShell check used `/opt/homebrew/bin/pwsh`.

## Criteria

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| AC-1 Pack file holds the line | `grep -cxF plan/.initiative-ack` on the pack `.gitignore` in both trees | verified | Count 1 in each tree. The test also reads it. |
| AC-2 Own `.gitignore` gains the lines | Setup on a repo whose `.gitignore` held `node_modules/` with no final newline | verified | Setup printed `+ .gitignore (added required lines: plan/.initiative-ack plan/.prefix-misses.log)`. The file then held `node_modules/` and the two lines, each on its own line. `git check-ignore plan/.initiative-ack` printed the path and exited 0. |
| AC-3 A second run adds nothing | Setup again on the same repo | verified | Setup printed `- .gitignore (already holds the required lines)`. The test shows the file did not change. |
| No `.gitignore` case | Setup on a repo with no `.gitignore` | verified | Setup printed `+ .gitignore (copied)`, and `git check-ignore plan/.initiative-ack` exited 0. |
| `setup.ps1` carries the same list | `pwsh -NoProfile -File ravintio-zero/setup.ps1 claude-code` on a repo whose `.gitignore` held `node_modules/` with no final newline, run twice | verified | Run 1 printed `+ .gitignore (added required lines: plan/.initiative-ack plan/.prefix-misses.log)`. The file held each line on its own line, and `git check-ignore plan/.initiative-ack` printed the path. Run 2 printed `- .gitignore (already holds the required lines)`, and the ack line appeared once. |
