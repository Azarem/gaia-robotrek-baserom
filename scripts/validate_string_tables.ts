/**
 * Validates string_tables/*.csv against the extracted asm and the two ROMs.
 *
 *   npm run validate-strings
 *   node --env-file=.env.local --experimental-strip-types scripts/validate_string_tables.ts \
 *        [--tables <dir>] [--asm <dir>] [--us-rom <file>] [--jp-rom <file>] [--max <n>]
 *
 * ROM paths default to ROM_PATH (US) and ROM_PATH_JP (JP) from the environment (.env.local).
 *
 * What is checked (errors, exit code 1):
 *   - file names (`map_XXX.csv`, `shared.csv`, `system.csv`, `credits.csv`, or `<group>.csv` from us/groups.json),
 *     header, 8 cells per row, no blank rows, canonical upper-case hex addresses, rows sorted by US address
 *   - every `string_XXXXXX` / `consolestring_XXXXXX` of extracted/**.asm appears in exactly one row of exactly one file,
 *     and no row refers to an address that is not a string of the asm
 *   - `Raw (US)` equals the asm text, and decodes from the US ROM at `Addr (US)`
 *   - `Raw (JP)` decodes from the JP ROM at `Addr (JP)`; a JP address is used by one row only; a row without a JP
 *     address has no JP text and a `Notes` starting with `No JP counterpart`
 *   - `English` / `Japanese` are the plain text of `Raw (US)` / `Raw (JP)` (`[N]` newline, `[FIN]` blank line,
 *     `[NAM:0]` = HERONAM, `[TPL:n]` = name template n read from the ROM)
 * Warnings (exit code 0): a US/JP pair whose control-code structure differs. The US-to-JP pairing itself (is the JP string
 * the same line of the game as the US one?) cannot be proven by a script; it was reviewed by hand.
 */

import { existsSync, readFileSync, readdirSync } from 'node:fs';
import { join, resolve } from 'node:path';
import {
  COLUMNS,
  ROOT,
  StringDecoder,
  checkAgainstRom,
  cellsToRow,
  loadRom,
  loadStringTypes,
  loadTemplates,
  plainText,
  readAsmStrings,
  readCsvFile,
  romPathsFromEnv,
  tokenize,
  type AsmString,
  type Row,
} from './string_tables_lib.ts';

// ---------------------------------------------------------------------------------------------

interface Options {
  tables: string;
  asm: string;
  usRom: string;
  jpRom: string;
  max: number;
}

function parseArgs(argv: string[]): Options {
  const env = romPathsFromEnv();
  const o: Partial<Options> = { tables: join(ROOT, 'string_tables'), asm: join(ROOT, 'extracted'), usRom: env.us, jpRom: env.jp, max: 8 };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i]!;
    const v = argv[i + 1];
    if (a === '--tables' && v) (o.tables = resolve(v)), i++;
    else if (a === '--asm' && v) (o.asm = resolve(v)), i++;
    else if (a === '--us-rom' && v) (o.usRom = resolve(v)), i++;
    else if (a === '--jp-rom' && v) (o.jpRom = resolve(v)), i++;
    else if (a === '--max' && v) (o.max = Number(v)), i++;
    else throw new Error(`Unknown argument ${a}`);
  }
  if (!o.usRom || !o.jpRom) throw new Error('ROM paths missing: pass --us-rom/--jp-rom or set ROM_PATH and ROM_PATH_JP (.env.local).');
  return o as Options;
}

class Report {
  readonly errors = new Map<string, string[]>();
  readonly warnings = new Map<string, string[]>();
  error(cls: string, msg: string) {
    (this.errors.get(cls) ?? this.errors.set(cls, []).get(cls)!).push(msg);
  }
  warn(cls: string, msg: string) {
    (this.warnings.get(cls) ?? this.warnings.set(cls, []).get(cls)!).push(msg);
  }
  print(max: number) {
    for (const [title, map] of [['ERROR', this.errors], ['WARNING', this.warnings]] as const) {
      for (const [cls, list] of map) {
        console.log(`${title} ${cls}: ${list.length}`);
        for (const m of list.slice(0, max)) console.log(`    ${m}`);
        if (list.length > max) console.log(`    ... ${list.length - max} more`);
      }
    }
  }
  get errorCount() {
    return [...this.errors.values()].reduce((n, l) => n + l.length, 0);
  }
}

