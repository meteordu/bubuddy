import { createHash } from 'node:crypto';
import { execFileSync, spawnSync } from 'node:child_process';
import { lstat, readdir, readFile, mkdtemp, rm } from 'node:fs/promises';
import os from 'node:os';
import path from 'node:path';

export const MIB = 1024 * 1024;
export const TARGET = 'aarch64-apple-darwin';
export const RELEASE_MARKER = `BUBU_BUILD_V1:release:${TARGET};`;
export const BUDGET = { app: 20 * MIB, dmg: 10 * MIB };
export const sha256 = (bytes) => createHash('sha256').update(bytes).digest('hex');
export function run(command, args, options = {}) {
  return execFileSync(command, args, { encoding: 'utf8', maxBuffer: 16 * MIB, ...options });
}

/** Never follow symlinks into user data or count a sparse file by allocation alone. */
export async function inventory(root) {
  const files = [];
  async function walk(dir) {
    for (const name of (await readdir(dir)).sort()) {
      const absolute = path.join(dir, name);
      const stat = await lstat(absolute);
      const relative = path.relative(root, absolute).split(path.sep).join('/');
      if (stat.isSymbolicLink()) throw new Error(`Unexpected symlink in application: ${relative}`);
      if (stat.isDirectory()) await walk(absolute);
      else if (stat.isFile()) files.push({
        path: relative, bytes: stat.size, allocatedBytes: stat.blocks * 512,
        mode: stat.mode & 0o777, sha256: sha256(await readFile(absolute)),
      });
      else throw new Error(`Unexpected file type: ${relative}`);
    }
  }
  const rootStat = await lstat(root);
  if (!rootStat.isDirectory() || rootStat.isSymbolicLink()) throw new Error('Application must be a real directory');
  await walk(root);
  return {
    logicalBytes: files.reduce((sum, file) => sum + file.bytes, 0),
    allocatedFileBytes: files.reduce((sum, file) => sum + file.allocatedBytes, 0),
    treeSha256: sha256(JSON.stringify(files.map(({ path, mode, sha256 }) => ({ path, mode, sha256 })))),
    largestFiles: [...files].sort((a, b) => b.bytes - a.bytes).slice(0, 10), files,
  };
}

export function validateBinary(bytes) {
  if (bytes.length < 32 || bytes.readUInt32LE(0) !== 0xfeedfacf || bytes.readUInt32LE(4) !== 0x100000c || bytes.readUInt32LE(12) !== 2) {
    throw new Error('Expected a thin arm64 Mach-O executable');
  }
  if (!bytes.includes(Buffer.from(RELEASE_MARKER)) || bytes.includes(Buffer.from('BUBU_BUILD_V1:debug:'))) {
    throw new Error('Missing release build marker or debug build detected');
  }
  if (!bytes.includes(Buffer.from('BUBU_EDITION_V1:polish-no-history;'))) throw new Error('Expected writing edition without clipboard history');
  for (const entry of ['index.html', 'settings.html']) {
    if (!bytes.includes(Buffer.from(entry))) throw new Error(`Missing embedded frontend entry: ${entry}`);
  }
}

export function validateInventory(tree, info, budget = BUDGET.app) {
  if (info.CFBundleIdentifier !== 'com.bubu.helper' || info.CFBundleExecutable !== 'bubu-tauri' || !['13.0', '15.0'].includes(info.LSMinimumSystemVersion)) {
    throw new Error('Unexpected application identity, executable or minimum OS');
  }
  const required = new Set([
    'Contents/Info.plist', 'Contents/MacOS/bubu-tauri',
    'Contents/Resources/icon.icns', 'Contents/Resources/licenses/YIERBUBU-MIT.txt', 'Contents/Resources/licenses/MACCY-MIT.txt', 'Contents/Resources/licenses/KEYBOARD-SOUNDS.txt',
    'Contents/_CodeSignature/CodeResources',
  ]);
  const allowed = new Set([...required, 'Contents/PkgInfo', 'Contents/Resources/licenses/LOCAL-HISTORY-PANEL.txt', 'Contents/Resources/licenses/MARKDOWN-PARSER-MIT.txt']);
  for (const file of tree.files) {
    if (!allowed.has(file.path)) throw new Error(`Non-whitelisted application file: ${file.path}`);
    required.delete(file.path);
  }
  if (required.size) throw new Error(`Missing application files: ${[...required].join(', ')}`);
  if (tree.logicalBytes > budget) throw new Error(`Application over size budget: ${tree.logicalBytes} > ${budget} bytes`);
}

