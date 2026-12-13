// initiative-branch.mjs - the shared read of the initiative branch and its counter (0000775).
//
// reserve-id.mjs, backlog-uncommitted.mjs, and backlog-slug-check.mjs import it, so the
// status warning, the reservation, and the filing check read the branch the same way.
// Each caller keeps its own timeout and extra git guards.
//
// Importing the file runs nothing.

export const INITIATIVE_BRANCH = /^initiative\/\d{7}-[a-z0-9-]{1,180}$/;
export const COUNTER_VALUE = /^\d{1,15}$/;
// A tracked folder can pose as a bare repository and bring its own git config.
export const GIT_GUARDS = ['-c', 'safe.bareRepository=explicit', '-c', 'protocol.ext.allow=never'];
// A value in the config of a repo could name a command for git to run in place of upload-pack.
export const UPLOAD_PACK = '--upload-pack=git-upload-pack';
// An inherited value would point git away from the repo that the caller means.
export const GIT_REPO_VARS = ['GIT_DIR', 'GIT_WORK_TREE', 'GIT_COMMON_DIR', 'GIT_INDEX_FILE'];

// The text after `**Branch:**` in a chart, or '' when the chart holds no such line.
export function branchLine(text) {
  const line = /^\*\*Branch:\*\*[ \t]*(.*?)[ \t\r]*$/m.exec(text);
  return line ? line[1] : '';
}

// The initiative branch that a chart names, or null if the name is missing or not valid.
export function chartBranch(text) {
  const branch = branchLine(text);
  return INITIATIVE_BRANCH.test(branch) ? branch : null;
}

// The valid initiative branch of a chart whose status is active, or null (0000883).
export function activeChartBranch(text) {
  const front = /^﻿?---\r?\n([\s\S]*?)\r?\n---/.exec(text);
  if (!front || !/^status:[ \t]*["']?active["']?[ \t]*(#.*)?\r?$/m.test(front[1])) return null;
  return chartBranch(text);
}
