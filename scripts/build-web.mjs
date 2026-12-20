import { mkdir, copyFile, readFile, rm } from 'node:fs/promises';
const files = ['index.html', 'manifest.json', 'sw.js', 'gothic-library.svg'];
const root = new URL('../', import.meta.url);
const dest = new URL('www/', root);
await rm(dest, { recursive: true, force: true });
await mkdir(dest, { recursive: true });
for (const file of files) {
  const source = new URL(file, root);
  const target = new URL(file, dest);
  await copyFile(source, target);
  if (!(await readFile(source)).equals(await readFile(target))) {
    throw new Error('Copied asset differs: ' + file);
  }
}
console.log('Packaged and byte-verified all four original website files.');
