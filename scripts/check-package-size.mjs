import path from 'node:path';
import { readFile } from 'node:fs/promises';
import { inspectApp, inspectDmg, BUDGET } from './package-tools.mjs';

try {
  const args = process.argv.slice(2);
  if (args.length !== 2 || args.some((arg) => arg.startsWith('-'))) throw new Error('Usage: npm run check:package -- <app-path> <dmg-path>');
  const [appPath, dmgPath] = args.map((arg) => path.resolve(arg));
  let manifest;
  try { manifest = JSON.parse(await readFile(path.join(path.dirname(dmgPath), 'release-info.json'), 'utf8')); }
  catch (error) { if (error.code !== 'ENOENT') throw error; }
  const app = await inspectApp(appPath, { expectedTreeSha256: manifest?.app?.treeSha256 });
  const dmg = await inspectDmg(dmgPath, app, path.basename(appPath), { expectedSha256: manifest?.dmg?.sha256 });
  console.log(JSON.stringify({ status: 'passed', budgetBytes: BUDGET, app, dmg }, null, 2));
} catch (error) {
  console.error(`[check:package] ${error.message}`);
  process.exitCode = 1;
}
