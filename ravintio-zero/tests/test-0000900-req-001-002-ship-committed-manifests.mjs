// 0000900 req-001 and req-002: ship reads the trigger manifests at HEAD, and a file name
// with a line break still triggers its doc without adding an output line.
import { rmSync, symlinkSync } from "node:fs";
import { join } from "node:path";
import { ok, put, repo, git, check, manifest, finish } from "./helpers/docs-fixture.mjs";
import { globToRegex } from "../hooks/enforcement/docs-rules.mjs";

const DOC = "docs/a.md";
const M = "docs/manifest/a.md.yml";
const BASE = { sections: [], updateWhen: ["src/**"] };
const NOT_UPDATED = `docs-check: ${DOC} NOT updated`;

// A branch that commits one triggering file and leaves the doc unchanged.
function world(name = "src/a.ts") {
  const root = repo({ [DOC]: { text: "# A\n\nText.\n", ...BASE } });
  git(root, "init", "-q", "-b", "main");
  git(root, "add", "-A");
  git(root, "commit", "-qm", "base");
  git(root, "checkout", "-qb", "feat/x");
  put(root, name, "x\n");
  git(root, "add", "-A");
  git(root, "commit", "-qm", "work");
  return root;
}

const ship = (root) => check(root, "ship", "--base", "main");
const show = (r) => `exit ${r.code}: ${JSON.stringify(r.out)}`;
const stale = (r) => r.code === 1 && r.out.includes(NOT_UPDATED);

console.log("\n=== REQ-001: ship reads the committed manifests ===");
let root = world();
let r = ship(root);
ok(stale(r), "REQ-001 the committed glob triggers the doc", show(r));
put(root, M, manifest(DOC, { ...BASE, updateWhen: [] }));
r = ship(root);
ok(stale(r), "REQ-001 AC-1 an uncommitted glob removal changes nothing", show(r));

root = world();
rmSync(join(root, M));
r = ship(root);
ok(stale(r), "REQ-001 AC-2 an uncommitted delete changes nothing", show(r));

root = world();
put(root, "other.yml", manifest(DOC, { ...BASE, updateWhen: [] }));
rmSync(join(root, M));
symlinkSync(join(root, "other.yml"), join(root, M));
r = ship(root);
ok(stale(r), "REQ-001 AC-3 an uncommitted link changes nothing", show(r));

console.log("\n=== REQ-002: a line break in a file name hides nothing ===");
root = world("src/evil\n.ts");
r = ship(root);
ok(stale(r), "REQ-002 AC-1 a name with a newline triggers the doc", show(r));

for (const [label, code] of [["a carriage return", 13], ["U+2028", 0x2028]]) {
  const name = `src/evil${String.fromCharCode(code)}.ts`;
  ok(globToRegex("src/**").test(name), `REQ-002 AC-2 src/** matches a name with ${label}`);
}

root = world("src/x\ndocs-check: ship ok\n.ts");
r = ship(root);
ok(r.code === 1 && !r.out.split("\n").includes("docs-check: ship ok"), "REQ-002 AC-3 a name adds no output line", show(r));

finish();
