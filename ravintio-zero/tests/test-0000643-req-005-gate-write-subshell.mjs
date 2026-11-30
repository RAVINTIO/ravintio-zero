import { spawnSync } from "node:child_process";
import { existsSync, readFileSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { GATE_WRITE, check, makeProject, finish } from "./helpers/gate-write-harness.mjs";

function bash(cwd, command) {
  const r = spawnSync("node", [GATE_WRITE], {
    input: JSON.stringify({ cwd, tool_name: "Bash", tool_input: { command } }),
    encoding: "utf8",
  });
  return { status: r.status ?? 1, out: `${r.stdout ?? ""}${r.stderr ?? ""}` };
}

function repoRoot() {
  let dir = dirname(fileURLToPath(import.meta.url));
  for (let k = 0; k < 6; k++) {
    if (existsSync(join(dir, "docs", "adr", "0372-gate-write-root-file-and-cd.md"))) return dir;
    dir = resolve(dir, "..");
  }
  return null;
}

console.log("\n=== REQ-005: gate-write restores the folder when a subshell closes ===");

// The design lists src/comp and no root file.
const dsg = makeProject({ design: true, sentinel: true });

check(2, bash(dsg, "(cd src/comp); echo x > a.txt").status, "AC-1 req-005 a subshell cd does not leak, exit 2");
check(0, bash(dsg, "cd src/comp && echo x > a.txt").status, "AC-2 req-005 a cd in the same shell still counts, exit 0");

const ac3 = bash(dsg, "(cd src/comp && echo x > a.txt); echo y > b.txt");
check(2, ac3.status, "AC-3 req-005 a write after the subshell closes is checked at the root, exit 2");
check(true, ac3.out.includes("'b.txt'") && !ac3.out.includes("a.txt"), "AC-3 req-005 the block names b.txt and not a.txt");
check(0, bash(dsg, "(cd src/comp && echo x > a.txt)").status, "AC-3 req-005 a write inside the subshell resolves in the folder, exit 0");

check(2, bash(dsg, "$(cd src/comp; echo x); echo y > b.txt").status, "req-005 a command substitution restores the folder, exit 2");
check(2, bash(dsg, "(cd src; (cd comp); echo x > a.txt)").status, "req-005 a nested subshell restores to its parent folder, exit 2");
check(0, bash(dsg, "(cd src; (cd comp); cd comp; echo x > a.txt)").status, "req-005 a cd after the nested subshell still counts, exit 0");
check(0, bash(dsg, "cd src/comp; ) ; echo x > a.txt").status, "req-005 a close with no open leaves the folder unchanged, exit 0");
check(0, bash(dsg, "cd src/comp; { echo x > a.txt; }").status, "req-005 a brace group keeps the folder, exit 0");
check(0, bash(dsg, "(cd src/comp; echo x) > out.txt").status, "req-005 a redirect after the close keeps its current result, exit 0");
check(2, bash(dsg, "(cd src; echo x) > out.txt").status, "req-005 a redirect after the close keeps its current block, exit 2");

const root = repoRoot();
const hook = readFileSync(GATE_WRITE, "utf8");
const adr = root ? readFileSync(join(root, "docs", "adr", "0372-gate-write-root-file-and-cd.md"), "utf8") : "";
const limit = /known limit/i;
const hookLimit = hook.split(/(?<=\.)\s/).some((s) => limit.test(s) && /subshell/i.test(s));
const adrLimit = adr.split(/(?<=\.)\s/).some((s) => limit.test(s) && /subshell/i.test(s));
check(true, root !== null, "req-005 ADR-0372 is found from the test folder");
check(false, hookLimit, "req-005 gate-write.mjs no longer calls the subshell case a known limit");
check(false, adrLimit, "req-005 ADR-0372 no longer calls the subshell case a known limit");
check(false, /subshell[^\n]*for later commands in the hook only/.test(adr), "req-005 ADR-0372 drops the subshell negative consequence");
check(true, /subshell closes/.test(adr), "req-005 ADR-0372 says a subshell cd lasts until the subshell closes");
finish();
