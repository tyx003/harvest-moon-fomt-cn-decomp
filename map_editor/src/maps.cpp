#include "maps.hpp"

#include <cstdio>
#include <cstring>

#include "popuri.hpp"

namespace hm {
namespace {

// Thumb sequence of the map-table accessor: index * 0x28 + base.
//   0088  lsls r0, r1, #2
//   1840  adds r0, r0, r1
//   00C0  lsls r0, r0, #3
//   49xx  ldr  r1, [pc, #imm]
//   1840  adds r0, r0, r1
//   4770  bx   lr
constexpr uint8_t kGetterPattern[] = {0x88, 0x00, 0x40, 0x18, 0xC0, 0x00};
constexpr size_t kEntrySize = 0x28;

bool plausibleEntry(const Rom& rom, size_t offset, MapEntry& out, std::string& why) {
    if (offset + kEntrySize > rom.size()) {
        why = "record outside ROM";
        return false;
    }

    MapEntry entry;
    entry.tiles = rom.u32(offset + 0x00);
    entry.palette = rom.u32(offset + 0x04);
    entry.palette2 = rom.u32(offset + 0x08);
    entry.layer[0] = rom.u32(offset + 0x0C);
    entry.layer[1] = rom.u32(offset + 0x10);
    entry.layer[2] = rom.u32(offset + 0x14);
    entry.terrainData = rom.u32(offset + 0x18);
    entry.terrainMap = rom.u32(offset + 0x1C);
    entry.width = rom.u16(offset + 0x20);
    entry.height = rom.u16(offset + 0x22);
    entry.unk24 = rom.u8(offset + 0x24);

    if (entry.width < 8 || entry.width > 256 || entry.height < 8 || entry.height > 256) {
        why = "implausible width/height";
        return false;
    }

    int validPointers = 0;
    for (int i = 0; i < 6; ++i) {
        uint32_t ptr = entry.blockPtr(i);
        if (ptr == 0) continue;
        if (!rom.rangeOk(ptr, 4)) {
            why = "block pointer outside ROM";
            return false;
        }
        ++validPointers;
    }
    if (validPointers < 5) {
        why = "too few valid block pointers";
        return false;
    }

    // Small maps omit terrain entirely; otherwise both terrain pointers must be sane.
    bool noTerrain = entry.terrainData == 0 && entry.terrainMap == 0;
    if (!noTerrain) {
        size_t terrainBytes = static_cast<size_t>(entry.width) * entry.height;
        if (!rom.rangeOk(entry.terrainData, 4) || !rom.rangeOk(entry.terrainMap, terrainBytes)) {
            why = "terrain pointers outside ROM";
            return false;
        }
    }

    out = entry;
    return true;
}

int countEntries(const Rom& rom, uint32_t base, int limit, std::string* firstReason = nullptr) {
    if (base < kRomBase || base >= kRomBase + rom.size()) return 0;
    size_t offset = base - kRomBase;
    int count = 0;
    for (int i = 0; i < limit; ++i) {
        MapEntry entry;
        std::string why;
        if (!plausibleEntry(rom, offset + static_cast<size_t>(i) * kEntrySize, entry, why)) {
            if (firstReason && count == 0) *firstReason = why;
            break;
        }
        ++count;
    }
    return count;
}

}  // namespace

bool validateEntry(const Rom& rom, size_t offset, MapEntry& entry, std::string& why) {
    return plausibleEntry(rom, offset, entry, why);
}

MapTable mapTableAt(const Rom& rom, uint32_t address) {
    MapTable table;
    table.base = address;
    table.source = "manual";

    if (address < kRomBase || address >= kRomBase + rom.size()) {
        table.error = "address outside ROM";
        return table;
    }

    size_t offset = address - kRomBase;
    for (int i = 0; i < 512; ++i) {
        MapEntry entry;
        std::string why;
        if (!plausibleEntry(rom, offset + static_cast<size_t>(i) * kEntrySize, entry, why)) {
            break;
        }
        table.entries.push_back(entry);
    }

    if (table.entries.empty()) {
        table.error = "no valid map record at this address";
        return table;
    }
    table.found = true;
    return table;
}

MapTable locateMapTable(const Rom& rom, int minimumEntries) {
    MapTable best;
    best.found = false;

    // 1) Look for the accessor function and read its literal pool entry.
    for (size_t i = 0; i + sizeof(kGetterPattern) + 6 <= rom.size(); ++i) {
        if (std::memcmp(rom.data() + i, kGetterPattern, sizeof(kGetterPattern)) != 0) continue;
        // adds r0, r0, r1 ; bx lr
        if (rom.u16(i + 8) != 0x1840 || rom.u16(i + 10) != 0x4770) continue;
        // ldr r1, [pc, #imm] at i + 6  ->  aligned PC + imm * 4
        size_t ldr = i + 6;
        uint8_t imm = rom.data()[ldr];
        size_t pc = ldr + 4;
        size_t literalOffset = (pc & ~static_cast<size_t>(3)) + imm * 4;
        if (literalOffset + 4 > rom.size()) continue;
        uint32_t candidate = rom.u32(literalOffset);
        if (candidate < kRomBase || candidate >= kRomBase + rom.size()) continue;

        int count = countEntries(rom, candidate, 512);
        if (count < minimumEntries) continue;

        if (count > static_cast<int>(best.entries.size())) {
            best.base = candidate;
            // The scan matches at "lsls r0, r1, #2"; the function itself usually
            // starts one halfword earlier with "adds r1, r0, #0".
            best.getter = static_cast<uint32_t>(kRomBase + (i >= 2 && rom.u16(i - 2) == 0x1C01 ? i - 2 : i));
            best.source = "thumb-scan";
            best.found = true;
            best.error.clear();
            best.entries.clear();
            size_t offset = candidate - kRomBase;
            for (int i = 0; i < count; ++i) {
                MapEntry entry;
                std::string why;
                plausibleEntry(rom, offset + static_cast<size_t>(i) * kEntrySize, entry, why);
                best.entries.push_back(entry);
            }
        }
        if (best.found && best.entries.size() >= 60) break;  // good enough, stop early
    }

    if (best.found) return best;

    // 2) Fallback: scan the ROM for a run of plausible records. Slower but works
    //    when the accessor has been relocated or inlined by the compiler.
    for (size_t offset = 0; offset + kEntrySize * static_cast<size_t>(minimumEntries) <= rom.size();
         offset += 4) {
        if (countEntries(rom, static_cast<uint32_t>(kRomBase + offset), minimumEntries) <
            minimumEntries) {
            continue;
        }
        MapTable table = mapTableAt(rom, static_cast<uint32_t>(kRomBase + offset));
        table.source = "table-scan";
        return table;
    }

    best.error = "map table not found; enter its address manually";
    return best;
}

MapBlocks decompressMap(const Rom& rom, const MapEntry& entry) {
    MapBlocks blocks;
    if (entry.tiles == 0) {
        blocks.error = "entry has no tile block";
        return blocks;
    }

    for (int i = 0; i < 6; ++i) {
        uint32_t ptr = entry.blockPtr(i);
        static const char* kNames[6] = {"tiles", "palette", "palette2", "layer1", "layer2", "layer3"};
        if (ptr == 0) {
            blocks.error = std::string(kNames[i]) + " pointer is null";
            continue;
        }
        if (!rom.rangeOk(ptr, 4)) {
            blocks.error = std::string(kNames[i]) + " pointer outside ROM";
            continue;
        }
        popuri::Result result = popuri::unpack(rom.data(), rom.size(), ptr - kRomBase);
        if (!result.ok) {
            blocks.error = std::string(kNames[i]) + ": " + result.error;
            continue;
        }
        blocks.block[i] = std::move(result.data);
        blocks.ok[i] = true;
    }
    return blocks;
}

}  // namespace hm
