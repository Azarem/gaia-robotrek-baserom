import type { OddLocationCodec } from '@gaialabs/core';

/**
 * The compressed-file pointers of the map lists (`!label`). Bits 0-14 are the offset in a 32 KB half bank; the bits above
 * count half banks from the bank the pointer itself is in. Counts from `span` on, and all counts outside the `base` bank,
 * lead to the lower half of a bank; the others to the upper half.
 *
 * @param base bank of the main map list
 * @param span number of banks of the ROM
 */
export function oddLocation(base: number, span: number): OddLocationCodec {
    return {
        decode(value, position) {
            const from = position >> 16;
            const offset = value & 0x7FFF;
            const count = (value >> 15) + from;
            if (count >= span) return ((count - span) & 0x3F) << 16 | offset;
            return (count & 0x3F) << 16 | (from === base ? 0x8000 : 0) | offset;
        },
        encode(location, position) {
            const from = position >> 16;
            const bank = location >> 16;
            const isUpper = (location & 0x8000) !== 0;
            // Where two counts lead to the same place, the game has the smaller one
            const isDirect = bank >= from && bank < span && isUpper === (from === base);
            const count = (isDirect ? bank : bank + span) - from;
            const value = count << 15 | location & 0x7FFF;
            if (count < 0 || value > 0xFFFFFF || this.decode(value, position) !== location) {
                throw new Error(`No map list pointer at ${position.toString(16)} can reach ${location.toString(16)}`);
            }
            return value;
        },
    };
}
