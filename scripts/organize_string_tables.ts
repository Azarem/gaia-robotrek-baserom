/**
 * Split string_tables/shared.csv so strings that appear in multiple scenes of the
 * same us/groups.json group land in <group>.csv (e.g. prinkys_mansion.csv).
 *
 * Placement for rows currently in shared.csv:
 *   - One scene only                 → map_XXX.csv (scene id as 3-digit hex)
 *   - Multiple scenes, one group     → <group>.csv
 *   - Multiple groups / no scenes    → shared.csv (unchanged)
 *
 * system.csv and credits.csv are left alone. Existing map_*.csv rows are only
 * added to when a shared row collapses to a single scene.
 *
 * Scene reachability: every `string_XXXXXX` mention under extracted/ contributes the
 * scenes of that file (scene folder path, or actor → script_meta scenes for
 * group-level / system actors).
 *
 * Usage:
 *   npm run extract   # if extracted/ is missing or stale
 *   node --experimental-strip-types scripts/organize_string_tables.ts
 *   node --experimental-strip-types scripts/organize_string_tables.ts --apply
 */

import { existsSync, mkdirSync, readFileSync, readdirSync, unlinkSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';
import {
  ROOT,
  cellsToRow,
  readCsvFile,
  stringifyCsv,
  walk,
  type Row,
} from './string_tables_lib.ts';

const GROUPS_PATH = join(ROOT, 'us', 'groups.json');
const SCRIPT_META_PATH = join(ROOT, 'extracted', 'system', 'script_meta_028000.asm');
const TABLES_DIR = join(ROOT, 'string_tables');
const EXTRACTED_DIR = join(ROOT, 'extracted');

const RESERVED_HOMES = new Set(['shared', 'system', 'credits']);

interface GroupsJson {
  [group: string]:
    | { scenes?: Record<string, { id: number }>; [k: string]: unknown }
    | Record<string, { id: number } | unknown>;
}

interface SceneLoc {
  group: string;
  scene: string;
}

const STRING_TOKEN = /(?:console)?string_([0-9A-Fa-f]{6})/gi;

function buildSceneMaps(groups: GroupsJson): {
  sceneIdMap: Map<number, SceneLoc>;
  sceneNameToIds: Map<string, Set<number>>;
  groupScenes: Map<string, Set<number>>;
  groupNames: string[];
} {
  const sceneIdMap = new Map<number, SceneLoc>();
  const sceneNameToIds = new Map<string, Set<number>>();
  const groupScenes = new Map<string, Set<number>>();
  const groupNames: string[] = [];

  for (const [group, def] of Object.entries(groups)) {
    groupNames.push(group);
    const scenesBag =
      def && typeof def === 'object' && 'scenes' in def && def.scenes && typeof def.scenes === 'object'
        ? (def.scenes as Record<string, { id: number }>)
        : null;
    const items: [string, { id: number }][] = [];
    if (scenesBag) {
      for (const [scene, info] of Object.entries(scenesBag)) {
        if (info && typeof info === 'object' && typeof info.id === 'number') items.push([scene, info]);
      }
    } else if (def && typeof def === 'object') {
      // Flat groups (past_rococo, past_south_continent): scene entries at the group root.
      for (const [scene, info] of Object.entries(def)) {
        if (info && typeof info === 'object' && 'id' in info && typeof (info as { id: unknown }).id === 'number') {
          items.push([scene, info as { id: number }]);
        }
      }
    }
    const gScenes = new Set<number>();
    for (const [scene, info] of items) {
      sceneIdMap.set(info.id, { group, scene });
      let set = sceneNameToIds.get(scene);
      if (!set) {
        set = new Set();
        sceneNameToIds.set(scene, set);
      }
      set.add(info.id);
      gScenes.add(info.id);
    }
    groupScenes.set(group, gScenes);
  }
  return { sceneIdMap, sceneNameToIds, groupScenes, groupNames };
}

/** actor label → scene ids, same rules as organize_actors.ts (unk1 blocks via script_meta table). */
function parseActorScenes(asm: string): Map<string, Set<number>> {
  const tableMatch = asm.match(/script_meta_028000 \[([\s\S]*?)\n\]/);
  if (!tableMatch) throw new Error('Could not find script_meta_028000 table');

  const table: { id: number; label: string | null }[] = [];
  for (const raw of tableMatch[1]!.split(/\n/)) {
    const line = raw.trim();
    if (!line) continue;
    let m = /^&(\w+)\s*;([0-9A-Fa-f]+)/.exec(line);
    if (m) {
      table.push({ id: parseInt(m[2]!, 16), label: m[1]! });
      continue;
    }
    m = /^#\$0000\s*;([0-9A-Fa-f]+)/.exec(line);
    if (m) table.push({ id: parseInt(m[1]!, 16), label: null });
  }

  const blocks = new Map<string, string[]>();
  const blockRe = /^(unk1_[0-9A-Fa-f]+)\s*\[([\s\S]*?)\]/gm;
  let bm: RegExpExecArray | null;
  while ((bm = blockRe.exec(asm)) !== null) {
    const actors = [...bm[2]!.matchAll(/@actor_([0-9A-Fa-f]{6})/g)].map((x) => `actor_${x[1]!.toUpperCase()}`);
    blocks.set(bm[1]!, actors);
  }

  const actorScenes = new Map<string, Set<number>>();
  for (const { id, label } of table) {
    if (!label) continue;
    for (const actor of blocks.get(label) ?? []) {
      let set = actorScenes.get(actor);
      if (!set) {
        set = new Set();
        actorScenes.set(actor, set);
      }
      set.add(id);
    }
  }
  return actorScenes;
}

function actorLabelFromStem(stem: string): string | null {
  const m = /^actor_([0-9A-Fa-f]{6})$/i.exec(stem);
  return m ? `actor_${m[1]!.toUpperCase()}` : null;
}

function scenesForExtractedPath(
  rel: string,
  actorScenes: Map<string, Set<number>>,
  sceneNameToIds: Map<string, Set<number>>,
  groupScenes: Map<string, Set<number>>,
): Set<number> {
  const parts = rel.split(/[\\/]/);
  if (parts.length === 0) return new Set();
  const top = parts[0]!;
  const stem = parts[parts.length - 1]!.replace(/\.asm$/i, '');
  const label = actorLabelFromStem(stem);

  if (top === 'credits') {
    if (parts.length >= 2 && sceneNameToIds.has(parts[1]!)) return new Set(sceneNameToIds.get(parts[1]!)!);
    return new Set();
  }
  if (top === 'system') {
    if (label) return new Set(actorScenes.get(label) ?? []);
    return new Set(); // chunks: scenes come only from referencing files
  }
  if (top === 'unorganized') {
    if (parts.length >= 2 && /^map_[0-9A-Fa-f]+$/i.test(parts[1]!)) {
      return new Set([parseInt(parts[1]!.slice(4), 16)]);
    }
    if (label) return new Set(actorScenes.get(label) ?? []);
    return new Set();
  }
  if (parts.length >= 2 && sceneNameToIds.has(parts[1]!)) {
    return new Set(sceneNameToIds.get(parts[1]!)!);
  }
  if (label) {
    const fromMeta = actorScenes.get(label);
    if (fromMeta && fromMeta.size > 0) return new Set(fromMeta);
    return new Set(groupScenes.get(top) ?? []);
  }
  return new Set();
}

function collectStringScenes(
  actorScenes: Map<string, Set<number>>,
  sceneNameToIds: Map<string, Set<number>>,
  groupScenes: Map<string, Set<number>>,
): Map<string, Set<number>> {
  const out = new Map<string, Set<number>>();
  for (const file of walk(EXTRACTED_DIR, '.asm')) {
    if (file.split(/[\\/]/).pop() === 'string_table_0FB654.asm') continue;
    const rel = file.slice(EXTRACTED_DIR.length + 1).split(/[\\/]/).join('/');
    const scenes = scenesForExtractedPath(rel, actorScenes, sceneNameToIds, groupScenes);
    const text = readFileSync(file, 'utf8');
    STRING_TOKEN.lastIndex = 0;
    let m: RegExpExecArray | null;
    while ((m = STRING_TOKEN.exec(text)) !== null) {
      const key = m[1]!.toUpperCase();
      let set = out.get(key);
      if (!set) {
        set = new Set();
        out.set(key, set);
      }
      for (const id of scenes) set.add(id);
    }
  }
  return out;
}

function classifySharedHome(
  scenes: Set<number>,
  sceneIdMap: Map<number, SceneLoc>,
): string {
  if (scenes.size === 0) return 'shared';
  if (scenes.size === 1) {
    const id = [...scenes][0]!;
    return `map_${id.toString(16).toUpperCase().padStart(3, '0')}`;
  }
  const groups = new Set<string>();
  for (const id of scenes) {
    const loc = sceneIdMap.get(id);
    groups.add(loc ? loc.group : 'unorganized');
  }
  if (groups.size === 1) {
    const g = [...groups][0]!;
    // Never overwrite the reserved special tables via a group name collision.
    if (RESERVED_HOMES.has(g)) return 'shared';
    return g;
  }
  return 'shared';
}

function loadAllTables(): Map<string, Row[]> {
  const tables = new Map<string, Row[]>();
  for (const name of readdirSync(TABLES_DIR).filter((f) => f.endsWith('.csv')).sort()) {
    const csv = readCsvFile(join(TABLES_DIR, name));
    tables.set(name.replace(/\.csv$/, ''), csv.cells.map(cellsToRow));
  }
  return tables;
}

function usKey(row: Row): string {
  return parseInt(row.us, 16).toString(16).toUpperCase().padStart(6, '0');
}

function sortRows(rows: Row[]): Row[] {
  return [...rows].sort((a, b) => parseInt(a.us, 16) - parseInt(b.us, 16));
}

function main() {
  const apply = process.argv.includes('--apply');

  if (!existsSync(SCRIPT_META_PATH)) {
    throw new Error(`Missing ${SCRIPT_META_PATH} — run npm run extract first`);
  }
  if (!existsSync(GROUPS_PATH)) throw new Error(`Missing ${GROUPS_PATH}`);
  if (!existsSync(TABLES_DIR)) throw new Error(`Missing ${TABLES_DIR}`);

  const groups = JSON.parse(readFileSync(GROUPS_PATH, 'utf8')) as GroupsJson;
  const { sceneIdMap, sceneNameToIds, groupScenes, groupNames } = buildSceneMaps(groups);
  const actorScenes = parseActorScenes(readFileSync(SCRIPT_META_PATH, 'utf8'));
  const stringScenes = collectStringScenes(actorScenes, sceneNameToIds, groupScenes);

  const tables = loadAllTables();
  const shared = tables.get('shared') ?? [];
  if (shared.length === 0) {
    console.log('shared.csv is empty or missing; nothing to do.');
    return;
  }

  const moves = new Map<string, number>(); // home -> count
  const next = new Map<string, Row[]>();
  for (const [name, rows] of tables) {
    if (name === 'shared') continue;
    next.set(name, [...rows]);
  }
  const remainingShared: Row[] = [];

  for (const row of shared) {
    const key = usKey(row);
    const scenes = stringScenes.get(key) ?? new Set();
    const home = classifySharedHome(scenes, sceneIdMap);
    moves.set(home, (moves.get(home) ?? 0) + 1);
    if (home === 'shared') {
      remainingShared.push(row);
      continue;
    }
    let list = next.get(home);
    if (!list) {
      list = [];
      next.set(home, list);
    }
    list.push(row);
  }
  next.set('shared', remainingShared);

  console.log(`shared.csv rows: ${shared.length}`);
  console.log('Reclassification:');
  for (const [home, n] of [...moves.entries()].sort((a, b) => b[1] - a[1] || a[0].localeCompare(b[0]))) {
    const tag =
      home === 'shared'
        ? 'stay shared'
        : home.startsWith('map_')
          ? '→ single-scene map'
          : `→ group ${home}.csv`;
    console.log(`  ${n.toString().padStart(4)}  ${tag}`);
  }
  console.log(`Known groups in us/groups.json: ${groupNames.length}`);

  if (!apply) {
    console.log('\nDry run only. Pass --apply to rewrite string_tables/.');
    return;
  }

  mkdirSync(TABLES_DIR, { recursive: true });

  // Remove old shared and any group/map files we are about to rewrite; keep untouched files.
  const rewritten = new Set<string>();
  for (const [home, rows] of next) {
    const sorted = sortRows(rows);
    const path = join(TABLES_DIR, `${home}.csv`);
    if (sorted.length === 0) {
      if (existsSync(path) && home === 'shared') {
        // shared should not be deleted if empty? keep empty-check via validator — delete empty shared only if empty
        unlinkSync(path);
        console.log(`Removed empty ${home}.csv`);
      } else if (existsSync(path) && tables.has(home) && home !== 'shared') {
        // A previously non-empty file that became empty after moves shouldn't happen for non-shared.
      }
      continue;
    }
    // Only write files we changed: shared, new group homes, and map files that gained rows.
    const original = tables.get(home);
    const gainedFromShared = home !== 'shared' && moves.has(home) && (moves.get(home) ?? 0) > 0;
    const isShared = home === 'shared';
    if (!isShared && !gainedFromShared && original) continue;

    writeFileSync(path, stringifyCsv(sorted), 'utf8');
    rewritten.add(home);
    console.log(`Wrote ${home}.csv (${sorted.length} rows)`);
  }

  console.log(`Updated ${rewritten.size} file(s) under string_tables/.`);
}

main();
