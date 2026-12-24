import { fileURLToPath } from 'url';
import { existsSync, readdirSync, readFileSync } from 'fs';
import { createHash } from 'crypto';
import { dirname, join, resolve } from 'path';
import { DbBlock, DbFile, DbGroup, DbStringType, DbStruct, CopDef, DbFileType, RomProcessingConstants, crc32_buffer, saveFileAsText } from '@gaialabs/core';
import { DbRootUtils, extractWithSweep, testByteExact } from '@gaialabs/core';
import type { ByteExactOptions } from '@gaialabs/core';
import type { DbAddressingMode, DbConfig, DbGameRomModule } from '@gaialabs/core';
import { snes } from '@gaialabs/core';

const __pkgRoot = join(dirname(fileURLToPath(import.meta.url)), '..');

import config from '../us/config.json' with { type: 'json' };
import blocks from '../us/blocks.json' with { type: 'json' };
import copdef from '../us/copdef.json' with { type: 'json' };
import files from '../us/files.json' with { type: 'json' };
import groups from '../us/groups.json' with { type: 'json' };
import labels from '../us/labels.json' with { type: 'json' };
import mnemonics from '../us/mnemonics.json' with { type: 'json' };
import overrides from '../us/overrides.json' with { type: 'json' };
import rewrites from '../us/rewrites.json' with { type: 'json' };
import strings from '../us/stringTypes.json' with { type: 'json' };
import structs from '../us/structs.json' with { type: 'json' };
import transforms from '../us/transforms.json' with { type: 'json' };
import fileTypes from '../us/fileTypes.json' with { type: 'json' };
import types from '../us/types.json' with { type: 'json' };
import { names } from './names.ts';
import { mapPointer } from './map-pointer.ts';

import configJP from '../jp/config.json' with { type: 'json' };
import blocksJP from '../jp/blocks.json' with { type: 'json' };
import copdefJP from '../jp/copdef.json' with { type: 'json' };
import filesJP from '../jp/files.json' with { type: 'json' };
import groupsJP from '../jp/groups.json' with { type: 'json' };
import labelsJP from '../jp/labels.json' with { type: 'json' };
import mnemonicsJP from '../us/mnemonics.json' with { type: 'json' };
import overridesJP from '../jp/overrides.json' with { type: 'json' };
import rewritesJP from '../jp/rewrites.json' with { type: 'json' };
import stringsJP from '../jp/stringTypes.json' with { type: 'json' };
import structsJP from '../jp/structs.json' with { type: 'json' };
import transformsJP from '../jp/transforms.json' with { type: 'json' };
import fileTypesJP from '../us/fileTypes.json' with { type: 'json' };
import typesJP from '../jp/types.json' with { type: 'json' };

export const db : DbGameRomModule = {
    mnemonics: { ...snes.vectors, ...mnemonics },
    overrides: overrides as unknown as Record<string, Record<string, number>>,
    rewrites,
    blocks: blocks as unknown as Record<string, Record<string, Partial<DbBlock>>>,
    copdef: copdef as unknown as Record<string, Partial<CopDef>>,
    files: files as unknown as Record<string, Record<string, Record<string, Partial<DbFile>>>>,
    groups: groups as unknown as Record<string, Partial<DbGroup>>,
    labels, //: labels as unknown as Record<string, string>,
    strings: strings as unknown as Record<string, Partial<DbStringType>>,
    structs: structs as unknown as Record<string, DbStruct>,
    transforms,
    config: config as unknown as DbConfig,
    fileTypes: fileTypes as unknown as Record<string, Partial<DbFileType>>,
    addrModes: snes.addressingModes as unknown as Record<string, Partial<DbAddressingMode>>,
    headers: snes.headers,
    names,
    types,
    memberTypes: { MapPointer: mapPointer(13, 24) }
};

export const jp : DbGameRomModule = {
    mnemonics: { ...snes.vectors, ...mnemonicsJP },
    overrides: overridesJP as unknown as Record<string, Record<string, number>>,
    rewrites: rewritesJP,
    blocks: blocksJP as unknown as Record<string, Record<string, Partial<DbBlock>>>,
    copdef: copdefJP as unknown as Record<string, Partial<CopDef>>,
    files: filesJP as unknown as Record<string, Record<string, Record<string, Partial<DbFile>>>>,
    groups: groupsJP as unknown as Record<string, Partial<DbGroup>>,
    labels: labelsJP, // as unknown as Record<number, string>,
    strings: stringsJP as unknown as Record<string, Partial<DbStringType>>,
    structs: { ...structs, ...structsJP } as unknown as Record<string, DbStruct>,
    transforms: transformsJP,
    config: configJP as unknown as DbConfig,
    fileTypes: fileTypesJP as unknown as Record<string, Partial<DbFileType>>,
    addrModes: snes.addressingModes as unknown as Record<string, Partial<DbAddressingMode>>,
    headers: snes.headers,
    types: typesJP,
    memberTypes: { MapPointer: mapPointer(12, 24) }
};

