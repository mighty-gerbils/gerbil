// What gerbil-scheme and gambit-scheme have in common: run a program from names.sh with a
// file system in memory, without touching the global scope.

// The parts of node that gambit's runtime uses. They are the same everywhere: in node, a
// browser or a worker.
function createHost(name, env, fs) {
  let dir = '/';
  const process = {
    argv: [name, name],
    env: { ...env },
    pid: 1,
    cwd: () => dir,
    chdir: (path) => {
      path = fs.realpathSync(path[0] === '/' ? path : `${dir}/${path}`);
      if (!fs.statSync(path).isDirectory()) {
        throw Object.assign(new Error(`ENOTDIR: ${path}`), { code: 'ENOTDIR' });
      }
      dir = path;
    },
    exit: (code) => { throw new Error(`Scheme exited with code ${code}`); }
  };
  const os = {
    hostname: () => 'localhost',
    userInfo: () => ({ username: 'user' }),
    tmpdir: () => '/tmp',
    homedir: () => '/'
  };
  const child_process = {
    spawnSync: () => { throw new Error('Scheme cannot run processes here'); }
  };
  return { process, os, child_process, vm: {} };
}

// console.log and console.error add a newline, so give them whole lines
function lineLogger(log) {
  let line = '';
  return (text) => {
    const lines = (line + text).split('\n');
    line = lines.pop();
    for (const text of lines) log(text);
  };
}

// send what program writes to its standard output and error to functions
function redirectOutput(fs, outputs) {
  const decoders = outputs.map(() => new TextDecoder());
  const { write } = fs;
  fs.write = (fd, buffer, offset, length, position, callback) => {
    if (!outputs[fd]) return write(fd, buffer, offset, length, position, callback);
    const bytes = buffer.subarray(offset, offset + length);
    outputs[fd](decoders[fd].decode(bytes, { stream: true }));
    callback(null, length);
  };
}

/**
 * Start a program.
 * @param {string} name for the command line of the program
 * @param {function} program from gambit's module function in names.sh
 * @param {function} createFs makes a file system from fs.js
 * @param {object} [options]
 * @param {(text: string) => void} [options.stdout] gets the output, instead of console.log
 * @param {(text: string) => void} [options.stderr] gets the error output
 * @param {Record<string, string>} [options.env] environment variables
 * @param {object} [options.disk] node's fs, to read files that aren't in memory from it
 * @returns {Promise<object>} eval, load, addModule, fs, RTS, and the functions that the program itself gives
 */
export async function start(name, program, createFs,
                            { stdout = lineLogger(console.log),
                              stderr = lineLogger(console.error), env, disk } = {}) {
  const { fs, buffer } = createFs(disk);
  redirectOutput(fs, [null, stdout, stderr]);
  const host = createHost(name, env, fs);
  // The runtime calls setImmediate only to let the JavaScript VM handle its events, in
  // @defer@ of _univlib.scm. Where there is no setImmediate, as in a browser, @defer@ posts
  // to a MessageChannel instead, not setTimeout, which waits 4 ms once calls nest and a
  // second or more in a background tab.
  const later = globalThis.setImmediate;
  const { evaluate, load, RTS, ...others } = await new Promise((resolve, reject) => {
    program(fs, buffer, host.process, (name) => host[name], later, '/' + name, resolve,
            (message) => reject(new Error(message)));
  });
  // make a compiled module the contents of a file
  const addModule = (path, module) => {
    RTS.modules.set(path, module);
    fs.writeFileSync(path, '');         // gambit checks that it exists
  };
  return {
    ...others,
    eval: (code) => evaluate(String(code)),
    load: (module) => {
      const path = `/modules/${RTS.modules.size}.o1`;
      addModule(path, module);
      return load(path);
    },
    addModule,
    fs,
    RTS                                 // for the code that embeds the program, not its users
  };
}
