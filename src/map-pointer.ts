import type { DbMemberType } from '@gaialabs/core';

/**
 * The compressed-file pointers of the map lists (`!label`), a struct member type. Bits 0-14 are the offset in a 32 KB
 * half bank; the bits above count half banks from the bank the pointer itself is in. Counts from `span` on, and all
 * counts outside the `base` bank, lead to the lower half of a bank; the others to the upper half.
 *
 * Only pinned builds write such a count; other rebuilds write the CPU address, for a loader that is patched to read it.
 *
 * @param base bank of the main map list
 * @param span number of banks of the ROM
 */
export function mapPointer(base: number, span: number): DbMemberType {
    const decode = (value: number, position: number): number => {
        const from = position >> 16;
        const offset = value & 0x7FFF;
        const count = (value >> 15) + from;
        if (count >= span) return ((count - span) & 0x3F) << 16 | offset;
        return (count & 0x3F) << 16 | (from === base ? 0x8000 : 0) | offset;
    };
    const encode = (location: number, position: number): number => {
        const from = position >> 16;
        const bank = location >> 16;
        const isUpper = (location & 0x8000) !== 0;
        // Where two counts lead to the same place, the game has the smaller one
        const isDirect = bank >= from && bank < span && isUpper === (from === base);
        const count = (isDirect ? bank : bank + span) - from;
        const value = count << 15 | location & 0x7FFF;
        if (count < 0 || value > 0xFFFFFF || decode(value, position) !== location) {
            throw new Error(`No map list pointer at ${position.toString(16)} can reach ${location.toString(16)}`);
        }
        return value;
    };
    return {
        size: 3,
        target: 'Binary',
        read(rom, position) {
            return { target: decode(rom[position] | rom[position + 1] << 8 | rom[position + 2] << 16, position) };
        },
        write(target, position, context) {
            const value = context.pinned ? encode(target.location, position) : context.address(target.location);
            return [value & 0xFF, value >> 8 & 0xFF, value >> 16 & 0xFF];
        },
    };
}
