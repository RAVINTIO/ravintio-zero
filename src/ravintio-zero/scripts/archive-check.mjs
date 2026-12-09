#!/usr/bin/env node
// Checks that an archive commit holds the archive (0000842 REQ-008).
//
// Usage: node archive-check.mjs [--root dir]
//   --root   the repository folder. Default is the current folder.
//
// It reads `git diff --cached --name-status` and looks at the index only.
//   deletion   a D line under plan/current/
//   addition   an A line under plan/_archive/
// The script passes --no-renames, so git reports a rename as a deletion plus an addition.
// The script exits 1 with one stderr line if the index deletes a path under plan/current/
// and adds no path under plan/_archive/. It exits 0 for every other index, including an
// empty one. It exits 2 with one stderr line for a bad argument or a folder it cannot read.
// It runs git with no shell, reads the index, and writes no file.

import { execFileSync } from 'node:child_process';

const CURRENT = 'plan/current/';
const ARCHIVE = 'plan/_archive/';

function die(message) {
  process.stderr.write(`archive-check: ${message}\n`);
  process.exit(2);
}

const args = process.argv.slice(2);
let root = process.cwd();
for (let i = 0; i < args.length; i++) {
  if (args[i] === '--root') {
    root = args[++i];
    if (!root) die('--root needs a folder');
  } else {
    die(`unknown argument ${args[i]}. Usage: node archive-check.mjs [--root dir]`);
  }
}

let diff;
try {
  diff = execFileSync('git', ['-C', root, 'diff', '--cached', '--name-status', '-z', '--no-renames'], {
    encoding: 'utf8',
    stdio: ['ignore', 'pipe', 'pipe'],
  });
} catch {
  die(`cannot read the index in ${root}`);
}

// With --no-renames, git reports a rename as a delete plus an add, so each record is
// a status and one path. The -z form separates the fields with NUL and quotes no path.
const fields = diff.split('\0').filter(Boolean);
let deletesCurrent = false;
let addsArchive = false;
for (let i = 0; i + 1 < fields.length; i += 2) {
  const status = fields[i];
  const file = fields[i + 1];
  if (status.startsWith('D') && file.startsWith(CURRENT)) deletesCurrent = true;
  if (status.startsWith('A') && file.startsWith(ARCHIVE)) addsArchive = true;
}

if (deletesCurrent && !addsArchive) {
  process.stderr.write(
    `archive-check: the index deletes ${CURRENT} and adds nothing under ${ARCHIVE}. Stage the archive folder with git add, then retry.\n`,
  );
  process.exit(1);
}
process.exit(0);
