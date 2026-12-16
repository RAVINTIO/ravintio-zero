// 0000842 req-011 to req-016: in a step session, gate-write refuses a write outside the worktree
// (ADR-0398). The suite builds a fake worktree and a fake main tree under one temp folder that
// sits outside every allowed system folder, then pipes JSON to the hook.
import { spawnSync } from "node:child_process";
import {
  existsSync, mkdirSync, mkdtempSync, readFileSync, realpathSync, rmSync, symlinkSync,
  writeFileSync, copyFileSync, readdirSync,
} from "node:fs";
import { homedir } from "node:os";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const here = dirname(fileURLToPath(import.meta.url));
const HOOK_DIR = resolve(here, "../hooks/enforcement");
const HOOK = join(HOOK_DIR, "gate-write.mjs");

let PASS = 0;
let FAIL = 0;
function check(expected, actual, label) {
  if (String(expected) === String(actual)) {
    console.log(`  PASS: ${label}`);
    PASS++;
  } else {
    console.log(`  FAIL: ${label}\n        expected: ${expected}\n        actual:   ${actual}`);
    FAIL++;
  }
}
function checkHas(text, needle, label) {
  check(true, text.includes(needle), `${label} (message names ${needle})`);
}

// The temp folder must sit outside /tmp, /private/tmp, /var/folders, and /dev, which the rule
// allows. A step session offers RAVINTIO_STEP_TMP. Any other session uses the repo's _temp. If that
// folder sits under an allowed folder, as in a clean clone on macOS, the suite uses its own folder
// under the home folder and removes it at exit (0000901).
function repoRoot() {
  let d = here;
  for (;;) {
    if (existsSync(join(d, ".git"))) return d;
    const up = dirname(d);
    if (up === d) return here;
    d = up;
  }
}
const ALLOWED = ["/tmp/", "/private/tmp/", "/var/folders/", "/private/var/folders/", "/dev/"];
const allowed = (p) => ALLOWED.some((a) => p.startsWith(a));
const stepTmp = process.env.RAVINTIO_STEP_TMP;
const base = stepTmp && existsSync(stepTmp) ? stepTmp : join(repoRoot(), "_temp");
mkdirSync(base, { recursive: true });
const underSystem = allowed(`${realpathSync(base)}/`);
const T = realpathSync(mkdtempSync(underSystem ? join(homedir(), ".ravintio-gw842-") : join(base, "gw842-")));
process.on("exit", () => {
  try { rmSync(T, { recursive: true, force: true }); } catch {}
});
check(false, allowed(T), "setup: the temp folder sits outside the allowed system folders");

const MAIN = join(T, "main");
const WT = join(T, "wt");
const SCRATCH = join(T, "scratch");
const CONTROL = join(T, "control");
const SYS = join(T, "sys");
for (const d of [
  join(MAIN, "docs"), join(MAIN, "plan", "_archive", "x"), join(WT, "plan", "current"),
  join(WT, "docs"), join(WT, "src", "comp"), join(WT, "scripts"), SCRATCH, CONTROL, SYS,
]) mkdirSync(d, { recursive: true });
writeFileSync(join(WT, "plan", ".orchestrator-active"), "");
writeFileSync(join(WT, "plan", "current", "design.md"),
  "## Component Paths\n- src/comp\n- docs/\n\n## Scope\n- In: test\n");
symlinkSync(join(MAIN, "docs"), join(WT, "link"));

const BASE_ENV = { ...process.env };
for (const k of Object.keys(BASE_ENV)) if (k.startsWith("RAVINTIO_")) delete BASE_ENV[k];
const STEP_ENV = {
  ...BASE_ENV, RAVINTIO_INITIATIVE_STEP: "1", RAVINTIO_STEP_TMP: SCRATCH,
  RAVINTIO_INITIATIVE_CONTROL: CONTROL, TMPDIR: SYS,
};
const HUMAN_ENV = { ...BASE_ENV, TMPDIR: SYS };

function run(hook, env, payload, cwd = WT) {
  const input = typeof payload === "string" ? payload : JSON.stringify({ cwd, ...payload });
  const r = spawnSync("node", [hook], { input, encoding: "utf8", env });
  return { code: r.status ?? 1, out: (r.stdout ?? "") + (r.stderr ?? "") };
}
const write = (file_path) => ({ tool_name: "Write", tool_input: { file_path } });
const edit = (path) => ({ tool_name: "Edit", tool_input: { path } });
const bash = (command) => ({ tool_name: "Bash", tool_input: { command } });
const step = (p, cwd) => run(HOOK, STEP_ENV, p, cwd);
const human = (p, cwd) => run(HOOK, HUMAN_ENV, p, cwd);

