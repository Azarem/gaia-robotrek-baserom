/**
 * Shared helpers for the string_tables tooling (validator and clean-up scripts).
 *
 *  - RFC4180 CSV reader / writer that reproduces the layout of string_tables/*.csv
 *  - scanner for `string_XXXXXX` / `consolestring_XXXXXX` declarations in extracted/**.asm
 *  - ROM string decoder driven by us/stringTypes.json and jp/stringTypes.json (same rules as the GaiaLabs
 *    extractor in gaia-core/src/rom/extraction/strings.ts)
 *  - comparison of ROM-decoded text with the text printed in the asm / CSV files
 *
 * Runs under `node --experimental-strip-types` (no enums, no parameter properties).
 */

import { readdirSync, readFileSync, statSync } from 'node:fs';
import { dirname, join, relative, sep } from 'node:path';
import { fileURLToPath } from 'node:url';

export const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');

// ---------------------------------------------------------------------------------------------
// CSV
// ---------------------------------------------------------------------------------------------

export const COLUMNS = [
  'Addr (US)',
  'Addr (JP)',
  'Raw (US)',
  'Raw (JP)',
  'English',
  'Japanese',
  'Retranslation',
  'Notes',
] as const;

export interface Row {
  /** Hex ROM file offset of the string in the US ROM, upper case, no leading zeros stripped (as printed). */
  us: string;
  /** Hex ROM file offset of the counterpart in the JP ROM (empty when there is none). */
  jp: string;
  rawUs: string;
  rawJp: string;
  english: string;
  japanese: string;
  retranslation: string;
  notes: string;
}

export function emptyRow(): Row {
  return { us: '', jp: '', rawUs: '', rawJp: '', english: '', japanese: '', retranslation: '', notes: '' };
}

export function parseCsv(text: string): string[][] {
  const rows: string[][] = [];
  let row: string[] = [];
  let field = '';
  let quoted = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i];
    if (quoted) {
      if (c === '"') {
        if (text[i + 1] === '"') {
          field += '"';
          i++;
        } else {
          quoted = false;
        }
      } else {
        field += c;
      }
    } else if (c === '"') {
      quoted = true;
    } else if (c === ',') {
      row.push(field);
      field = '';
    } else if (c === '\n' || c === '\r') {
      if (c === '\r' && text[i + 1] === '\n') i++;
      row.push(field);
      field = '';
      rows.push(row);
      row = [];
    } else {
      field += c;
    }
  }
  if (field !== '' || row.length > 0) {
    row.push(field);
    rows.push(row);
  }
  return rows;
}

