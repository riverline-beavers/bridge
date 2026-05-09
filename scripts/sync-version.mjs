#!/usr/bin/env node
import fs from 'node:fs';

const version = process.argv[2];
if (!version || !/^\d+\.\d+\.\d+(?:[-+][0-9A-Za-z.-]+)?$/.test(version)) {
  console.error('usage: node scripts/sync-version.mjs <semver>');
  process.exit(1);
}

function updateJson(path, updater) {
  const data = JSON.parse(fs.readFileSync(path, 'utf8'));
  updater(data);
  fs.writeFileSync(path, `${JSON.stringify(data, null, 2)}\n`);
}

updateJson('package.json', (pkg) => {
  pkg.version = version;
});

if (fs.existsSync('package-lock.json')) {
  updateJson('package-lock.json', (lock) => {
    lock.version = version;
    if (lock.packages?.['']) lock.packages[''].version = version;
  });
}

const bridgePath = 'bridge';
const bridge = fs.readFileSync(bridgePath, 'utf8');
const versionPattern = /^VERSION="[^"]+"$/m;
if (!versionPattern.test(bridge)) {
  console.error('could not find VERSION="..." in bridge');
  process.exit(1);
}
const updated = bridge.replace(versionPattern, `VERSION="${version}"`);
fs.writeFileSync(bridgePath, updated);
console.log(`synced package and bridge versions to ${version}`);