export async function extract(romPath: string, outPath: string) {
    if (!romPath) romPath = process.env.ROM_PATH ?? '';
    if (!romPath) throw new Error('No ROM path: pass one or set ROM_PATH in .env.local');
    if(!outPath) outPath = './extracted';

    var dbRoot = DbRootUtils.fromGameModule(db);

    await DbRootUtils.extractAllContent(dbRoot, romPath, outPath);
}

export async function extractJP(romPath: string, outPath: string) {
    if (!romPath) romPath = process.env.ROM_PATH_JP ?? '';
    if (!romPath) throw new Error('No ROM path: pass one or set ROM_PATH_JP in .env.local');
    if(!outPath) outPath = './extracted-jp';

    var dbRoot = DbRootUtils.fromGameModule(jp);

    await DbRootUtils.extractAllContent(dbRoot, romPath, outPath);
}

export interface RebuildSettings {
    artifactsDir?: string;
    mode?: string;
}

/** `tagged` when the extracted asm carries `; {n}` line-tracking numbers (`npm run extract:lt`), `plain` when it does not, `unknown` if nothing could be read. */
export function detectBuildMode(extractedPath: string): string {
    const probeDir = join(extractedPath, 'system', 'engine');
    if (!existsSync(probeDir)) return 'unknown';
    for (const file of readdirSync(probeDir).filter(f => f.endsWith('.asm')).slice(0, 20)) {
        const text = readFileSync(join(probeDir, file), 'utf-8');
        if (/;\s*\{\d+\}/.test(text)) return 'tagged';
    }
    return 'plain';
}

export async function rebuild(inPath: string, outPath: string, baseRomPath: string, modulePaths?: string[], options?: string[], settings?: RebuildSettings) {
    if(!inPath) inPath = './extracted';
    if(!outPath) outPath = `./rebuilt/${process.env.ROM_NAME ?? 'Robotrek - Rebuilt'}.smc`;
    if(!baseRomPath) baseRomPath = join(__pkgRoot, 'baserom');
    
    const moduleNames = modulePaths?.map(path => path.split('/').pop()!);
    var dbRoot = DbRootUtils.fromGameModule(db);

    const outData = await DbRootUtils.rebuildAllContent(dbRoot, [inPath, baseRomPath, ...(modulePaths || [])], outPath, moduleNames);
    
    const romSha1 = createHash('sha1').update(outData.romData).digest('hex');
    const mode = settings?.mode ?? detectBuildMode(inPath);
    console.log(`ROM: ${resolve(outPath)}`);
    console.log(`SHA-1: ${romSha1}`);
    console.log(`Size: ${outData.romData.length} bytes, mode: ${mode}, checksum: ${outData.header.checksum}`);
    
    if(options?.includes('artifacts')) {
        console.log('Generating artifacts...');
        const artifactPath = settings?.artifactsDir ?? './artifacts';
        let totalSize = 0;

        const fileLayoutArtifact = outData.files.filter((file) => file.size > 0).sort((a, b) => a.location - b.location).map((file) => {
            totalSize += file.size;
            return `  "${file.location.toString(16).toUpperCase().padStart(6, '0')}" : "${file.name}"`;
        });

        const fileLayoutArtifactText = `{${RomProcessingConstants.NEWLINE}${fileLayoutArtifact.join(',' + RomProcessingConstants.NEWLINE)}${RomProcessingConstants.NEWLINE}}`;
        await saveFileAsText(join(artifactPath, 'file-layout.json'), fileLayoutArtifactText);

        const masterArtifact = Object.entries(outData.masterLookup)
        .filter((entry) => !entry[0].match(/[!+-]$/))
        .sort((a, b) => a[1].location - b[1].location)
        .map((entry) => {
            return `  "${entry[0]}": "${entry[1].location.toString(16).toUpperCase().padStart(6, '0')}"`;
        });

        const masterArtifactText = `{${RomProcessingConstants.NEWLINE}${masterArtifact.join(',' + RomProcessingConstants.NEWLINE)}${RomProcessingConstants.NEWLINE}}`;
        await saveFileAsText(join(artifactPath, 'master-lookup.json'), masterArtifactText);

        const crc = crc32_buffer(outData.romData);
        const crcText = JSON.stringify({ checksum: outData.header.checksum, crc, totalSize, mode, sha1: romSha1 }, null, 2);
        await saveFileAsText(join(artifactPath, 'crc.json'), crcText);
    }
}