console.log("\n=== REQ-011: Write and Edit outside the worktree ===");
let r = step(write(join(MAIN, "plan", "_archive", "x", "build-report.md")));
check(2, r.code, "AC-1 req-011 absolute main-tree Write exits 2");
checkHas(r.out, WT, "AC-1 req-011");
checkHas(r.out, join(MAIN, "plan", "_archive", "x", "build-report.md"), "AC-1 req-011");
checkHas(r.out, "hook-enforcement.md", "AC-1 req-011");
r = step(edit("../main/docs/about.md"));
check(2, r.code, "AC-2 req-011 .. traversal Edit exits 2");
checkHas(r.out, join(MAIN, "docs", "about.md"), "AC-2 req-011");
r = step(write(join(WT, "link", "new.md")));
check(2, r.code, "AC-3 req-011 Write below a symlink out of the worktree exits 2");
checkHas(r.out, join(MAIN, "docs", "new.md"), "AC-3 req-011");
writeFileSync(join(MAIN, "docs", "old.md"), "x");
check(2, step(edit(join(WT, "link", "old.md"))).code, "AC-3 req-011 Edit of an existing file below the link exits 2");
check(2, step({ tool_name: "Write", tool_input: { path: join(MAIN, "a.md") } }).code, "req-011 path key exits 2");
check(2, step(write(join(T, "elsewhere", "deep", "x.md"))).code, "req-011 new file in missing folders outside exits 2");
check(0, step(write(join(WT, "docs", "about.md"))).code, "req-011 target in the worktree still exits 0");

console.log("\n=== REQ-012: shell redirects outside the worktree ===");
r = step(bash(`echo x > ${MAIN}/docs/a.md`));
check(2, r.code, "AC-1 req-012 plain redirect exits 2");
checkHas(r.out, WT, "AC-1 req-012");
checkHas(r.out, join(MAIN, "docs", "a.md"), "AC-1 req-012");
check(2, step(bash(`(cd ${MAIN}; echo x > a.md)`)).code, "AC-2 req-012 cd then redirect in a subshell exits 2");
check(2, step(bash(`(echo x) > ${MAIN}/a.md`)).code, "AC-2 req-012 redirect after a subshell exits 2");
check(2, step(bash(`cd ${MAIN} && echo x > a.md`)).code, "AC-3 req-012 redirect after cd exits 2");
check(2, step(bash("echo x > ../main/a.md")).code, "req-012 relative redirect out of the worktree exits 2");
check(2, step(bash(`ls && echo x 2> ${MAIN}/err`)).code, "req-012 fd-prefixed redirect exits 2");
check(0, step(bash("echo x > docs/a.md")).code, "req-012 redirect inside the worktree exits 0");
check(0, step(bash(`cd ${WT}/docs && echo x > a.md`)).code, "req-012 redirect after cd inside the worktree exits 0");

console.log("\n=== REQ-013: case, brace group and heredoc ===");
check(2, step(bash(`case x in x) echo y > ${MAIN}/a.md;; esac`)).code, "AC-1 req-013 case arm exits 2");
check(2, step(bash(`{ echo x; } > ${MAIN}/a.md`)).code, "AC-2 req-013 brace group exits 2");
check(2, step(bash(`cat > ${MAIN}/a.md <<EOF\nbody\nEOF\n`)).code, "AC-3 req-013 heredoc target exits 2");
check(0, step(bash(`cat > docs/a.md <<'EOF'\necho y > ${MAIN}/zz\nfoo > ${MAIN}/yy\nEOF\n`)).code,
  "AC-3 req-013 a heredoc body that holds a redirect to the main tree causes no refusal");

console.log("\n=== REQ-014: tee, sed -i and append forms ===");
check(2, step(bash(`echo x | tee ${MAIN}/a.md`)).code, "AC-1 req-014 tee exits 2");
check(2, step(bash(`sed -i s/a/b/ ${MAIN}/a.md`)).code, "AC-2 req-014 sed -i exits 2");
check(2, step(bash(`sed -i '' s/a/b/ ${MAIN}/a.md`)).code, "req-014 macOS sed -i '' exits 2");
check(2, step(bash(`echo x >> ${MAIN}/a.md`)).code, "AC-3 req-014 >> exits 2");
check(2, step(bash(`echo x >| ${MAIN}/a.md`)).code, "AC-3 req-014 >| exits 2");
check(2, step(bash(`echo x &> ${MAIN}/a.md`)).code, "AC-3 req-014 &> exits 2");
check(2, step(bash(`echo x &>> ${MAIN}/a.md`)).code, "AC-3 req-014 &>> exits 2");
check(0, step(bash("echo x | tee docs/a.md")).code, "req-014 tee inside the worktree exits 0");
check(0, step(bash(`sed 's/a/b/' ${MAIN}/a.md`)).code, "req-014 sed with no in-place flag exits 0");