const SPECIAL_FILES = new Set(['shared', 'system', 'credits']);
const MAP_FILE = /^map_[0-9A-F]{3}$/;
const canonicalHex = (n: number) => n.toString(16).toUpperCase();
const HEX = /^[0-9A-F]+$/;

function loadGroupFileNames(): Set<string> {
  const groupsPath = join(ROOT, 'us', 'groups.json');
  if (!existsSync(groupsPath)) return new Set();
  const groups = JSON.parse(readFileSync(groupsPath, 'utf8')) as Record<string, unknown>;
  return new Set(Object.keys(groups).filter((g) => !SPECIAL_FILES.has(g) && !MAP_FILE.test(g)));
}

function isAllowedTableFile(file: string, groupNames: Set<string>): boolean {
  if (!file.endsWith('.csv')) return false;
  const stem = file.slice(0, -4);
  return SPECIAL_FILES.has(stem) || MAP_FILE.test(stem) || groupNames.has(stem);
}

/** Control-code skeleton used to flag structurally different pairs (header variants and timing/colour codes are ignored). */
function skeleton(raw: string): string {
  const alias: Record<string, string> = { DF2: 'DEF', DFT: 'DEF', DF4: 'DEF', DF5: 'DEF', '08': 'CLR', '0B': 'BOR' };
  const keep = new Set(['DEF', 'TPL', 'CLR', 'FIN', 'END', 'NXT', 'JMP', 'STR', 'TBL', 'NUM', 'DEC', 'POS', 'BOX', 'FIL', 'BOR', 'ESC', 'DES', 'WAI', 'PGE', 'SKP']);
  const out: string[] = [];
  for (const t of tokenize(raw)) {
    if (t.t !== 'cmd') continue;
    const n = alias[t.name] ?? t.name;
    if (keep.has(n)) out.push(n);
  }
  return out.join(' ');
}

