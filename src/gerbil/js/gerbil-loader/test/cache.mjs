// © Gerbil contributors
// For the tests of the cache, in a process of its own: compile files with the plugin for
// vite and write files, in the order of the steps, and print the code for each file
import fs from 'fs';
import path from 'path';
import plugin from 'gerbil-loader/vite';

const { dir, cache, steps } = JSON.parse(process.argv[2]);
const gerbil = plugin({ cache, loadPath: steps[0].loadPath });
const codes = [];
for (const step of steps) {
  if (step.write) fs.writeFileSync(path.join(dir, step.write), step.text);
  else codes.push((await gerbil.transform.call({ addWatchFile() {} }, '', path.join(dir, step.file))).code);
}
console.log(JSON.stringify(codes));
process.exit(0);