console.log("\n=== REQ-015: allowed targets and the design checks ===");
check(0, step(write(join(WT, "docs", "about.md"))).code, "AC-1 req-015 worktree docs Write exits 0");
check(0, step(write(join(WT, "src", "comp", "a.js"))).code, "AC-1 req-015 worktree component Write exits 0");
for (const [name, dir] of [["step temp", SCRATCH], ["control", CONTROL], ["os.tmpdir", SYS]]) {
  check(0, step(bash(`echo x > ${dir}/f.txt`)).code, `AC-2 req-015 redirect to the ${name} folder exits 0`);
  check(0, step(write(join(dir, "w.txt"))).code, `AC-2 req-015 Write to the ${name} folder exits 0`);
}
check(0, step(bash("echo x > /dev/null")).code, "AC-2 req-015 redirect to /dev/null exits 0");
check(0, step(bash("echo x > /tmp/gw842-a.txt")).code, "AC-2 req-015 redirect to /tmp exits 0");
check(0, step(bash("echo x > /private/tmp/gw842-a.txt")).code, "AC-2 req-015 redirect to /private/tmp exits 0");
check(0, step(bash("echo x > /var/folders/gw842/a.txt")).code, "AC-2 req-015 redirect to /var/folders exits 0");
check(0, step(bash(`echo x | tee ${SCRATCH}/t.txt`)).code, "AC-2 req-015 tee into the step temp folder exits 0");
check(0, step(bash(`(cd ${SCRATCH}; echo x > a.md)`)).code, "AC-2 req-015 subshell redirect in the step temp folder exits 0");
r = step(write(join(WT, "scripts", "a.mjs")));
check(2, r.code, "AC-3 req-015 worktree path outside the design exits 2");
checkHas(r.out, "is not covered by the confirmed design", "AC-3 req-015");
check(0, step(write(join(WT, "plan", "current", "x.md"))).code,
  "req-015 plan/current with the sentinel still exits 0 inside the worktree");
rmSync(join(WT, "plan", ".orchestrator-active"));
r = step(write(join(WT, "plan", "current", "x.md")));
check(2, r.code, "req-015 missing sentinel still exits 2 inside the worktree");
checkHas(r.out, "orchestrator sentinel", "req-015 sentinel");
writeFileSync(join(WT, "plan", ".orchestrator-active"), "");
console.log("  prefix lookalikes of an allowed folder:");
for (const p of [
  "/tmpx/a.md", "/private/tmpx/a.md", "/var/foldersx/a.md", "/devx/a.md",
  `${SCRATCH}x/a.md`, `${CONTROL}x/a.md`, `${SYS}x/a.md`, "/tmp.evil/a.md",
]) {
  check(2, step(write(p)).code, `req-015 Write to ${p.replace(T, "{T}")} exits 2`);
  check(2, step(bash(`echo x > ${p}`)).code, `req-015 redirect to ${p.replace(T, "{T}")} exits 2`);
}
check(2, step(write(`${SCRATCH}/../main/a.md`)).code, "req-015 .. out of the step temp folder exits 2");
symlinkSync(MAIN, join(SCRATCH, "out"));
check(2, step(write(join(SCRATCH, "out", "a.md"))).code, "req-015 symlink out of the step temp folder exits 2");

console.log("\n=== REQ-016: nothing changes outside a step session ===");
check(0, human(write(join(MAIN, "docs", "a.md"))).code, "AC-1 req-016 human Write outside the project exits 0");
check(0, human(bash(`echo x > ${MAIN}/docs/a.md`)).code, "AC-1 req-016 human redirect outside the project exits 0");
check(0, human(edit("../main/docs/a.md")).code, "AC-1 req-016 human .. Edit outside the project exits 0");
check(0, run(HOOK, { ...HUMAN_ENV, RAVINTIO_INITIATIVE_STEP: "0" }, write(join(MAIN, "a.md"))).code,
  "req-016 RAVINTIO_INITIATIVE_STEP=0 keeps the old result");
