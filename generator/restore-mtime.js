// A fresh git checkout gives every file the checkout time. The monitor shows file times (last activity, when each
// call/round happened), so set each file's time to its last commit time, and each folder's to its newest content.
// Usage: node restore-mtime.js <workspace checkout (full history)>
const { execFileSync } = require('child_process');
const fs = require('fs');
const path = require('path');

const ws = path.resolve(process.argv[2] || '.');
const log = execFileSync('git', ['-C', ws, '-c', 'core.quotepath=off', 'log', '--format=@%ct', '--name-only', '--no-renames'],
  { encoding: 'utf8', maxBuffer: 1 << 30 });
const fileTime = new Map();
let t = 0;
for (const line of log.split('\n')) {
  if (line.startsWith('@')) { t = Number(line.slice(1)); continue; }
  if (line && !fileTime.has(line)) fileTime.set(line, t); // newest commit first, so the first one seen wins
}
const dirTime = new Map();
let n = 0;
for (const [rel, sec] of fileTime) {
  const full = path.join(ws, rel);
  if (!fs.existsSync(full)) continue;
  fs.utimesSync(full, sec, sec); n++;
  for (let d = path.dirname(rel); d !== '.' && d !== ''; d = path.dirname(d)) dirTime.set(d, Math.max(dirTime.get(d) || 0, sec));
}
for (const [rel, sec] of dirTime) { const full = path.join(ws, rel); if (fs.existsSync(full)) fs.utimesSync(full, sec, sec); }
console.log(`restored times: ${n} files, ${dirTime.size} folders`);