export async function inspectApp(app, { expectedTreeSha256 } = {}) {
  const info = JSON.parse(run('/usr/bin/plutil', ['-convert', 'json', '-o', '-', path.join(app, 'Contents/Info.plist')]));
  const tree = await inventory(app);
  validateInventory(tree, info);
  validateBinary(await readFile(path.join(app, 'Contents/MacOS/bubu-tauri')));
  const loads = run('/usr/bin/otool', ['-l', path.join(app, 'Contents/MacOS/bubu-tauri')]);
  const deploymentTarget = loads.match(/cmd LC_BUILD_VERSION[\s\S]*?\bminos (\d+\.\d+(?:\.\d+)?)/)?.[1];
  if (deploymentTarget !== info.LSMinimumSystemVersion) throw new Error('Mach-O minimum OS differs from bundle minimum OS');
  run('/usr/bin/codesign', ['--verify', '--deep', '--strict', app]);
  // codesign writes successful signature details to stderr.
  const detail = spawnSync('/usr/bin/codesign', ['-d', '--verbose=2', app], { encoding: 'utf8' });
  if (detail.error || detail.status !== 0) throw new Error(`Cannot inspect code signature: ${detail.error?.message ?? detail.stderr}`);
  const signature = { kind: detail.stderr.includes('Signature=adhoc') ? 'ad-hoc' : 'local-self-signed', details: detail.stderr.trim(), notarization: 'not-verified' };
  if (expectedTreeSha256 && tree.treeSha256 !== expectedTreeSha256) throw new Error('Application hash does not match release manifest');
  const diskUsage = Number(run('/usr/bin/du', ['-sk', app]).trim().split(/\s+/)[0]) * 1024;
  return { info, deploymentTarget, signature, ...tree, diskUsageBytes: diskUsage };
}

export function requireSameTree(expected, actual) {
  if (expected.treeSha256 !== actual.treeSha256) throw new Error('DMG application hash differs from the validated application');
}

export async function inspectDmg(dmg, appTree, appName, { expectedSha256 } = {}) {
  const stat = await lstat(dmg);
  if (!stat.isFile() || stat.isSymbolicLink() || !stat.size) throw new Error('DMG must be a nonempty regular file');
  if (stat.size > BUDGET.dmg) throw new Error(`DMG over size budget: ${stat.size} > ${BUDGET.dmg} bytes`);
  const digest = sha256(await readFile(dmg));
  if (expectedSha256 && expectedSha256 !== digest) throw new Error('DMG hash does not match release manifest');
  run('/usr/bin/hdiutil', ['verify', dmg]);
  const mountpoint = await mkdtemp(path.join(os.tmpdir(), 'bubu-dmg-check-'));
  let attached = false;
  try {
    run('/usr/bin/hdiutil', ['attach', '-readonly', '-nobrowse', '-mountpoint', mountpoint, dmg]);
    attached = true;
    const entries = await readdir(mountpoint);
    if (entries.some((name) => ![appName, 'Applications', '.DS_Store', '.Trashes', '.fseventsd'].includes(name))) throw new Error('Unexpected DMG root contents');
    const mountedApp = await inspectApp(path.join(mountpoint, appName));
    requireSameTree(appTree, mountedApp);
    const { readlink } = await import('node:fs/promises');
    if (await readlink(path.join(mountpoint, 'Applications')) !== '/Applications') throw new Error('Invalid Applications installation link');
    return { bytes: stat.size, allocatedBytes: stat.blocks * 512, sha256: digest, verifiedAppTreeSha256: mountedApp.treeSha256 };
  } finally {
    // Never remove a mountpoint if detach fails.
    if (attached) run('/usr/bin/hdiutil', ['detach', mountpoint]);
    await rm(mountpoint, { recursive: true });
  }
}
