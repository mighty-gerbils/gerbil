// Gerbil in JavaScript has Unix paths on every system. D:\a\b.ss of Windows, which vite
// writes as D:/a/b.ss, is /D:/a/b.ss there. On other systems these are the same paths.
import nodeFs from 'fs';
import nodePath from 'path';

const drive = /^\/[A-Z]:(?=\/|$)/;

// what a module imports to get another file, from their paths in Gerbil
const relativeImport = (from, to) => {
  const result = nodePath.posix.relative(nodePath.posix.dirname(from), to);
  return result.startsWith('.') ? result : `./${result}`;
};

/**
 * @param {object} [path] node's path, or path.win32 to test this on another system
 * @param {object} [fs] node's fs
 * @returns {{toGerbil: (file: string) => string, fromGerbil: (file: string) => string,
 *   importPath: (from: string, to: string) => string, disk: object}} importPath is what the
 *   module of a file imports to get another, both paths of Gerbil; disk is fs for the paths of
 *   Gerbil, see createGerbil
 */
export function gerbilPaths(path = nodePath, fs = nodeFs) {
  if (path.sep === '/') {
    return { toGerbil: (file) => file, fromGerbil: (file) => file, importPath: relativeImport, disk: fs };
  }

  const toGerbil = (file) =>
    '/' + path.normalize(file).replaceAll('\\', '/').replace(/^[a-z]:/, (name) => name.toUpperCase());
  const fromGerbil = (file) => (drive.test(file) ? path.normalize(`${file.slice(1)}/.`) : file);
  // No relative path goes to another drive. The bundlers take D:/a/b.ss there.
  const importPath = (from, to) =>
    drive.exec(from)?.[0] === drive.exec(to)?.[0] ? relativeImport(from, to) : to.replace(drive, (name) => name.slice(1));
  // the others, such as /gerbil/lib, are only in Gerbil's memory
  const onDisk = (name, missing) => (file, ...rest) =>
    drive.test(file) ? fs[name](fromGerbil(file), ...rest) : missing;
  // for the cache of compiled files
  const write = (name) => (file, ...rest) => fs[name](fromGerbil(file), ...rest);
  return {
    toGerbil, fromGerbil, importPath,
    disk: {
      statSync: onDisk('statSync'),
      existsSync: onDisk('existsSync', false),
      readdirSync: onDisk('readdirSync', []),
      readFileSync: onDisk('readFileSync'),
      mkdirSync: write('mkdirSync'),
      writeFileSync: write('writeFileSync'),
      unlinkSync: write('unlinkSync'),
      renameSync: (from, to) => fs.renameSync(fromGerbil(from), fromGerbil(to))
    }
  };
}
