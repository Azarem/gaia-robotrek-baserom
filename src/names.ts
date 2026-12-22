/**
 * US ROM names, split by ROM bank.
 *
 * Each `us/names/bankNN.json` maps decimal ROM addresses to label names,
 * where NN is the two-digit hex bank (bank = floor(address / 65536)).
 *
 * Unlike `notes/`, names are required to extract and rebuild the ROM, so they
 * must be bundled into the published package. That rules out filesystem
 * discovery: every bank file is imported explicitly here and merged into the
 * flat address -> name dictionary the engine expects.
 *
 * To add a bank: create `us/names/bankNN.json` and add one import + one
 * array entry below.
 */
import bank00 from '../us/names/bank00.json' with { type: 'json' };
import bank04 from '../us/names/bank04.json' with { type: 'json' };

const bankNames: Record<string, string>[] = [
    bank00,
    bank04,
];

export const names: Record<string, string> = Object.assign({}, ...bankNames);