check(0, run(HOOK, { ...HUMAN_ENV, RAVINTIO_INITIATIVE_STEP: "" }, write(join(MAIN, "a.md"))).code,
  "req-016 empty RAVINTIO_INITIATIVE_STEP keeps the old result");
for (const cmd of ['echo x > "$OUT"', "echo x > `mktemp`", "echo x > $(mktemp)", 'cat > "$MAIN/a.md"', "cd $X && echo x > a.md", "echo x > ${OUT}/a"]) {
  check(0, step(bash(cmd)).code, `AC-3 req-016 unreadable target passes: ${cmd}`);
}
check(0, step(bash("echo 'a > /elsewhere/b'")).code, "req-016 quoted redirect text passes");
check(0, step("not json").code, "req-016 a hook error exits 0 in a step session");
check(0, step(JSON.stringify({ cwd: join(T, "no-such-cwd"), tool_name: "Write", tool_input: {} })).code,
  "req-016 a call with no target exits 0");

// The corpus holds inputs that the old hook may refuse. No input may move from 2 to 0.
const corpus = [
  write(join(WT, "scripts", "a.mjs")), write(join(WT, "plan", "current", "x.md")),
  write(join(WT, "src", "other", "a.js")), edit("scripts/b.mjs"), write("scripts/c.mjs"),
  bash("echo x > scripts/a.mjs"), bash("(cd scripts; echo x > a.mjs)"), bash("(echo x) > scripts/a.mjs"),
  bash("case x in x) echo y > scripts/a.md;; esac"), bash("{ echo x; } > scripts/a.md"),
  bash("cat > scripts/a.md <<EOF\nbody\nEOF\n"), bash("echo x | tee scripts/a.md"),
  bash("sed -i s/a/b/ scripts/a.md"), bash("echo x >> scripts/a.md"), bash("echo x >| scripts/a.md"),
  bash("echo x &> scripts/a.md"), bash("echo x &>> scripts/a.md"), bash("cd scripts && echo x > a.md"),
  bash("echo x > plan/current/y.md"), bash(`echo x > ${WT}/scripts/a.md`),
  write(join(MAIN, "a.md")), bash(`echo x > ${MAIN}/a.md`), bash(`echo x > $OUT`),
  write("/tmpx/a.md"), write("/dev/null"), bash("echo x > /dev/null"), bash("echo > /tmp/x"),
  write(join(WT, "docs", "about.md")), write(join(WT, "src", "comp", "a.js")),
  bash("ls"), bash('echo "a > b"'), "not json",
].map((p) => (typeof p === "string" ? p : { ...p }));

console.log("\n=== REQ-016 AC-2: the new hook refuses every input that the old hook refuses ===");
function oldHookPath() {
  const git = (args) => spawnSync("git", args, { cwd: HOOK_DIR, encoding: "utf8" });
  const log = git(["log", "--format=%H", "-n", "40", "--", "gate-write.mjs"]);
  if (log.status !== 0) return null;
  for (const rev of log.stdout.split("\n").filter(Boolean)) {
    const show = git(["show", `${rev}:./gate-write.mjs`]);
    if (show.status === 0 && !show.stdout.includes("RAVINTIO_INITIATIVE_STEP")) {
      const dir = join(T, "old-hook");
      mkdirSync(dir, { recursive: true });
      for (const f of readdirSync(HOOK_DIR)) {
        if (f.endsWith(".mjs")) copyFileSync(join(HOOK_DIR, f), join(dir, f));
      }
      writeFileSync(join(dir, "gate-write.mjs"), show.stdout);
      return join(dir, "gate-write.mjs");
    }
  }
  return null;
}
const OLD = oldHookPath();
if (!OLD) {
  console.log("  SKIP: no earlier revision of gate-write.mjs without the step rule, so the comparison has no old hook");
} else {
  let refused = 0;
  corpus.forEach((p, i) => {
    for (const [mode, env] of [["step", STEP_ENV], ["human", HUMAN_ENV]]) {
      const was = run(OLD, env, p).code;
      const now = run(HOOK, env, p).code;
      if (was === 2) {
        refused++;
        check(2, now, `AC-2 req-016 corpus input ${i} refused before and still refused in a ${mode} session`);
      } else if (mode === "human") {
        check(was, now, `AC-2 req-016 corpus input ${i} keeps its old result in a human session`);
      }
    }
  });
  check(true, refused >= 20, `AC-2 req-016 the corpus holds at least 20 inputs that the old hook refuses (${refused})`);
}

console.log(`\nPassed: ${PASS}  Failed: ${FAIL}`);
process.exit(FAIL === 0 ? 0 : 1);
