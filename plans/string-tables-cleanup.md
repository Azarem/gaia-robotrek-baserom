# string_tables cleanup plan

Status: **DECISIONS RECEIVED - EXECUTING (see Progress)**

Repo: `gaia-robotrek-baserom`. Inputs: `extracted/**/*.asm`, `string_tables/map_*.csv`, `us/stringTypes.json`,
`jp/stringTypes.json`, US ROM + JP ROM (paths in `.env.local`: `ROM_PATH`, `ROM_PATH_JP`; both are headerless, 0x180000 bytes).

## 1. Findings (measured, not guessed)

| Fact | Number |
|---|---|
| CSV files | 418 (`map_006` ... `map_1CA`), header `Addr (US),Addr (JP),Raw (US),Raw (JP),English,Japanese,Retranslation,Notes` |
| CSV rows (incl. blank) | 4,349 |
| Blank/placeholder rows (empty Addr) | 630 (in 241 files) - 9 of them carry data in the wrong row (see below) |
| Distinct US addresses in CSVs | 1,594 (+ 1 bogus key from the blank rows) |
| Rows that are repeats of an already-listed address | 2,754 |
| Addresses listed in more than one file | 361 (353 groups are byte-identical copies, 8 differ only because `map_01C` has the JP data on a separate row) |
| Addresses listed twice inside the *same* file | 67 |
| Strings in extracted `.asm` (`string_XXXXXX \`...\``) | 2,329, all keys unique |
| asm strings **missing from every CSV** | **735** (see breakdown) |
| CSV addresses that do not exist in the asm | 0 |
| CSV `Raw (US)` equal to the asm text | 1,587 / 1,594 (the 7 others differ only in the label spelling of `[STR:...]`/`[JMP:...]` targets, e.g. `@actor_05A28E.string_05A401` vs `@string_05A401`) |
| US rows with no JP address | 3 distinct (`6EC3C`, `CCD51`, `CB3C7`) + 7 in `map_01C` (JP data sits on blank-address rows 13-19) |
| `Retranslation` / `Notes` columns populated | 0 rows (no data to lose, columns are kept anyway: `gaia-translate/games/robotrek/src/catalog.ts` reads them) |
| Same JP address used by two US addresses | 0 |

Missing-string breakdown (the "never reached from an actor in a scene" strings):

| Source | Missing |
|---|---|
| `system/string_table_0FB654.asm` | 256 |
| `system/chunk_018000.asm` | 248 |
| `system/chunk_08D15C.asm` (shared dialog block; 5 of its strings are already listed, in ~400 files each) | 139 |
| `credits/credit_strings.asm` | 61 |
| stray strings in scene / unorganized / system actors | 31 |

Why the CSVs are so bloated: the shared-dialog strings (`08E53F`, `08E55F`, `08E58A`, ...) are copied into ~400 map files, and
every "shared actor" under `extracted/system/actor_*.asm` is copied into every map that spawns it (157 strings, 412 rows).