function main() {
  const opt = parseArgs(process.argv.slice(2));
  const report = new Report();

  const usRom = loadRom(opt.usRom);
  const jpRom = loadRom(opt.jpRom);
  const usDec = new StringDecoder(usRom, loadStringTypes('us'));
  const jpDec = new StringDecoder(jpRom, loadStringTypes('jp'));
  const usTpl = loadTemplates(usRom, usDec, 'us');
  const jpTpl = loadTemplates(jpRom, jpDec, 'jp');

  const asm = readAsmStrings(opt.asm);
  const asmByKey = new Map<string, AsmString>();
  for (const s of asm) {
    if (asmByKey.has(s.key)) report.error('asm-duplicate-key', `${s.key} declared twice (${asmByKey.get(s.key)!.file}, ${s.file})`);
    asmByKey.set(s.key, s);
  }
  const knownUs = new Set(asm.map((s) => parseInt(s.key, 16)));

  const groupNames = loadGroupFileNames();
  const files = readdirSync(opt.tables).filter((f) => f.endsWith('.csv')).sort();
  const usSeen = new Map<string, string[]>(); // canonical US addr -> "file:row"
  const jpSeen = new Map<string, string[]>();
  let rowCount = 0;
  let pairWarnings = 0;

  for (const file of files) {
    if (!isAllowedTableFile(file, groupNames)) {
      report.error(
        'file-name',
        `${file}: expected map_XXX.csv, shared.csv, system.csv, credits.csv, or <group>.csv from us/groups.json`,
      );
    }
    const csv = readCsvFile(join(opt.tables, file));
    if (csv.header.length !== COLUMNS.length || COLUMNS.some((c, i) => csv.header[i] !== c)) report.error('header', `${file}: header is ${JSON.stringify(csv.header)}`);
    if (csv.cells.length === 0) report.error('empty-file', `${file}: no rows`);
    let prevUs = -1;

    csv.cells.forEach((cells, idx) => {
      const where = `${file}:${idx + 2}`;
      rowCount++;
      if (cells.length !== COLUMNS.length) {
        report.error('cell-count', `${where}: ${cells.length} cells`);
        return;
      }
      const row: Row = cellsToRow(cells);
      if (cells.every((c) => c === '')) {
        report.error('blank-row', where);
        return;
      }

      // ---- US side ---------------------------------------------------------------------------
      if (!HEX.test(row.us) || canonicalHex(parseInt(row.us, 16)) !== row.us) {
        report.error('us-address-format', `${where}: Addr (US) "${row.us}" is not canonical upper-case hex`);
        return;
      }
      const usAddr = parseInt(row.us, 16);
      const key = row.us.padStart(6, '0');
      (usSeen.get(key) ?? usSeen.set(key, []).get(key)!).push(where);
      if (usAddr < prevUs) report.warn('row-order', `${where}: rows are not sorted by Addr (US)`);
      prevUs = usAddr;

      const a = asmByKey.get(key);
      if (!a) {
        report.error('us-not-in-asm', `${where}: ${key} is not a string of ${opt.asm}`);
        return;
      }
      if (row.rawUs !== a.text) report.error('raw-us-vs-asm', `${where}: Raw (US) differs from ${a.file}:${a.line}`);
      if (usAddr >= usRom.length) report.error('us-rom-range', `${where}: ${key} is outside the US ROM`);
      else {
        const diff = checkAgainstRom(usDec, a.kind, usAddr, row.rawUs, (l) => knownUs.has(l));
        if (diff) report.error('raw-us-vs-rom', `${where}: ${diff}`);
      }
      const en = plainText(row.rawUs, usTpl);
      if (row.english !== en) report.error('english-column', `${where}: English is not the plain text of Raw (US): ${JSON.stringify(row.english.slice(0, 50))} vs ${JSON.stringify(en.slice(0, 50))}`);

      // ---- JP side ---------------------------------------------------------------------------
      if (row.jp === '') {
        if (row.rawJp !== '' || row.japanese !== '') report.error('jp-text-without-address', `${where}: Raw (JP)/Japanese filled but Addr (JP) is empty`);
        if (!row.notes.startsWith('No JP counterpart')) report.error('jp-missing', `${where}: no Addr (JP) and Notes does not start with "No JP counterpart"`);
        return;
      }
      if (!HEX.test(row.jp) || canonicalHex(parseInt(row.jp, 16)) !== row.jp) {
        report.error('jp-address-format', `${where}: Addr (JP) "${row.jp}" is not canonical upper-case hex`);
        return;
      }
      const jpAddr = parseInt(row.jp, 16);
      const jkey = row.jp.padStart(6, '0') + (a.kind === 'console' ? 'c' : 's');
      (jpSeen.get(jkey) ?? jpSeen.set(jkey, []).get(jkey)!).push(where);
      if (jpAddr >= jpRom.length) {
        report.error('jp-rom-range', `${where}: ${row.jp} is outside the JP ROM`);
        return;
      }
      const jdiff = checkAgainstRom(jpDec, a.kind, jpAddr, row.rawJp, () => true);
      if (jdiff) report.error('raw-jp-vs-rom', `${where}: ${jdiff}`);
      const ja = plainText(row.rawJp, jpTpl);
      if (row.japanese !== ja) report.error('japanese-column', `${where}: Japanese is not the plain text of Raw (JP): ${JSON.stringify(row.japanese.slice(0, 40))} vs ${JSON.stringify(ja.slice(0, 40))}`);
      if (row.notes.startsWith('No JP counterpart')) report.error('jp-note-with-address', `${where}: Notes says "No JP counterpart" but Addr (JP) is set`);
      if (skeleton(row.rawUs) !== skeleton(row.rawJp)) {
        pairWarnings++;
        report.warn('pair-structure', `${where}: US [${skeleton(row.rawUs)}] vs JP [${skeleton(row.rawJp)}]`);
      }
    });
  }

  for (const [key, where] of usSeen) if (where.length > 1) report.error('us-duplicate', `${key} appears ${where.length} times: ${where.slice(0, 4).join(', ')}`);
  for (const [key, where] of jpSeen) if (where.length > 1) report.error('jp-duplicate', `JP ${key.slice(0, 6)} is the counterpart of ${where.length} rows: ${where.slice(0, 4).join(', ')}`);
  for (const [key, s] of asmByKey) if (!usSeen.has(key)) report.error('asm-string-missing', `${key} (${s.kind}) from ${s.file}:${s.line} is in no CSV`);

  report.print(opt.max);
  console.log(
    `\n${files.length} files, ${rowCount} rows, ${usSeen.size} distinct US strings of ${asmByKey.size} in the asm, ` +
      `${jpSeen.size} JP strings, ${pairWarnings} structural pair warnings, ${report.errorCount} errors`,
  );
  if (!existsSync(opt.asm)) console.log(`note: ${opt.asm} does not exist`);
  process.exitCode = report.errorCount > 0 ? 1 : 0;
}

main();
