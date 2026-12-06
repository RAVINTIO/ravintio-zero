// 0000750 req-001 to req-003: ship compares each changed doc manifest with the merge base.
// Ship reads committed files and no command. The suite therefore commits the shell
// bypass forms as manifest text.
import { readFileSync, renameSync, rmSync, symlinkSync } from "node:fs";
import { join } from "node:path";
import { ok, put, repo, git, check, manifest, finish } from "./helpers/docs-fixture.mjs";

const DOC = "docs/a.md";
const M = "docs/manifest/a.md.yml";
const ADR_M = "docs/manifest/adr.yml";
const NESTED_DOC = "docs/guides/b.md";
const NESTED_M = "docs/manifest/guides/b.md.yml";
// No fixture change matches these globs, so no doc is triggered.
const GLOBS = ["src/hooks/**", "src/skills/**"];
const BASE = { sections: [], updateWhen: GLOBS, words: 900, items: 9 };

const aManifest = (over = {}) => manifest(DOC, { ...BASE, ...over });
const adrManifest = (over = {}) => manifest("docs/adr/", { type: "decision record", sections: [], ...over });
const nestedManifest = (over = {}) => manifest(NESTED_DOC, { ...BASE, ...over });

const commit = (root) => {
  git(root, "add", "-A");
  git(root, "commit", "-qm", "work");
};

// A repo with a base commit on main and an empty feature branch.
function world(base = {}) {
  const root = repo({
    [DOC]: { text: "# A\n\nText.\n", ...BASE, ...base },
    [NESTED_DOC]: { text: "# B\n\nText.\n", ...BASE },
  });
  put(root, ADR_M, adrManifest());
  git(root, "init", "-q", "-b", "main");
  git(root, "add", "-A");
  git(root, "commit", "-qm", "base");
  git(root, "checkout", "-qb", "feat/x");
  return root;
}

const ship = (root) => check(root, "ship", "--base", "main");
const linesOf = (r) => r.out.split("\n");
const show = (r) => `exit ${r.code}: ${JSON.stringify(r.out)}`;
const hasFinding = (r, path, kind) => linesOf(r).some((l) => l.startsWith(`${path} ${kind}: `));
const fails = (r, path, kind) => r.code === 1 && hasFinding(r, path, kind);
const weakened = (r) => linesOf(r).filter((l) => l.includes("weakened:"));
const sameLines = (r, expected) => JSON.stringify(weakened(r).sort()) === JSON.stringify([...expected].sort());
const removed = (path, glob) =>
  `docs-check: ${path} weakened: removed update_when glob ${JSON.stringify(glob.slice(0, 200))}`;
const raised = (path, limit, from, to) => `docs-check: ${path} weakened: raised limits.${limit} from ${from} to ${to}`;
const allRemoved = (path) => GLOBS.map((g) => removed(path, g));
// Exit 0, no starter or manifest finding, and exactly the expected weakening lines.
const passesWith = (r, expected = []) =>
  r.code === 0 && !r.out.includes("starter-added") && !r.out.includes("invalid-manifest") && sameLines(r, expected);

let root;
let r;

console.log("\n=== REQ-001: starter mode fails ship ===");
for (const mode of ["starter", '"starter"', "'starter'"]) {
  root = world();
  put(root, M, aManifest({ mode }));
  commit(root);
  r = ship(root);
  ok(fails(r, M, "starter-added"), `REQ-001 AC-1 a base manifest that gains mode: ${mode} fails`, show(r));
  ok(!r.out.includes("docs-check: ship ok"), `REQ-001 AC-1 mode: ${mode} prints no ship ok line`, show(r));
}

root = world();
put(root, ADR_M, adrManifest({ mode: "starter" }));
commit(root);
r = ship(root);
ok(fails(r, ADR_M, "starter-added"), "REQ-001 AC-1 the adr.yml manifest that gains starter mode fails", show(r));

root = world();
put(root, M, aManifest({ mode: "starter" }));
put(root, NESTED_M, nestedManifest({ mode: "starter" }));
commit(root);
r = ship(root);
ok(fails(r, M, "starter-added") && fails(r, NESTED_M, "starter-added"),
  "REQ-001 AC-1 each of two manifests, one nested, gets its own starter-added line", show(r));