Decoder prototype (scratch, outside repo): decoding the US ROM at each asm key with `us/stringTypes.json` reproduces the asm text for
2,293 / 2,329 strings, the other 36 differ only by the `[::]` marker. Decoding the JP ROM at `Addr (JP)` reproduces `Raw (JP)` for
1,562 / 1,591 pairs (again only `[::]`; the extractor's `[--]` layer-switch markers are not printed in the CSVs). So **location vs text is
mechanically checkable**; **US-vs-JP semantic pairing is not** (e.g. 165 pairs differ in control-code skeleton and 142 in `[FIN]` count -
usually legit re-pagination, sometimes a wrong pair), which is why the manual pass is Phase 4.

## 2. Decisions needed before editing

- [x] **D1 (decided)**: strings owned by exactly one map stay in `map_XXX.csv`. Strings reachable from 2+ maps in the **same** `us/groups.json` group go to `<group>.csv` (e.g. `prinkys_mansion.csv`). Strings reachable across multiple groups (shared actors, shared dialog block `chunk_08D15C`) stay in `shared.csv`. Strings not reachable from any map (`string_table_0FB654`, `chunk_018000`, boot) go to `system.csv`. Credits go to `credits.csv`. Re-split with `npm run organize-string-tables -- --apply`. gaia-translate `catalog.ts` may need its file-name regex updated for `<group>.csv`.
- [x] **D2 (decided)**: INCLUDE the 315 `consolestring_XXXXXX` strings (290 in `chunk_018000`, 24 in `credit_strings_02FCFC`, 1 boot warning).
      Target = 2,644 rows. Decoder/validator must handle the `ConsoleString` type (`~...~`, terminator 0) for both ROMs.
- Default for strings with no JP equivalent: allowed only with `Notes` = `No JP counterpart` (validator enforces).

## 3. To-do list

### Phase 0 - safety
- [ ] 0.1 `string_tables/` is **untracked** (no git safety net). Ask the user to commit it first (agents must not commit); additionally copy it to
      `%TEMP%\string_tables.bak-<date>` before any write.
- [ ] 0.2 Confirm ROM paths load from `.env.local` and both ROMs are 0x180000 bytes with no copier header.

### Phase 1 - shared library (committed, `scripts/`)
- [ ] 1.1 `scripts/string_tables_lib.ts` (run with `node --experimental-strip-types` like the other scripts):
      CSV reader/writer (RFC4180, multi-line cells, same quoting as current files, LF endings, trailing newline), asm string scanner
      (`string_XXXXXX` incl. `!` overrides ignored), ROM string decoder driven by `us/stringTypes.json` / `jp/stringTypes.json`
      (commands, layers, `on` layer switches, dictionaries, `[::]`, `^`/`~` reference args).
- [ ] 1.2 Reference canonicalisation: `[STR|JMP|TBL:<label or address>]` compared by target address (strip `actor_XXXXXX.` / `chunk_XXXXXX.`
      prefixes and `+M` marker offsets), `[--]` ignored.
- [ ] 1.3 Decoder self-test: all 2,329 US keys must decode to the asm text (resolve the 36 `[::]` cases, decide exact rule for the JP side).
- [ ] 1.4 Derive and test the rule that turns `Raw` into the `English` / `Japanese` columns (strip codes, `[N]` -> newline, name token, etc.)
      by reproducing all existing rows; use it for new rows and in the validator.

### Phase 2 - consolidate the 1,594 existing rows (scratch script, not committed)
- [ ] 2.1 Drop the 630 blank rows; repair the 9 data-bearing blank rows (`map_01C` rows 13-19 -> merge JP addr/raw/JP text into the matching US rows;
      `map_1CA` rows 1-2 -> find their US address and merge).
- [ ] 2.2 Merge duplicate groups (take the most complete row; assert no conflicting non-empty values; the 8 differing groups are the `map_01C` case).
- [ ] 2.3 Assign each string exactly one home per D1; sort rows by US address inside each file; keep the header and column order unchanged.
- [ ] 2.4 Normalise `Raw (US)` of the 7 reference-label rows to the exact asm text.
- [ ] 2.5 Delete CSV files that end up empty; list them in the progress log.
- [ ] 2.6 Check: every existing address appears exactly once, `gaia-translate` catalog still reads the folder (`map_XXX.csv` naming or its regex updated per D1).

### Phase 3 - add the 735 missing strings
- [ ] 3.1 Generate US rows from the asm / ROM (Raw, English).
- [ ] 3.2 Find JP counterparts:
      table / chunk strings -> align by table index and chunk order using `extracted-jp/system/chunk_*.asm` (regenerate with `npm run extract-jp`
      if stale) and the JP pointer tables; credits -> JP credit block; stray actor strings -> follow the JP actor that mirrors the US actor.
- [ ] 3.3 Fill `Addr (JP)`, `Raw (JP)`, `Japanese`; mark genuine US-only strings with `Notes`.
- [ ] 3.4 Place per D1 (new files if chosen), keep sorted by address.

### Phase 4 - manual US/JP validation (all 2,329 rows; no script may sign this off)
- [ ] 4.1 Generate review sheets of ~100 rows each (US raw/English, JP raw/Japanese decoded straight from the ROMs, address delta, skeleton diff flags).
- [ ] 4.2 Review order: flagged first (3 missing JP, 29 `[::]`-class, 165 skeleton diffs, 142 `[FIN]` diffs, outlier JP-US address deltas), then the rest.
- [ ] 4.3 For each row read both texts and confirm same speaker / same line of dialogue; wrong pairs are fixed by locating the real JP string
      (neighbouring JP addresses, same scene in JP ROM) and re-running the decoder check.
- [ ] 4.4 Record batch results (rows reviewed, rows corrected, rows unresolved) in the *Progress* section below; unresolved rows are listed for the user.

### Phase 5 - validator (committed)
- [ ] 5.1 `scripts/validate_string_tables.ts` + npm script `validate-strings`
      (`node --env-file=.env.local --experimental-strip-types scripts/validate_string_tables.ts [--us-rom <p>] [--jp-rom <p>] [--tables <dir>]`).
- [ ] 5.2 Errors (exit code 1):
      - bad header / wrong column count / blank row / non-uppercase or non-hex address / address outside ROM
      - `Raw (US)` != ROM decode at `Addr (US)`; `Raw (US)` != asm text for `string_<addr>`
      - `Raw (JP)` != JP ROM decode at `Addr (JP)`
      - `English` / `Japanese` not derivable from `Raw (US)` / `Raw (JP)`
      - a string key present in the asm but in no CSV, in more than one CSV or twice in one CSV; a CSV key not in the asm
      - a JP address used by two rows; missing JP address without the `No JP counterpart` note
- [ ] 5.3 Warnings (exit 0): control-code skeleton mismatch between US and JP, outlier JP-US address delta.
- [ ] 5.4 Summary output (files, rows, errors by class) and a run on the cleaned tables: 0 errors.

### Phase 6 - wrap-up
- [ ] 6.1 Re-run decoder self-test + validator + `gaia-translate` catalog build (read-only check that it still ingests the folder).
- [ ] 6.2 Final report: files deleted / created, row counts (target = 2,329 rows, or 2,644 with D2 = include consolestrings), review stats.
- [ ] 6.3 Ask the user to commit (`string_tables/`, `scripts/*`, `package.json`, `plans/`).

## 4. Out of scope unless asked
Editing `gaia-translate` (`catalog.ts` only reads `map_<hex>.csv`; a non-map home file from D1 needs a one-line regex change there),
changing `extracted/` or `us/*.json`, filling `Retranslation` / `Notes`.

## 5. Progress

- [x] Analysis, plan written.
- [x] Phase 0: backup of the old tables in `%TEMP%\string_tables.bak-20261216` (the folder was untracked); ROMs load via `.env.local`.
- [x] Phase 1: `scripts/string_tables_lib.ts` (decoder, CSV, plain-text rule). Self-test: all 2,644 US and 2,381 JP asm strings match the ROM decode; `plainText` reproduces 1,594/1,594 English and 1,591/1,591 Japanese cells of the old tables.
- [x] Phase 2: consolidation. 418 old files (4,349 rows incl. 630 blank rows and duplicates) -> 192 files / 2,644 rows: 189 `map_XXX.csv`, `shared.csv` (457), `system.csv` (795), `credits.csv` (86). 229 old CSVs removed (empty or merged). Every asm string exactly once; 0 old US rows lost.
- [x] Follow-up: multi-scene same-group strings moved from `shared.csv` into `<group>.csv` via `scripts/organize_string_tables.ts`.
- [x] Phase 3: JP pairing for the 1,050 new rows (template tables by index, alignment, reference / fall-through / neighbour rules, credit transliteration).
- [x] Phase 4: manual review of all 2,374 US/JP pairs (US + JP plain text read side by side, plus monotonic-order and skeleton checks against the neighbouring JP strings). Corrections (only `Addr (JP)` changed):
  - `map_05A` 6EAF2..6EC3C: chain shifted by one JP string (6 rows corrected, 6EC3C newly paired).
  - `map_182` 0CB313/0CB315/0CB345/0CB3C7 (JP 0AC13D prefix, 0AC13F, 0AC16D, 0AC1EC) and `map_17B` 0CCD51 (JP 0ADBDC).
  - `system` 01F612..01F622 (roman numerals, JP 01F762..01F772), 01F88E..01FFxx (112 item/equipment names + 58 monster names, positional pairing verified by equal list lengths), 01F88E blank.
  - Newly paired: 0984F4 (09847B), 07B2F5 (07B1B3), 06B69D (06B400).
  - Unresolved / no counterpart: 270 rows with no JP string (256 US dictionary entries + 14 US-only rows, each with a `No JP counterpart: ...` note). JP-only strings with no US row: 01E71A, 01E7F4 (kana grids), 01FFBB, 01FFBD, 01FFBF, 01FFC1, 04F9C8, 04F9FA.
- [x] Phase 5: `scripts/validate_string_tables.ts` + `npm run validate-strings`. Result on the new tables: 0 errors, 169 warnings (US/JP control-code skeleton differences, reviewed by eye; these are legitimate translation differences).
- [x] Phase 6: final report given to the user; commit requested.
