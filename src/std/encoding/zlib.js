// The parts of zlib for zlib.ss, which includes this file as an expression.
// Names can't start with an underscore, as those are names of gambit.
(() => {
  const OK = 0, STREAM_END = 1, NEED_DICT = 2, STREAM_ERROR = -2, DATA_ERROR = -3, BUF_ERROR = -5;
  const SYNC_FLUSH = 2, FINISH = 4;

  const crcTable = Int32Array.from({ length: 256 }, (item, n) => {
    for (let i = 0; i < 8; i++) n = n & 1 ? n >>> 1 ^ 0xedb88320 : n >>> 1;
    return n;
  });
  const crc32 = (crc, b, start, end) => {
    crc = ~crc;
    for (let i = start; i < end; i++) crc = crcTable[(crc ^ b[i]) & 255] ^ crc >>> 8;
    return ~crc;
  };
  const adler32 = (adler, b, start, end) => {
    let low = adler & 0xffff, high = adler >>> 16;
    while (start < end) {
      const stop = Math.min(end, start + 3800);            // until then they stay below 2 ** 32
      for (; start < stop; start++) { low += b[start]; high += low; }
      low %= 65521; high %= 65521;
    }
    return high << 16 | low;
  };

  // What the codes for lengths and distances stand for: the smallest one, and the number of
  // bits after the code
  const lengthBits = [], lengthBase = [], distanceBits = [], distanceBase = [];
  for (let i = 0, base = 3; i < 28; i++) {
    lengthBits[i] = i < 8 ? 0 : (i >> 2) - 1;
    lengthBase[i] = base; base += 1 << lengthBits[i];
  }
  lengthBits[28] = 0; lengthBase[28] = 258;
  for (let i = 0, base = 1; i < 30; i++) {
    distanceBits[i] = i < 4 ? 0 : (i >> 1) - 1;
    distanceBase[i] = base; base += 1 << distanceBits[i];
  }
  const ORDER = [16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15];
  const fixedLengths = Uint8Array.from({ length: 288 }, (item, i) => i < 144 ? 8 : i < 256 ? 9 : i < 280 ? 7 : 8);
  const fixedDistances = new Uint8Array(30).fill(5);

  // Call f(symbol, length, code) for each one; codes start at their lowest bit
  const eachCode = (lengths, f) => {
    const next = new Uint16Array(17), counts = new Uint16Array(16);
    for (const length of lengths) counts[length]++;
    counts[0] = 0;
    for (let i = 1; i < 16; i++) next[i + 1] = next[i] + counts[i] << 1;
    for (let symbol = 0; symbol < lengths.length; symbol++) {
      const length = lengths[symbol];
      if (!length) continue;
      let code = 0;
      for (let i = 0, n = next[length]++; i < length; i++, n >>= 1) code = code << 1 | n & 1;
      f(symbol, length, code);
    }
  };

  // Inflate

  // => symbol << 4 | length for the next bits, or undefined when the lengths aren't valid.
  // Only one code of 1 bit can be alone.
  const decodeTable = (lengths, isCodes) => {
    let bits = 0, left = 1;
    const counts = new Uint16Array(16);
    for (const length of lengths) counts[length]++;
    for (let i = 1; i < 16; i++) {
      left = 2 * left - counts[i];
      if (left < 0) return undefined;
      if (counts[i]) bits = i;
    }
    if (bits && left > 0 && (isCodes || bits !== 1)) return undefined;
    const table = new Uint16Array(1 << bits);
    eachCode(lengths, (symbol, length, code) => {
      for (let i = code; i < table.length; i += 1 << length) table[i] = symbol << 4 | length;
    });
    return { table, bits };
  };
  let fixed;

  // It yields to get more input or space for output, and returns the last result. It never
  // takes more bytes than it needs.
  function* decode(z, raw) {
    let hold = 0, count = 0;                               // bits that are read, but not used
    const window = new Uint8Array(32768);
    let at = 0, size = 0, check, gzip = false;
    const fail = (message) => { z.message = message; return DATA_ERROR; };
    function* bits(n) {                                    // up to 16
      while (count < n) {
        while (z.next === z.end) yield;
        hold |= z.input[z.next++] << count; count += 8;
      }
      const result = hold & (1 << n) - 1;
      hold >>>= n; count -= n;
      return result;
    }
    // add what went to the output to the checksum
    z.checksum = (b, start, end) => { check = (gzip ? crc32 : adler32)(check, b, start, end); };

    const first = raw ? 0 : yield* bits(8), second = raw ? 0 : yield* bits(8);
    if (raw) {
      z.checksum = () => {};
    } else if (first === 31 && second === 139) {
      let crc = 0;
      const byte = function* () {
        const b = yield* bits(8);
        crc = crc32(crc, [b], 0, 1);
        return b;
      };
      crc = crc32(0, [31, 139], 0, 2);
      if ((yield* byte()) !== 8) return fail('unknown compression method');
      const flags = yield* byte();
      if (flags & 0xe0) return fail('unknown header flags set');
      for (let i = 0; i < 6; i++) yield* byte();
      if (flags & 4) {
        let n = (yield* byte()) | (yield* byte()) << 8;
        while (n--) yield* byte();
      }
      if (flags & 8) while (yield* byte());
      if (flags & 16) while (yield* byte());
      if (flags & 2) {
        const expected = crc & 0xffff;
        if ((yield* bits(16)) !== expected) return fail('header crc mismatch');
      }
      gzip = true; check = 0;
    } else {
      if ((first << 8 | second) % 31) return fail('incorrect header check');
      if ((first & 15) !== 8) return fail('unknown compression method');
      if (first >> 4 > 7) return fail('invalid window size');
      if (second & 32) return NEED_DICT;
      check = 1;
    }

    for (let last = 0; !last;) {
      last = yield* bits(1);
      const type = yield* bits(2);
      if (type === 3) return fail('invalid block type');
      if (type === 0) {
        hold = count = 0;                                  // to the next byte
        let n = yield* bits(16);
        if (((yield* bits(16)) ^ 0xffff) !== n) return fail('invalid stored block lengths');
        while (n > 0) {
          while (z.next === z.end || z.to === z.limit) yield;
          const part = Math.min(n, z.end - z.next, z.limit - z.to, 32768 - at);
          const bytes = z.input.subarray(z.next, z.next + part);
          z.output.set(bytes, z.to); window.set(bytes, at);
          z.next += part; z.to += part; at = at + part & 32767; n -= part;
          size += part;
        }
        continue;
      }
      let codes, distances;
      if (type === 1) {
        // 30 and 31 are no distances
        fixed ??= [decodeTable(fixedLengths), decodeTable(new Uint8Array(32).fill(5))];
        [codes, distances] = fixed;
      } else {
        const literals = (yield* bits(5)) + 257, others = (yield* bits(5)) + 1, n = (yield* bits(4)) + 4;
        if (literals > 286 || others > 30) return fail('too many length or distance symbols');
        const lengths = new Uint8Array(19);
        for (let i = 0; i < n; i++) lengths[ORDER[i]] = yield* bits(3);
        const code = decodeTable(lengths, true);
        if (!code || !code.bits) return fail('invalid code lengths set');
        const all = new Uint8Array(literals + others);
        for (let i = 0; i < all.length;) {
          let entry;
          while ((entry = code.table[hold & code.table.length - 1], (entry & 15) > count)) {
            while (z.next === z.end) yield;
            hold |= z.input[z.next++] << count; count += 8;
          }
          hold >>>= entry & 15; count -= entry & 15;
          const symbol = entry >> 4;
          if (symbol < 16) { all[i++] = symbol; continue; }
          if (symbol === 16 && i === 0) return fail('invalid bit length repeat');
          const value = symbol === 16 ? all[i - 1] : 0;
          const repeat = symbol === 16 ? 3 + (yield* bits(2)) : symbol === 17 ? 3 + (yield* bits(3)) : 11 + (yield* bits(7));
          if (i + repeat > all.length) return fail('invalid bit length repeat');
          all.fill(value, i, i += repeat);
        }
        if (!all[256]) return fail('invalid code -- missing end-of-block');
        codes = decodeTable(all.subarray(0, literals));
        if (!codes) return fail('invalid literal/lengths set');
        distances = decodeTable(all.subarray(literals));
        if (!distances) return fail('invalid distances set');
      }

      const { table, bits: most } = codes, mask = table.length - 1;
      const { table: table2, bits: most2 } = distances, mask2 = table2.length - 1;
      for (;;) {
        let entry = table[hold & mask], n = entry & 15;
        while (n === 0 || n > count) {
          if (n === 0 && count >= most) return fail('invalid literal/length code');
          while (z.next === z.end) yield;
          hold |= z.input[z.next++] << count; count += 8;
          entry = table[hold & mask]; n = entry & 15;
        }
        hold >>>= n; count -= n;
        let symbol = entry >> 4;
        if (symbol < 256) {
          while (z.to === z.limit) yield;
          z.output[z.to++] = window[at] = symbol;
          at = at + 1 & 32767; size++;
          continue;
        }
        if (symbol === 256) break;
        symbol -= 257;
        if (symbol > 28) return fail('invalid literal/length code');
        let length = lengthBase[symbol];
        n = lengthBits[symbol];
        if (n) {
          while (count < n) {
            while (z.next === z.end) yield;
            hold |= z.input[z.next++] << count; count += 8;
          }
          length += hold & (1 << n) - 1;
          hold >>>= n; count -= n;
        }
        entry = table2[hold & mask2]; n = entry & 15;
        while (n === 0 || n > count) {
          if (n === 0 && count >= most2) return fail('invalid distance code');
          while (z.next === z.end) yield;
          hold |= z.input[z.next++] << count; count += 8;
          entry = table2[hold & mask2]; n = entry & 15;
        }
        hold >>>= n; count -= n;
        symbol = entry >> 4;
        if (symbol > 29) return fail('invalid distance code');
        n = distanceBits[symbol];
        while (count < n) {
          while (z.next === z.end) yield;
          hold |= z.input[z.next++] << count; count += 8;
        }
        const distance = distanceBase[symbol] + (hold & (1 << n) - 1);
        hold >>>= n; count -= n;
        if (distance > size) return fail('invalid distance too far back');
        size += length;
        for (let from = at - distance & 32767; length; length--, from = from + 1 & 32767, at = at + 1 & 32767) {
          while (z.to === z.limit) yield;
          z.output[z.to++] = window[at] = window[from];
        }
      }
    }

    hold = count = 0;
    z.flushChecksum();
    if (raw) return STREAM_END;
    let a = yield* bits(16), b = yield* bits(16);
    if (gzip ? (b << 16 | a) !== check : ((a & 255) << 24 | a >> 8 << 16 | (b & 255) << 8 | b >> 8) !== check) {
      return fail('incorrect data check');
    }
    if (gzip) {
      a = yield* bits(16); b = yield* bits(16);
      if ((b << 16 | a) !== (size | 0)) return fail('incorrect length check');
    }
    return STREAM_END;
  }

  const inflate = (z, output, to, space, input, start, size) => {
    let done = to;                                         // what is in the checksum
    Object.assign(z, { input, next: start, end: start + size, output, to, limit: to + space });
    z.flushChecksum = () => { if (z.to > done) z.checksum(output, done, z.to); done = z.to; };
    if (z.result === undefined) {
      const { done: ended, value } = z.decoder.next();
      if (ended) z.result = value;
      else z.flushChecksum();
    }
    const read = z.next - start, wrote = z.to - to;
    z.input = z.output = undefined;
    finishCall(z, read, wrote, size, space);
    return z.result ?? (read || wrote ? OK : BUF_ERROR);
  };

  // Deflate

  // the length of the code for each symbol; at least two have one
  const codeLengths = (counts, limit) => {
    const symbols = [];
    counts.forEach((count, symbol) => { if (count) symbols.push({ symbol, count }); });
    for (let i = 0; symbols.length < 2; i++) if (!counts[i]) symbols.push({ symbol: i, count: 0 });
    symbols.sort((a, b) => a.count - b.count || a.symbol - b.symbol);
    // join the two rarest until there is one; the joined ones are in order too
    const joined = [], numbers = new Array(Math.max(limit, symbols.length) + 1).fill(0);
    let i = 0, j = 0;
    const rarest = () => j === joined.length || i < symbols.length && symbols[i].count <= joined[j].count ? symbols[i++] : joined[j++];
    for (let n = 1; n < symbols.length; n++) {
      const left = rarest(), right = rarest();
      joined.push({ left, right, count: left.count + right.count });
    }
    joined[joined.length - 1].depth = 0;
    for (let n = joined.length; n--;) {
      const { left, right, depth } = joined[n];
      for (const child of [left, right]) {
        if (child.left) child.depth = depth + 1; else numbers[depth + 1]++;
      }
    }
    // shorten the codes that are too long, and make others longer until they fit
    let total = 0;
    for (let n = limit + 1; n < numbers.length; n++) numbers[limit] += numbers[n];
    for (let n = 1; n <= limit; n++) total += numbers[n] * 2 ** (limit - n);
    for (; total > 2 ** limit; total--) {
      let n = limit - 1;
      while (!numbers[n]) n--;
      numbers[limit]--; numbers[n]--; numbers[n + 1] += 2;
    }
    const lengths = new Uint8Array(counts.length);
    for (let n = limit, k = 0; n > 0; n--) for (let m = numbers[n]; m--;) lengths[symbols[k++].symbol] = n;
    return lengths;
  };
  const encodeTable = (lengths) => {
    const codes = new Uint16Array(lengths.length);
    eachCode(lengths, (symbol, length, code) => { codes[symbol] = code; });
    return { codes, lengths };
  };
  const lengthCode = new Uint8Array(259), distanceCode = new Uint8Array(512);
  lengthBase.forEach((base, i) => { for (let n = 0; n < 1 << lengthBits[i] && base + n < 259; n++) lengthCode[base + n] = i; });
  // of distance - 1, and above 255 of that / 128
  distanceBase.forEach((base, i) => {
    for (let n = base - 1; n < base - 1 + (1 << distanceBits[i]); n++) {
      if (n < 256) distanceCode[n] = i; else distanceCode[256 + (n >> 7)] = i;
    }
  });
  const codeOfDistance = (distance) => distance <= 256 ? distanceCode[distance - 1] : distanceCode[256 + (distance - 1 >> 7)];
  let fixedTables;

  // The bytes that are ready are in z.ready from z.taken to z.made
  const reserve = (z, size) => {
    if (z.made + size <= z.ready.length) return;
    const rest = z.ready.subarray(z.taken, z.made);
    const bytes = new Uint8Array(2 * (rest.length + size));
    bytes.set(rest);
    z.ready = bytes; z.made = rest.length; z.taken = 0;
  };
  const put = (z, value, n) => {                           // up to 16 bits
    z.hold |= value << z.count; z.count += n;
    while (z.count >= 8) { z.ready[z.made++] = z.hold; z.hold >>>= 8; z.count -= 8; }
  };
  const align = (z) => { if (z.count) put(z, 0, 8 - z.count); };
  const putStored = (z, start, end, last) => {
    do {
      const size = Math.min(end - start, 65535);
      reserve(z, size + 8);
      put(z, last && start + size === end ? 1 : 0, 3); align(z);
      put(z, size, 16); put(z, size ^ 0xffff, 16);
      z.ready.set(z.bytes.subarray(start, start + size), z.made);
      z.made += size; start += size;
    } while (start < end);
  };

  // How hard it looks for repetitions at each level, as in zlib: the number of places that it
  // tries, the length that is good enough, and for the levels that compare with a match one byte
  // later, the length under which they do, and the length from which they try a quarter as many
  const LEVELS = [null, [4, 8], [5, 16], [6, 32], [16, 16, 4, 4], [32, 32, 16, 8], [128, 128, 16, 8],
                  [256, 128, 32, 8], [1024, 258, 128, 32], [4096, 258, 258, 32]];
  const BLOCK = 65536, SPACE = 4 * 32768;

  // Find the symbols of a block: literals are bytes, and matches length << 16 | distance
  const findMatches = (z, start, end) => {
    const [tries, enough, lazy, good] = LEVELS[z.level];
    const { bytes, heads, previous, symbols } = z;
    const insert = (i) => {                                // => the last place with the same hash
      if (i + 2 >= end) return -1;
      const hash = Math.imul(bytes[i] << 16 | bytes[i + 1] << 8 | bytes[i + 2], 0x9e3779b1) >>> 17;
      const place = heads[hash];
      previous[i & 32767] = place; heads[hash] = i;
      return place;
    };
    let length, distance;                                  // the distance is 0 for none
    const find = (i, place, best) => {                     // a match longer than best
      const most = Math.min(258, end - i);
      length = best; distance = 0;
      if (best >= most) return;
      for (let k = lazy && best >= good ? tries >> 2 : tries; place >= 0 && place > i - 32768 && k--; place = previous[place & 32767]) {
        if (bytes[place + length] !== bytes[i + length] || bytes[place] !== bytes[i]) continue;
        let m = 1;
        while (m < most && bytes[place + m] === bytes[i + m]) m++;
        if (m <= length || m === 3 && i - place > 4096) continue;      // that takes more bits
        length = m; distance = i - place;
        if (m >= enough || m === most) break;
      }
    };
    let n = 0, found = false;
    for (let i = start; i < end;) {
      if (!found) find(i, insert(i), 2);
      found = false;
      if (!distance) { symbols[n++] = bytes[i++]; continue; }
      const size = length, from = distance;
      let next = i + 1;
      if (lazy && size < lazy && next < end) {
        find(next, insert(next), size);
        if (distance) { symbols[n++] = bytes[i]; i = next; found = true; continue; }
        next++;
      }
      symbols[n++] = size << 16 | from;
      for (; next < i + size; next++) insert(next);
      i += size;
    }
    return n;
  };

  // The lengths of the codes as symbols: 16 repeats the last one, 17 and 18 zeros
  const packLengths = (lengths) => {
    const result = [];
    for (let i = 0; i < lengths.length;) {
      const value = lengths[i];
      let run = 1;
      while (i + run < lengths.length && lengths[i + run] === value) run++;
      i += run;
      if (value) { result.push([value, 0, 0]); run--; }
      while (run >= 3) {
        const most = value ? 6 : 138, part = Math.min(run, most);
        result.push(value ? [16, part - 3, 2] : part < 11 ? [17, part - 3, 3] : [18, part - 11, 7]);
        run -= part;
      }
      while (run--) result.push([value, 0, 0]);
    }
    return result;
  };
  const trim = (lengths, least) => {
    let n = lengths.length;
    while (n > least && !lengths[n - 1]) n--;
    return lengths.subarray(0, n);
  };

  // Compress z.bytes from z.from to z.at
  const putBlock = (z, last) => {
    const { from: start, at: end, symbols } = z;
    z.from = end;
    if (z.level === 0) return putStored(z, start, end, last);
    const n = findMatches(z, start, end);
    const counts = new Array(286).fill(0), counts2 = new Array(30).fill(0);
    let extra = 0;
    counts[256] = 1;
    for (let i = 0; i < n; i++) {
      const symbol = symbols[i];
      if (symbol < 65536) { counts[symbol]++; continue; }
      const a = lengthCode[symbol >> 16], b = codeOfDistance(symbol & 65535);
      counts[257 + a]++; counts2[b]++;
      extra += lengthBits[a] + distanceBits[b];
    }
    const lengths = trim(codeLengths(counts, 15), 257), lengths2 = trim(codeLengths(counts2, 15), 1);
    const packed = packLengths([...lengths, ...lengths2]);
    const counts3 = new Array(19).fill(0);
    for (const [symbol] of packed) counts3[symbol]++;
    const lengths3 = codeLengths(counts3, 7);
    let n3 = 19;
    while (n3 > 4 && !lengths3[ORDER[n3 - 1]]) n3--;
    const bits = (counts, lengths) => counts.reduce((sum, count, i) => count ? sum + count * lengths[i] : sum, 0);
    const dynamic = 14 + 3 * n3 + bits(counts3, lengths3) + packed.reduce((sum, [, , n]) => sum + n, 0) +
      bits(counts, lengths) + bits(counts2, lengths2) + extra;
    const simple = bits(counts, fixedLengths) + bits(counts2, fixedDistances) + extra;
    if (end > start && 8 * (end - start) + 40 < Math.min(dynamic, simple)) return putStored(z, start, end, last);

    reserve(z, Math.ceil(Math.min(dynamic, simple) / 8) + 16);
    put(z, last ? 1 : 0, 1);
    let tables;
    if (simple <= dynamic) {
      put(z, 1, 2);
      tables = fixedTables ??= [encodeTable(fixedLengths), encodeTable(fixedDistances)];
    } else {
      put(z, 2, 2);
      put(z, lengths.length - 257, 5); put(z, lengths2.length - 1, 5); put(z, n3 - 4, 4);
      for (let i = 0; i < n3; i++) put(z, lengths3[ORDER[i]], 3);
      const { codes } = encodeTable(lengths3);
      for (const [symbol, value, n] of packed) { put(z, codes[symbol], lengths3[symbol]); put(z, value, n); }
      tables = [encodeTable(lengths), encodeTable(lengths2)];
    }
    const [{ codes: c, lengths: l }, { codes: c2, lengths: l2 }] = tables;
    // as put, with the bits in locals; reserve made the room for the block
    const ready = z.ready;
    let hold = z.hold, count = z.count, made = z.made;
    for (let i = 0; i < n; i++) {
      const symbol = symbols[i];
      if (symbol < 65536) {
        hold |= c[symbol] << count; count += l[symbol];
        while (count >= 8) { ready[made++] = hold; hold >>>= 8; count -= 8; }
        continue;
      }
      const length = symbol >> 16, distance = symbol & 65535;
      const a = lengthCode[length], b = codeOfDistance(distance);
      hold |= c[257 + a] << count; count += l[257 + a];
      while (count >= 8) { ready[made++] = hold; hold >>>= 8; count -= 8; }
      hold |= (length - lengthBase[a]) << count; count += lengthBits[a];
      while (count >= 8) { ready[made++] = hold; hold >>>= 8; count -= 8; }
      hold |= c2[b] << count; count += l2[b];
      while (count >= 8) { ready[made++] = hold; hold >>>= 8; count -= 8; }
      hold |= (distance - distanceBase[b]) << count; count += distanceBits[b];
      while (count >= 8) { ready[made++] = hold; hold >>>= 8; count -= 8; }
    }
    z.hold = hold; z.count = count; z.made = made;
    put(z, c[256], l[256]);
  };

  const putBytes = (z, bytes) => { reserve(z, bytes.length); z.ready.set(bytes, z.made); z.made += bytes.length; };
  // Add bytes to the block. => how many had space
  const take = (z, input, start, size) => {
    if (z.at === SPACE) {                                  // keep the block and 32 KB before it
      const move = z.from - 32768 & ~32767;
      z.bytes.copyWithin(0, move, z.at);
      for (const places of [z.heads, z.previous]) for (let i = 0; i < 32768; i++) places[i] = Math.max(-1, places[i] - move);
      z.at -= move; z.from -= move;
    }
    const count = Math.min(size, BLOCK - (z.at - z.from), SPACE - z.at);
    z.bytes.set(input.subarray(start, start + count), z.at);
    if (!z.raw) z.check = (z.gzip ? crc32 : adler32)(z.check, input, start, start + count);
    z.at += count; z.size += count;
    return count;
  };

  const deflate = (z, output, to, space, input, start, size, flush) => {
    let read = 0;
    const full = () => z.made - z.taken >= space;
    while (read < size && !full()) {
      read += take(z, input, start + read, size - read);
      if (z.at - z.from === BLOCK) putBlock(z, false);
    }
    if (flush === SYNC_FLUSH && read === size && z.at > z.from) {
      putBlock(z, false);
      putStored(z, z.at, z.at, false);
    } else if (flush === FINISH && read === size && !z.finished) {
      putBlock(z, true);
      reserve(z, 1); align(z);
      const { check: c, size: n } = z;
      if (!z.raw) putBytes(z, z.gzip ? [c, c >> 8, c >> 16, c >> 24, n, n / 2 ** 8, n / 2 ** 16, n / 2 ** 24].map(Math.trunc)
        : [c >> 24, c >> 16, c >> 8, c]);
      z.finished = true;
    }
    const wrote = Math.min(space, z.made - z.taken);
    output.set(z.ready.subarray(z.taken, z.taken + wrote), to);
    z.taken += wrote;
    if (z.taken === z.made) z.taken = z.made = 0;
    finishCall(z, read, wrote, size, space);
    return z.finished && z.made === 0 ? STREAM_END : read || wrote ? OK : BUF_ERROR;
  };

  // A stream counts the bytes from the last time that somebody asked twice for a total without
  // a call in between, so that the numbers stay small.
  const finishCall = (z, read, wrote, size, space) => {
    z.totals.in += read; z.totals.out += wrote;
    z.called.in = z.called.out = true;
    z.inputLeft = size - read; z.outputLeft = space - wrote;
  };
  const total = (z, name) => {
    if (!z.called[name]) z.totals[name] = 0;
    z.called[name] = false;
    return z.totals[name];
  };

  return {
    constants: { OK, STREAM_END, NEED_DICT, STREAM_ERROR, DATA_ERROR, BUF_ERROR },
    create: () => ({ totals: { in: 0, out: 0 }, called: {}, inputLeft: 0, outputLeft: 0, message: undefined }),
    total,
    crc32,
    inflateInit(z, raw) { z.decoder = decode(z, raw); z.result = undefined; return OK; },
    inflate,
    deflateInit(z, level, format) {
      if (level < -1 || level > 9) return STREAM_ERROR;
      const gzip = format === 'gzip', raw = format === 'raw';
      if (level === -1) level = 6;
      const places = () => new Int32Array(32768).fill(-1);
      Object.assign(z, { level, gzip, raw, check: gzip ? 0 : 1, size: 0, hold: 0, count: 0, finished: false,
                         bytes: new Uint8Array(SPACE), from: 0, at: 0, heads: places(), previous: places(),
                         symbols: new Int32Array(BLOCK), ready: new Uint8Array(1024), taken: 0, made: 0 });
      if (!raw) putBytes(z, gzip ? [31, 139, 8, 0, 0, 0, 0, 0, level === 9 ? 2 : level === 1 ? 4 : 0, 3]
        : [0x78, level < 2 ? 0x01 : level < 6 ? 0x5e : level === 6 ? 0x9c : 0xda]);
      return OK;
    },
    deflate,
  };
})()