// The base branch gains the same key later, so only the merge base lacks it.
root = world();
put(root, M, aManifest({ mode: "starter" }));
commit(root);
git(root, "checkout", "-q", "main");
put(root, M, aManifest({ mode: "starter" }));
// A distinct message, so the two branch commits never share an id.
git(root, "add", "-A");
git(root, "commit", "-qm", "main gains the key");
git(root, "checkout", "-q", "feat/x");
r = ship(root);
ok(fails(r, M, "starter-added"), "REQ-001 AC-1 the compare reads the merge base, not the tip of the base", show(r));

root = world();
put(root, "docs/b.md", "# B\n\nText.\n");
r = check(root, "init");
ok(r.code === 0 && readFileSync(join(root, "docs/manifest/b.md.yml"), "utf8").includes("mode: starter"),
  "REQ-001 AC-2 init writes a starter manifest for the added doc", show(r));
commit(root);
r = ship(root);
ok(passesWith(r), "REQ-001 AC-2 a new starter manifest from init passes", show(r));

root = world({ mode: "starter" });
put(root, M, aManifest({ mode: "starter" }).replace("This doc covers the fixture.", "This doc covers more."));
commit(root);
r = ship(root);
ok(passesWith(r), "REQ-001 AC-3 a base starter manifest with an edited key passes", show(r));

root = world({ mode: "starter" });
put(root, M, aManifest({ mode: '"starter"' }));
commit(root);
r = ship(root);
ok(passesWith(r), "REQ-001 AC-3 a base starter manifest that quotes its mode passes", show(r));

console.log("\n=== REQ-002: weakening report ===");
root = world();
put(root, M, aManifest({ updateWhen: ["src/hooks/gate-*.mjs"] }));
commit(root);
r = ship(root);
ok(passesWith(r, allRemoved(M)), "REQ-002 AC-1 a removed glob and a narrowed glob each print one line and exit 0", show(r));

root = world();
put(root, M, aManifest({ updateWhen: [GLOBS[1]] }));
commit(root);
r = ship(root);
ok(passesWith(r, [removed(M, GLOBS[0])]), "REQ-002 AC-1 a kept glob prints no line", show(r));

root = world();
put(root, M, aManifest({ updateWhen: [GLOBS[1], "src/more/**", GLOBS[0]] }));
commit(root);
r = ship(root);
ok(passesWith(r), "REQ-002 AC-1 reordered and added globs print no line", show(r));

// The manifest helper wraps each glob in double quotes, so this passes the JSON body.
const inQuotes = (g) => JSON.stringify(g).slice(1, -1);
const LONG = `src/${"a".repeat(196)}${"b".repeat(100)}`;
const ODD = 'src/x\nforged "line"\u001b[31m';
root = world({ updateWhen: [LONG, ODD].map(inQuotes) });
put(root, M, aManifest({ updateWhen: [] }));
commit(root);
r = ship(root);
ok(weakened(r).includes(removed(M, LONG)), "REQ-002 AC-1 a printed glob is cut to 200 characters", show(r));
ok(weakened(r).includes(removed(M, ODD)), "REQ-002 AC-1 JSON.stringify escapes a printed glob", show(r));
ok(r.code === 0 && !r.out.includes("\u001b") && !linesOf(r).some((l) => l.startsWith("forged")),
  "REQ-002 AC-1 a glob adds no raw control character and no extra line", show(r));

// The values differ in length, so a text compare of the numbers gives the wrong answer.
root = world();
put(root, M, aManifest({ words: 1000, items: 10 }));
commit(root);
r = ship(root);
ok(passesWith(r, [raised(M, "words", 900, 1000), raised(M, "list_items", 9, 10)]),
  "REQ-002 AC-2 two raised limits each print one line and exit 0", show(r));

root = world({ words: 1000, items: 10 });
put(root, M, aManifest({ words: 900, items: 9 }));
commit(root);
r = ship(root);
ok(passesWith(r), "REQ-002 AC-2 two lowered limits print no line", show(r));

