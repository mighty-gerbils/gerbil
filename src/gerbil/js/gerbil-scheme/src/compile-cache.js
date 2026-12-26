// © Gerbil contributors
// The cache of compile.js on the disk: a later process takes a compiled file, and the files that
// it imports, from there, instead of expanding and compiling them again.
//
// An entry is what compiling one file gave, and what that came from: the inputs, which are the
// files that were read or looked for while it was expanded and compiled, and the keys of the
// entries of the files that it imports. It holds while the inputs are as they were and the
// entries of its imports hold, with the same keys. Each file has one entry for each compiler
// and set of options; a new one replaces it.

const FORMAT = 1;

const hex = (bytes) => [...new Uint8Array(bytes)].map((b) => b.toString(16).padStart(2, '0')).join('');
const sha256 = async (data) =>
  hex(await crypto.subtle.digest('SHA-256', typeof data === 'string' ? new TextEncoder().encode(data) : data));

const kindOf = (stat) =>
  (!stat ? null : stat.isFile() ? 'file' : stat.isDirectory() ? 'directory' : 'other');

/**
 * node's fs, which can record what Gerbil reads and looks for: the inputs of an entry.
 * @param {object} disk node's fs
 */
export function recordingDisk(disk) {
  let recording = false;
  let seen = new Map();                 // path -> Uint8Array | kind | false: changed meanwhile
  const note = (path, value) => {
    if (!recording || typeof path !== 'string') return;
    const before = seen.get(path);
    if (before instanceof Uint8Array || before === false) {
      if (value instanceof Uint8Array && !sameBytes(before, value)) seen.set(path, false);
    } else {
      seen.set(path, value);
    }
  };
  const wrapped = Object.assign(Object.create(disk), {
    statSync(path, options) {
      let stat;
      try { stat = disk.statSync(path, options); } catch (exn) { note(path, null); throw exn; }
      note(path, kindOf(stat));
      return stat;
    },
    readFileSync(path, ...rest) {
      const data = disk.readFileSync(path, ...rest);
      if (rest.length === 0) note(path, data);
      return data;
    }
  });
  return {
    disk: wrapped,
    /** Start recording, or not. */
    record(on) { recording = on; seen = new Map(); },
    /** What was read and looked for since the last take, path -> bytes, kind or false. */
    take() { const result = seen; seen = new Map(); return result; }
  };
}

function sameBytes(a, b) {
  if (a === false || a.length !== b.length) return false;
  for (let i = 0; i < a.length; i++) if (a[i] !== b[i]) return false;
  return true;
}

/**
 * The cache in a directory.
 * @param {object} disk node's fs, not recording
 * @param {string} dir
 * @param {string} identity the compiler and the options; entries for another one don't count
 */
export function openCache(disk, dir, identity) {
  const root = `${dir}/v${FORMAT}`;
  const entryFile = async (path) => `${root}/${(await sha256(`${identity}\0${path}`)).slice(0, 40)}.json`;

  // the inputs as they are kept: [path, { sha256 } | kind]; undefined if a file changed
  async function inputs(seen) {
    const result = [];
    for (const [path, value] of [...seen].sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0))) {
      if (value === false) return undefined;
      result.push([path, value instanceof Uint8Array ? { sha256: await sha256(value) } : value]);
    }
    return result;
  }

  // are the inputs as they were?
  async function holds(kept) {
    for (const [path, value] of kept) {
      const stat = disk.statSync(path, { throwIfNoEntry: false });
      if (value?.sha256) {
        if (!stat?.isFile() || await sha256(disk.readFileSync(path)) !== value.sha256) return false;
      } else if (kindOf(stat) !== value) {
        return false;
      }
    }
    return true;
  }

  return {
    /**
     * The entry of a file if its inputs are as they were, or with changed, also if not; its
     * imports aren't checked.
     */
    async read(path, { changed = false } = {}) {
      let entry;
      try {
        entry = JSON.parse(disk.readFileSync(await entryFile(path), 'utf8'));
      } catch {
        return undefined;
      }
      if (entry.format !== FORMAT || entry.identity !== identity || entry.path !== path) return undefined;
      return changed || await holds(entry.inputs).catch(() => false) ? entry : undefined;
    },

    /**
     * Keep what compiling a file gave.
     * @param {string} path
     * @param {Map} seen what was read and looked for, from recordingDisk
     * @param {string[]} imports the files that it imports
     * @param {Record<string, string>} importKeys their keys
     * @param {object} result
     * @returns {Promise<string | undefined>} the key, or undefined if a file changed meanwhile
     */
    async write(path, seen, imports, importKeys, result) {
      const kept = await inputs(seen);
      if (!kept) return undefined;
      const key = await sha256(JSON.stringify([identity, path, kept, importKeys]));
      const entry = { format: FORMAT, identity, path, key, inputs: kept, imports, importKeys, result };
      const file = await entryFile(path);
      const temporary = `${file}.${Math.random().toString(36).slice(2)}.tmp`;
      try {
        disk.mkdirSync(root, { recursive: true });
        disk.writeFileSync(temporary, JSON.stringify(entry));
        disk.renameSync(temporary, file);
      } catch {
        try { disk.unlinkSync(temporary); } catch {}
        return undefined;               // the cache is only there to save time
      }
      return key;
    }
  };
}

/** A string for what the compiler is: its files, as they are, from their size and time. */
export function compilerIdentity(disk, url, names) {
  if (!disk || new URL(url).protocol !== 'file:') return undefined;
  const parts = [];
  for (const name of names) {
    const stat = disk.statSync(decodeURIComponent(new URL(name, url).pathname), { throwIfNoEntry: false });
    parts.push(`${name}:${stat ? `${stat.size}:${stat.mtimeMs}` : '-'}`);
  }
  return parts.join(' ');
}