export async function rebuildJp(inPath: string, outPath: string, baseRomPath: string, modulePaths?: string[]) {
    if(!inPath) inPath = './extracted-jp';
    if(!outPath) outPath = `./rebuilt-jp/${process.env.ROM_NAME_JP ?? 'Slap Stick - Rebuilt'}.smc`;
    if(!baseRomPath) baseRomPath = join(__pkgRoot, 'baserom-jp');
    
    var dbRoot = DbRootUtils.fromGameModule(jp);

    await DbRootUtils.rebuildAllContent(dbRoot, [inPath, baseRomPath, ...(modulePaths || [])], outPath);
}

/** What the US mapping does not say, for the byte-exact test */
const BYTE_EXACT_US: ByteExactOptions = {
    // Header vectors the game leaves at $FFFF, and BRK at $8019, which has no label
    config: {
        nativeBrk: 0x8019, nativeAbort: 0xFFFF,
        emulationCop: 0xFFFF, emulationAbort: 0xFFFF, emulationNmi: 0xFFFF, emulationBrk: 0xFFFF,
        vectorFFE0: 0xFFFF, vectorFFE2: 0xFFFF, vectorFFEC: 0xFFFF, vectorFFF0: 0xFFFF, vectorFFF2: 0xFFFF, vectorFFF6: 0xFFFF,
    } as Partial<DbConfig>,
};

/** Byte-exact test, for automated tests only: rebuilds the extract alone, pinned, with exact asm, and compares it with the original ROM */
export async function testPinned(region: 'us' | 'jp' = 'us', romPath?: string): Promise<boolean> {
    const result = region === 'jp'
        ? await testByteExact(jp, {
            romPath: romPath ?? process.env.ROM_PATH_JP, romVariable: 'ROM_PATH_JP',
            outPath: './rebuilt-jp/pinned-test.smc', extractedPath: './extracted-jp', extractCommand: 'npm run extract-jp', mapping: {},
        })
        : await testByteExact(db, { romPath: romPath ?? process.env.ROM_PATH, mapping: BYTE_EXACT_US });
    return result.passed;
}

// CLI handler - only execute when run directly (not when imported as a module)
// Check if this module is being run directly
const isMainModule = resolve(process.argv[1] || '') === fileURLToPath(import.meta.url);

if (isMainModule) {
    const command = process.argv[2];
    const args = process.argv.slice(3);

    const flags = [];
    //--key=value options keep the case of the value (paths); they are not flags.
    const values: Record<string, string> = {};
    for(let index = 0; index < args.length; index++) {
        const arg = args[index];
        const valueMatch = /^--([A-Za-z][A-Za-z0-9-]*)=(.*)$/.exec(arg);
        if(valueMatch) {
            values[valueMatch[1].toLowerCase()] = valueMatch[2];
            args.splice(index, 1);
            index--;
            continue;
        }
        if(arg.startsWith('--')) {
            flags.push(arg.slice(2).toLowerCase());
            args.splice(index, 1);
            index--;
        }
    }

    (async () => {
        try {
            switch (command) {
                case 'extract':
                    console.log('Starting ROM extraction...');
                    console.log('ROM Path:', args[0]);
                    console.log('Output Path:', args[1] || '../extracted');
                    await extract(args[0], args[1]);
                    console.log('ROM extraction completed successfully!');
                    break;
                case 'extract-jp':
                    console.log('Starting ROM extraction...');
                    console.log('ROM Path:', args[0]);
                    console.log('Output Path:', args[1] || '../extracted-jp');
                    await extractJP(args[0], args[1]);
                    console.log('ROM extraction completed successfully!');
                    break;
                case 'test':
                    console.log('Starting byte-exact test...');
                    if (!await testPinned('us', args[0])) process.exit(1);
                    break;
                case 'test-jp':
                    console.log('Starting JP byte-exact test...');
                    if (!await testPinned('jp', args[0])) process.exit(1);
                    break;
                case 'rebuild':
                    console.log('Starting ROM rebuild...');
                    await rebuild(args[0], values['out'] ?? args[1], args[2], undefined, flags, {
                        artifactsDir: values['artifacts-dir'],
                        mode: values['mode'],
                    });
                    console.log('ROM rebuild completed successfully!');
                    break;
                case 'rebuild-jp':
                    console.log('Starting JP ROM rebuild...');
                    await rebuild(args[0], args[1], args[2]);
                    console.log('ROM rebuild completed successfully!');
                    break;
                default:
                    console.error('Unknown command:', command);
                    console.log('Available commands: extract, extract-jp, rebuild, rebuild-jp, test, test-jp');
                    process.exit(1);
            }
        } catch (error) {
            console.error('Error:', error);
            process.exit(1);
        }
    })();
}