root = world();
put(root, M, aManifest({ words: 1000, items: 8 }));
commit(root);
r = ship(root);
ok(passesWith(r, [raised(M, "words", 900, 1000)]), "REQ-002 AC-2 only the raised limit of a mixed edit prints", show(r));

root = world();
put(root, ADR_M, adrManifest({ items: 11 }));
commit(root);
r = ship(root);
ok(passesWith(r, [raised(ADR_M, "list_items", 10, 11)]), "REQ-002 AC-2 a raised limit in adr.yml prints", show(r));

const losses = {
  "a deleted manifest": (w) => rmSync(join(w, M)),
  "a manifest deleted with its doc": (w) => {
    rmSync(join(w, M));
    rmSync(join(w, DOC));
  },
  "a manifest renamed away from .yml": (w) => renameSync(join(w, M), join(w, `${M}.off`)),
  "a manifest renamed with its doc into starter mode": (w) => {
    renameSync(join(w, DOC), join(w, "docs/c.md"));
    rmSync(join(w, M));
    put(w, "docs/manifest/c.md.yml", manifest("docs/c.md", { ...BASE, mode: "starter" }));
  },
};
for (const [name, act] of Object.entries(losses)) {
  root = world();
  act(root);
  commit(root);
  r = ship(root);
  ok(passesWith(r, allRemoved(M)), `REQ-002 AC-3 ${name} prints each base glob and exits 0`, show(r));
}

root = world();
rmSync(join(root, NESTED_M));
commit(root);
r = ship(root);
ok(passesWith(r, allRemoved(NESTED_M)), "REQ-002 AC-3 a deleted nested manifest prints each base glob", show(r));

root = world();
rmSync(join(root, ADR_M));
commit(root);
r = ship(root);
ok(passesWith(r), "REQ-002 AC-3 a deleted manifest with no glob prints no line", show(r));

root = world();
put(root, "docs/c.md", "# C\n\nText.\n");
put(root, "docs/manifest/c.md.yml", manifest("docs/c.md", { sections: [], words: 999999, items: 999 }));
commit(root);
r = ship(root);
ok(passesWith(r), "REQ-002 an added manifest has no base, so it prints no line", show(r));

root = world();
put(root, M, aManifest({ mode: "starter", updateWhen: [], words: 1000 }));
commit(root);
r = ship(root);
ok(fails(r, M, "starter-added") && sameLines(r, [...allRemoved(M), raised(M, "words", 900, 1000)]),
  "REQ-002 the weakening lines print beside a starter-added failure", show(r));

console.log("\n=== REQ-003: no hidden weakening ===");
root = world();
put(root, M, aManifest({ mode: "starter" }));
commit(root);
put(root, M, aManifest());
r = ship(root);
ok(fails(r, M, "starter-added"), "REQ-003 AC-1 an uncommitted revert of starter mode still fails", show(r));

root = world();
put(root, M, aManifest({ mode: "starter" }));
commit(root);
rmSync(join(root, M));
r = ship(root);
ok(fails(r, M, "starter-added"), "REQ-003 AC-1 an uncommitted delete of the manifest still fails", show(r));

root = world();
put(root, M, aManifest({ updateWhen: [], words: 1000 }));
commit(root);
put(root, M, aManifest());
r = ship(root);
ok(passesWith(r, [...allRemoved(M), raised(M, "words", 900, 1000)]),
  "REQ-003 AC-1 an uncommitted revert hides no weakening line", show(r));

root = world();
git(root, "rm", "-q", "--cached", M);
git(root, "commit", "-qm", "drop");
r = ship(root);
ok(passesWith(r, allRemoved(M)), "REQ-003 AC-1 a manifest removed from HEAD but left on disk prints each glob", show(r));

root = world();
put(root, "other.txt", "1\n");
commit(root);
put(root, M, aManifest({ mode: "starter", updateWhen: [], words: 1000 }));
r = ship(root);
ok(passesWith(r), "REQ-003 AC-1 an uncommitted edit with no commit behind it reports nothing", show(r));

