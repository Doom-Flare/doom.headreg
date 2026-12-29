// Build direct-install ZIPs from the verified GitHub packages. No network access.
// Run with --check to compare the existing files without writing anything.
import assert from 'node:assert/strict';
import { createHash } from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';
import { DIST, GROUPS, RESOURCE_PACK, readDesc, readZip, writeZip, zipName } from './build_variants.mjs';

const check = process.argv.includes('--check');
const dest = path.join(DIST, 'modrinth');
const version = /^doom\.headreg v(\d+\.\d+\.\d+)\s/.exec(readDesc())?.[1];
assert(version, 'Expected a stable version in pack.mcmeta');
const sha = file => createHash('sha256').update(fs.readFileSync(file)).digest('hex');
const { clusters } = JSON.parse(fs.readFileSync(path.join(DIST, 'manifest.json'), 'utf8'));
assert.deepEqual(clusters.map(c => c.zip), [...GROUPS.map(zipName), RESOURCE_PACK.zip]);
const sums = [];
const plan = { title: 'doom.headreg', project_type: 'datapack', loader: 'datapack', versions: [] };
if (!check) fs.mkdirSync(path.join(dest, 'versions'), { recursive: true });

function record(name) {
  const hash = sha(path.join(dest, name));
  sums.push(hash + '  ' + name);
  return hash;
}

function textFile(name, value) {
  const file = path.join(dest, name);
  if (!check) fs.writeFileSync(file, value);
  assert.equal(fs.readFileSync(file, 'utf8'), value, name);
}

for (const [i, c] of clusters.entries()) {
  const src = path.join(DIST, c.zip);
  assert.equal(sha(src), c.sha256, c.zip);
  assert(c.meta.description.includes(' v' + version + ' '), c.zip);
  if (c.zip === RESOURCE_PACK.zip) {
    const name = 'headreg-' + version + '-lang.zip';
    if (!check) fs.copyFileSync(src, path.join(dest, name));
    plan.optional_resource_pack = name;
    plan.optional_resource_pack_sha256 = record(name);
    assert.equal(plan.optional_resource_pack_sha256, c.sha256);
    continue;
  }
  assert.deepEqual(c.versions, GROUPS[i].versions);
  const range = c.from === c.to ? c.from : c.from + '-' + c.to;
  assert.equal(range, c.zip.slice('doom.headreg-'.length, -4));
  const name = 'versions/headreg-' + version + '-' + range + '.zip';
  const file = path.join(dest, name);
  const zip = readZip(src);
  const files = new Map();
  const prefix = 'doom.headreg/';
  for (const entry of zip.names) {
    assert(entry.startsWith(prefix), entry);
    const key = entry.slice(prefix.length);
    assert(!key.includes('\\') && !key.split('/').some(s => !s || s === '.' || s === '..'), key);
    assert(!files.has(key) && key !== 'INSTALL.txt', key);
    files.set(key, zip.data(entry));
  }
  assert(files.has('pack.mcmeta') && files.has('pack.png') && files.has('LICENSE'));
  files.set('INSTALL.txt', Buffer.from([
    'doom.headreg v' + version + ' / Minecraft ' + range + ' / Modrinth', '',
    'Stop the server and back up the world. Move the old folder or ZIP out of datapacks.',
    'Put this ZIP directly in the world’s datapacks folder. Keep it zipped.',
    'Start the server and run /datapack list enabled. Install the optional language ZIP in the client’s resourcepacks folder.', '',
    '停服并备份世界，移走旧版数据包文件夹或 ZIP。',
    '把本 ZIP 直接放入世界的 datapacks 文件夹，无需解压。',
    '启动后执行 /datapack list enabled。可选的语言资源包请放进客户端 resourcepacks 文件夹。', ''
  ].join('\n')));
  if (!check) writeZip(file, files, '');
  const direct = readZip(file);
  assert.deepEqual(direct.names.slice().sort(), [...files.keys()].sort(), name);
  for (const [key, data] of files) assert(data.equals(direct.data(key)), name + ' / ' + key);
  plan.versions.push({
    display_name: 'doom.headreg v' + version + ' · Minecraft ' + range,
    version_number: version + '+mc' + range, channel: 'release', game_versions: c.versions,
    loader: 'datapack', primary: name, sha256: record(name), required_dependencies: []
  });
}
const paths = fs.readdirSync(dest, { recursive: true })
  .filter(n => n.endsWith('.zip')).map(n => n.split(path.sep).join('/')).sort();
assert.deepEqual(paths, [plan.optional_resource_pack, ...plan.versions.map(v => v.primary)].sort(),
  'Check for obsolete or missing ZIPs in dist/modrinth');
textFile('version-plan.json', JSON.stringify(plan, null, 2) + '\n');
textFile('SHA256SUMS.txt', sums.join('\n') + '\n');
console.log('Verified ' + plan.versions.length + ' direct-install data packs and one language pack, v' + version);