function csvField(v: string): string {
  return /[",\r\n]/.test(v) ? `"${v.replace(/"/g, '""')}"` : v;
}

export function rowToCells(r: Row): string[] {
  return [r.us, r.jp, r.rawUs, r.rawJp, r.english, r.japanese, r.retranslation, r.notes];
}

export function stringifyCsv(rows: Row[]): string {
  const lines = [COLUMNS.map(csvField).join(',')];
  for (const r of rows) lines.push(rowToCells(r).map(csvField).join(','));
  return lines.join('\n') + '\n';
}

export interface CsvFile {
  name: string;
  path: string;
  header: string[];
  /** Raw cells per data row (1-based record number = index + 1). */
  cells: string[][];
}

export function readCsvFile(path: string): CsvFile {
  const table = parseCsv(readFileSync(path, 'utf8'));
  return { name: path.split(/[\\/]/).pop()!, path, header: table[0] ?? [], cells: table.slice(1) };
}

export function cellsToRow(c: string[]): Row {
  return {
    us: c[0] ?? '',
    jp: c[1] ?? '',
    rawUs: c[2] ?? '',
    rawJp: c[3] ?? '',
    english: c[4] ?? '',
    japanese: c[5] ?? '',
    retranslation: c[6] ?? '',
    notes: c[7] ?? '',
  };
}

// ---------------------------------------------------------------------------------------------
// asm scanner
// ---------------------------------------------------------------------------------------------

export type StringKind = 'string' | 'console';

export interface AsmString {
  /** Six digit upper case hex ROM file offset taken from the label. */
  key: string;
  kind: StringKind;
  /** Text between the delimiters, exactly as printed in the asm. */
  text: string;
  /** Path relative to the scanned root, `/` separated. */
  file: string;
  line: number;
}

const STRING_LINE = /^\s*string_([0-9A-Fa-f]{6})(!?)\s+`(.*)`\s*$/;
const CONSOLE_LINE = /^\s*consolestring_([0-9A-Fa-f]{6})(!?)\s+~(.*)~(?:\(\d+\))?(!?)\s*$/;

export function walk(dir: string, ext: string, out: string[] = []): string[] {
  for (const entry of readdirSync(dir).sort()) {
    const full = join(dir, entry);
    if (statSync(full).isDirectory()) walk(full, ext, out);
    else if (entry.endsWith(ext)) out.push(full);
  }
  return out;
}

/** Compression dictionary. Its `string_` rows are word fragments, not strings to translate. */
const SKIP_ASM = new Set(['string_table_0FB654.asm']);

export function readAsmStrings(root: string): AsmString[] {
  const out: AsmString[] = [];
  for (const file of walk(root, '.asm')) {
    if (SKIP_ASM.has(file.split(/[\\/]/).pop() ?? '')) continue;
    const rel = relative(root, file).split(sep).join('/');
    const lines = readFileSync(file, 'utf8').split(/\r?\n/);
    lines.forEach((line, i) => {
      let m = STRING_LINE.exec(line);
      if (m) {
        out.push({ key: m[1]!.toUpperCase(), kind: 'string', text: m[3]!, file: rel, line: i + 1 });
        return;
      }
      m = CONSOLE_LINE.exec(line);
      if (m) out.push({ key: m[1]!.toUpperCase(), kind: 'console', text: m[3]!, file: rel, line: i + 1 });
    });
  }
  return out;
}

// ---------------------------------------------------------------------------------------------
// ROM string decoder
// ---------------------------------------------------------------------------------------------

export interface StringCommandDef {
  id: number;
  types?: string[];
  halt?: boolean;
  delimiter?: number;
}
export interface StringLayerDef {
  base?: number;
  on?: number;
  map: (string | null)[];
  shiftBit?: number;
}
export interface StringDictionaryDef {
  command?: number;
  base?: number;
  entries: string[];
}
export interface StringTypeDef {
  delimiter: string;
  terminator: number;
  greedyTerminator?: boolean;
  layers: StringLayerDef[];
  commands: Record<string, StringCommandDef>;
  dictionaries?: Record<string, StringDictionaryDef>;
  modifiers?: Record<string, Record<string, string>>;
}

export type Region = 'us' | 'jp';

export interface StringTypes {
  String: StringTypeDef;
  ConsoleString: StringTypeDef;
}

export function loadStringTypes(region: Region, root: string = ROOT): StringTypes {
  return JSON.parse(readFileSync(join(root, region, 'stringTypes.json'), 'utf8')) as StringTypes;
}

export interface Decoded {
  text: string;
  /** File offset one past the last byte consumed. */
  end: number;
}

interface PreparedType {
  def: StringTypeDef;
  byId: Map<number, { name: string; def: StringCommandDef }>;
  dictByCommand: Map<number, StringDictionaryDef>;
  dictBases: StringDictionaryDef[];
}

function prepare(def: StringTypeDef): PreparedType {
  const byId = new Map<number, { name: string; def: StringCommandDef }>();
  for (const [name, c] of Object.entries(def.commands)) byId.set(c.id, { name, def: c });
  const dictByCommand = new Map<number, StringDictionaryDef>();
  const dictBases: StringDictionaryDef[] = [];
  for (const d of Object.values(def.dictionaries ?? {})) {
    if (d.command !== undefined) dictByCommand.set(d.command, d);
    else if (d.base !== undefined) dictBases.push(d);
  }
  return { def, byId, dictByCommand, dictBases };
}

const hex = (n: number, pad = 0): string => n.toString(16).toUpperCase().padStart(pad, '0');

export class StringDecoder {
  private readonly rom: Uint8Array;
  private readonly types: Record<StringKind, PreparedType>;

  constructor(rom: Uint8Array, types: StringTypes) {
    this.rom = rom;
    this.types = { string: prepare(types.String), console: prepare(types.ConsoleString) };
  }

  /** Decodes the string starting at the ROM file offset `addr`. Reference arguments print as `~XXXXXX` / `^XXXXXX`. */
  decode(addr: number, kind: StringKind = 'string'): Decoded {
    const rom = this.rom;
    const { def, byId, dictByCommand, dictBases } = this.types[kind];
    const out: string[] = [];
    let layer = def.layers[0]!;
    let p = addr;

    while (p < rom.length) {
      const c = rom[p++]!;
      if (c === def.terminator) {
        if (def.greedyTerminator) while (rom[p] === def.terminator) p++;
        break;
      }

      const mod = def.modifiers?.[String(c)];
      if (mod) {
        const prev = out[out.length - 1];
        const next = prev === undefined ? undefined : mod[prev];
        if (next) out[out.length - 1] = next;
        else out.push(layer.map[c - (layer.base ?? 0)] ?? `[${hex(c)}]`);
        continue;
      }

      const dict = dictByCommand.get(c);
      if (dict) {
        // Dictionary command: next byte indexes the entry list; unprintable (empty) entries leave nothing.
        const idx = rom[p++]!;
        out.push(dict.entries[idx] ?? '');
        continue;
      }

      const cmd = byId.get(c);
      if (cmd) {
        let s = `[${cmd.name}`;
        let first = true;
        for (const t of cmd.def.types ?? []) {
          s += first ? ':' : ',';
          first = false;
          switch (t) {
            case 'Byte':
              s += hex(rom[p++]!);
              break;
            case 'Word':
              s += hex(rom[p]! | (rom[p + 1]! << 8));
              p += 2;
              break;
            case 'Offset': {
              const low = rom[p]! | (rom[p + 1]! << 8);
              p += 2;
              s += '^' + hex(((p >> 16) << 16) | low, 6);
              break;
            }
            case 'Address': {
              const a = rom[p]! | (rom[p + 1]! << 8) | (rom[p + 2]! << 16);
              p += 3;
              s += '~' + hex(a, 6);
              break;
            }
            case 'Binary': {
              let firstByte = true;
              while (p < rom.length) {
                const b = rom[p++]!;
                if (cmd.def.delimiter !== undefined && b === cmd.def.delimiter) break;
                s += (firstByte ? '' : ',') + hex(b);
                firstByte = false;
              }
              break;
            }
            default:
              throw new Error(`Unsupported member type ${t}`);
          }
        }
        out.push(s + ']');
        if (cmd.def.halt) break;
        continue;
      }

      const dictBase = dictBases.find((d) => c >= d.base! && c < d.base! + d.entries.length);
      if (dictBase) {
        out.push(dictBase.entries[c - dictBase.base!] ?? '');
        continue;
      }

      let handled = false;
      for (const l of def.layers) {
        if (l.on !== undefined) {
          if (c === l.on) {
            layer = l;
            out.push('[--]');
            handled = true;
            break;
          }
        } else if (l.base && c >= l.base && c < l.base + l.map.length) {
          out.push(l.map[c - l.base] ?? `[${hex(c)}]`);
          handled = true;
          break;
        }
      }
      if (handled) continue;

      let index = c - (layer.base ?? 0);
      if (typeof layer.shiftBit === 'number') {
        const shiftBit = 1 << layer.shiftBit;
        const lower = shiftBit - 1;
        const upper = ~shiftBit & ~lower;
        index = ((index & upper) >> 1) | (index & lower);
      }
      out.push(index >= 0 && index < layer.map.length && layer.map[index] != null ? layer.map[index]! : `[${hex(c)}]`);
    }
    return { text: out.join(''), end: p };
  }
}

// ---------------------------------------------------------------------------------------------
// Comparison of decoded text with printed text
// ---------------------------------------------------------------------------------------------

export type Token = { t: 'text'; v: string } | { t: 'cmd'; name: string; args: string[] };

/** Splits `[NAME:a,b]` commands from literal text. `[::]` (jump-target marker) and `[--]` (layer switch) are dropped. */
export function tokenize(s: string): Token[] {
  const out: Token[] = [];
  let buf = '';
  const flush = () => {
    if (buf) {
      const last = out[out.length - 1];
      if (last && last.t === 'text') last.v += buf;
      else out.push({ t: 'text', v: buf });
      buf = '';
    }
  };
  let i = 0;
  while (i < s.length) {
    if (s[i] === '[') {
      const j = s.indexOf(']', i);
      if (j >= 0) {
        const inner = s.slice(i + 1, j);
        i = j + 1;
        if (inner === '::' || inner === '--') continue;
        flush();
        const colon = inner.indexOf(':');
        out.push(
          colon < 0
            ? { t: 'cmd', name: inner, args: [] }
            : { t: 'cmd', name: inner.slice(0, colon), args: inner.slice(colon + 1).split(',') },
        );
        continue;
      }
    }
    buf += s[i++];
  }
  flush();
  return out;
}

/** HiROM: location (file offset) of a CPU address, or -1 when the address is not ROM. */
export function romLocation(addr: number): number {
  const bank = addr >> 16;
  const low = addr & 0xffff;
  if (bank >= 0xc0) return ((bank & 0x3f) << 16) | low;
  if (bank >= 0x40 && bank < 0x7e) return ((bank & 0x3f) << 16) | low;
  if ((bank < 0x40 || (bank >= 0x80 && bank < 0xc0)) && low >= 0x8000) return ((bank & 0x3f) << 16) | low;
  return -1;
}

/** Location of a decoded reference argument (`~XXXXXX` Address or `^XXXXXX` Offset), -1 if it is not a ROM reference. */
function decodedRefLocation(arg: string): number {
  const v = parseInt(arg.slice(1), 16);
  return arg[0] === '^' ? ((v & 0xffff) >= 0x8000 ? v : -1) : romLocation(v);
}

function normalizeDecodedArg(arg: string): string {
  if (arg[0] === '~') return arg.slice(1);
  if (arg[0] === '^') return hex(parseInt(arg.slice(1), 16) & 0xffff, 4);
  return arg;
}

const LABEL_HEX = /_([0-9A-Fa-f]{6})(?:\+([0-9A-Fa-f]+|M))?$/;

/**
 * Compares text decoded from a ROM with the text printed in an asm / CSV file.
 * Returns `null` when they describe the same string, otherwise a short description of the first difference.
 * Label arguments (`@string_05A401`, `&string_05A7B3+M`) are matched against the decoded pointer target.
 */
export function compareDecoded(decoded: string, printed: string, allowPrefix = false): string | null {
  const a = tokenize(decoded);
  const b = tokenize(printed);
  const n = Math.max(a.length, b.length);
  for (let i = 0; i < n; i++) {
    const x = a[i];
    const y = b[i];
    if (!y && x && allowPrefix) return null; // printed text ends where the next labelled string begins (fall-through)
    if (!x || !y) return `length differs at token ${i}`;
    if (x.t !== y.t) return `token ${i}: ${describe(x)} vs ${describe(y)}`;
    if (x.t === 'text' && y.t === 'text') {
      if (x.v === y.v) continue;
      if (allowPrefix && i === b.length - 1 && x.v.startsWith(y.v)) return null;
      return `text differs: ${JSON.stringify(x.v.slice(0, 40))} vs ${JSON.stringify(y.v.slice(0, 40))}`;
    }
    if (x.t === 'cmd' && y.t === 'cmd') {
      if (x.name !== y.name || x.args.length !== y.args.length) return `command ${describe(x)} vs ${describe(y)}`;
      for (let k = 0; k < x.args.length; k++) {
        const rom = x.args[k]!;
        const shown = y.args[k]!;
        if (shown[0] === '@' || shown[0] === '&') {
          if (rom[0] !== '~' && rom[0] !== '^') return `${x.name} arg ${k}: expected a reference, ROM has ${rom}`;
          const loc = decodedRefLocation(rom);
          if (loc < 0) return `${x.name} arg ${k}: ROM pointer ${rom} is not a ROM address`;
          const m = LABEL_HEX.exec(shown);
          if (!m) continue; // named label (credit_name_list ...): target not derivable from the text
          const target = parseInt(m[1]!, 16);
          const off = m[2];
          if (off === 'M') {
            if (loc < target) return `${x.name} arg ${k}: ${shown} is after ROM pointer ${rom}`;
          } else {
            const want = target + (off ? parseInt(off, 16) : 0);
            if (loc !== want) return `${x.name} arg ${k}: ${shown} != ROM pointer ${hex(loc, 6)}`;
          }
        } else if (normalizeDecodedArg(rom).toUpperCase() !== shown.toUpperCase()) {
          return `${x.name} arg ${k}: ${shown} != ROM ${normalizeDecodedArg(rom)}`;
        }
      }
    }
  }
  return null;
}

/** True when `printed` is a strict token prefix of `decoded` (i.e. the comparison only succeeds with `allowPrefix`). */
export function isPrefixOnly(decoded: string, printed: string): boolean {
  return compareDecoded(decoded, printed) !== null && compareDecoded(decoded, printed, true) === null;
}

/**
 * Checks `printed` against the string stored at `addr`. Returns null when they match, otherwise a description of the
 * difference. A printed text that stops early is accepted when another known string starts inside the ROM string and
 * shares its terminator (the extractor cuts a string where another label points into it).
 */
export function checkAgainstRom(
  decoder: StringDecoder,
  kind: StringKind,
  addr: number,
  printed: string,
  isKnownString: (location: number) => boolean,
): string | null {
  const d = decoder.decode(addr, kind);
  const diff = compareDecoded(d.text, printed);
  if (diff === null) return null;
  if (compareDecoded(d.text, printed, true) !== null) return diff;
  for (let k = addr + 1; k < d.end; k++) {
    if (isKnownString(k) && decoder.decode(k, kind).end === d.end) return null;
  }
  return `${diff} (printed text is a prefix but no labelled string continues it)`;
}

function describe(t: Token): string {
  return t.t === 'text' ? `text ${JSON.stringify(t.v.slice(0, 30))}` : `[${t.name}${t.args.length ? ':' + t.args.join(',') : ''}]`;
}

// ---------------------------------------------------------------------------------------------
// ROM loading
// ---------------------------------------------------------------------------------------------

export function loadRom(path: string): Uint8Array {
  return new Uint8Array(readFileSync(path));
}

export function romPathsFromEnv(): { us?: string; jp?: string } {
  const strip = (v: string | undefined) => (v ? v.replace(/^"|"$/g, '') : undefined);
  return { us: strip(process.env['ROM_PATH']), jp: strip(process.env['ROM_PATH_JP']) };
}

// ---------------------------------------------------------------------------------------------
// Plain-text columns (English / Japanese)
// ---------------------------------------------------------------------------------------------

/** Pointer tables of the `[TPL:n]` name templates (speaker labels, `Tetron`, `Robot` ...): ROM file offset and entry count. */
export const TEMPLATE_TABLES: Record<Region, { table: number; count: number }> = {
  us: { table: 0x08d86e, count: 0x1e },
  jp: { table: 0x06f318, count: 0x1c },
};

/** Builds `id -> plain text` for the `[TPL:n]` templates of a ROM. */
export function loadTemplates(rom: Uint8Array, decoder: StringDecoder, region: Region): (id: string) => string | undefined {
  const { table, count } = TEMPLATE_TABLES[region];
  const bank = table >> 16;
  const texts: string[] = [];
  for (let i = 0; i < count; i++) {
    const ptr = rom[table + i * 2]! | (rom[table + i * 2 + 1]! << 8);
    texts.push(plainText(decoder.decode((bank << 16) | ptr).text));
  }
  return (id) => texts[parseInt(id, 16)];
}

/**
 * Plain text of a raw string as stored in the `English` / `Japanese` columns: literal text, `[N]` = line break,
 * `[FIN]` = blank line (page break), `[NAM:0]` = `HERONAM`, `[TPL:n]` = text of name template n; every other command is dropped.
 */
export function plainText(raw: string, template?: (id: string) => string | undefined): string {
  let out = '';
  for (const t of tokenize(raw)) {
    if (t.t === 'text') out += t.v;
    else if (t.name === 'N') out += '\n';
    else if (t.name === 'FIN') out += '\n\n';
    else if (t.name === 'NAM') out += 'HERONAM';
    else if (t.name === 'TPL') out += template?.(t.args[0] ?? '') ?? '';
  }
  return out;
}