root = world();
put(root, M, aManifest({ mode: "starter" }));
commit(root);
rmSync(join(root, "docs/manifest/manifest.schema.json"));
r = ship(root);
ok(fails(r, M, "starter-added"), "REQ-003 AC-1 an uncommitted delete of the schema still fails", show(r));

// A dangling link in place of the schema reads as absent, so it turns the rules off.
root = world();
rmSync(join(root, "docs/manifest/manifest.schema.json"));
symlinkSync("missing.json", join(root, "docs/manifest/manifest.schema.json"));
commit(root);
r = ship(root);
ok(fails(r, "docs/manifest/manifest.schema.json", "schema-removed"),
  "REQ-003 AC-2 a schema that becomes a link fails", show(r));

// Commits what `act` writes at a manifest path, then leaves a valid regular file on disk.
function hidden(act, path = M, valid = aManifest()) {
  const w = world();
  rmSync(join(w, path), { force: true });
  act(w, path);
  commit(w);
  rmSync(join(w, path));
  put(w, path, valid);
  return w;
}
const text = (body) => (w, path) => put(w, path, body);

root = hidden((w, path) => {
  put(w, "copy.yml", aManifest());
  symlinkSync("../../copy.yml", join(w, path));
});
ok(git(root, "ls-tree", "HEAD", M).startsWith("120000"), "REQ-003 AC-2 the fixture commits a link");
r = ship(root);
ok(fails(r, M, "invalid-manifest"), "REQ-003 AC-2 a link at HEAD with a valid working copy fails", show(r));

// The target of this link reads as a valid manifest, so only the file mode gives it away.
root = hidden((w, path) => symlinkSync(aManifest(), join(w, path)));
ok(git(root, "ls-tree", "HEAD", M).startsWith("120000"), "REQ-003 AC-2 the fixture commits a link with manifest text");
r = ship(root);
ok(fails(r, M, "invalid-manifest"), "REQ-003 AC-2 a link whose target reads as a manifest fails", show(r));

const unreadable = {
  "a duplicate key": `${aManifest()}owner: ravintio-plan\n`,
  "the path of another doc": manifest("docs/other.md", BASE),
  "a mode in parentheses": aManifest({ mode: "(starter)" }),
  "a mode that ends like a case pattern": aManifest({ mode: "starter)" }),
  "a mode behind a redirect sign": aManifest({ mode: "> starter" }),
  "a mode in a brace group": aManifest({ mode: "{ starter }" }),
};
for (const [name, body] of Object.entries(unreadable)) {
  root = hidden(text(body));
  r = ship(root);
  ok(fails(r, M, "invalid-manifest"), `REQ-003 AC-2 ${name} at HEAD with a valid working copy fails`, show(r));
}

const ADDED_M = "docs/manifest/c.md.yml";
const addedValid = manifest("docs/c.md", { sections: [] });
root = hidden(text(`${addedValid}owner: ravintio-plan\n`), ADDED_M, addedValid);
r = ship(root);
ok(fails(r, ADDED_M, "invalid-manifest"), "REQ-003 AC-2 an added manifest that is invalid at HEAD fails", show(r));

// Without its stored object, git lists the change and cannot read that version.
for (const ref of ["HEAD", "main"]) {
  root = world();
  put(root, M, aManifest({ words: 800 }));
  commit(root);
  const id = git(root, "rev-parse", `${ref}:${M}`);
  rmSync(join(root, ".git/objects", id.slice(0, 2), id.slice(2)), { force: true });
  r = ship(root);
  ok(r.code === 2, `REQ-003 a changed manifest that git cannot read at ${ref} exits 2`, show(r));
}

root = world();
put(root, "docs/manifest/README.md", `${readFileSync(join(root, "docs/manifest/README.md"), "utf8")}\nMore text.\n`);
put(root, "src/other.yml", "mode: starter\nmode: starter\n");
commit(root);
r = ship(root);
ok(passesWith(r), "REQ-003 a changed file that is no manifest is not compared", show(r));

finish();
