#include <cstdio>
#include <cstring>
#include <map>
#include <string>
#include <vector>

#include "mapedit.hpp"
#include "maps.hpp"
#include "popuri.hpp"
#include "rom.hpp"
#include "util.hpp"

namespace hm {

// A map block is referenced by a 32-bit pointer in the map table, so an edited
// block can be written somewhere else in the ROM and repointed. The old bytes are
// left behind unused (harmless), which keeps this operation size-agnostic.

namespace {

constexpr size_t kEntrySize = 0x28;
constexpr size_t kPointerOffset[6] = {0x00, 0x04, 0x08, 0x0C, 0x10, 0x14};

// Finds `size` bytes of 0xFF, 4-aligned, that do not overlap the map table.
bool findFreeSpace(const Rom& rom, size_t size, uint32_t tableBase, size_t tableBytes,
                   size_t& offset) {
    const uint8_t* data = rom.data();
    const size_t total = rom.size();
    const size_t tableOffset = tableBase - kRomBase;
    size_t run = 0;
    size_t runStart = 0;
    for (size_t i = 0; i < total; ++i) {
        if (data[i] == 0xFF) {
            if (run == 0) runStart = i;
            ++run;
            if (run >= size) {
                size_t start = runStart;
                if (start % 4 != 0) start += 4 - (start % 4);
                if (start + size > total) {
                    run = 0;
                    continue;
                }
                if (start + size > tableOffset && start < tableOffset + tableBytes) {
                    run = 0;
                    continue;
                }
                offset = start;
                return true;
            }
        } else {
            run = 0;
        }
    }
    return false;
}

}  // namespace

bool saveMapBlock(Rom& rom, const MapTable& table, size_t mapId, int blockIndex,
                  const std::vector<uint8_t>& data, uint32_t& newAddress, std::string& error) {
    if (mapId >= table.entries.size()) {
        error = "map id out of range";
        return false;
    }
    if (blockIndex < 0 || blockIndex > 5) {
        error = "block index out of range";
        return false;
    }
    popuri::Result packed = popuri::pack(data);
    if (!packed.ok) {
        error = "pack failed: " + packed.error;
        return false;
    }

    // Reuse the block's current bytes when the new stream fits: repeated saves must
    // not leak ROM space by relocating every time.
    const uint32_t oldAddress = table.entries[mapId].blockPtr(blockIndex);
    size_t offset = 0;
    bool inPlace = false;
    if (oldAddress != 0 && rom.rangeOk(oldAddress, 4)) {
        popuri::Result previous = popuri::unpack(rom.data(), rom.size(), oldAddress - kRomBase);
        if (previous.ok && previous.packedSize >= packed.data.size()) {
            offset = oldAddress - kRomBase;
            inPlace = true;
        }
    }
    const size_t tableBytes = table.entries.size() * kEntrySize;
    if (!inPlace && !findFreeSpace(rom, packed.data.size(), table.base, tableBytes, offset)) {
        error = "no free space for the edited block (" + std::to_string(packed.data.size()) +
                " bytes); reuse failed and ROM is full";
        return false;
    }

    uint8_t* bytes = rom.mutableData();
    std::memcpy(bytes + offset, packed.data.data(), packed.data.size());

    const uint32_t address = kRomBase + static_cast<uint32_t>(offset);
    const size_t pointerOffset =
        (table.base - kRomBase) + mapId * kEntrySize + kPointerOffset[blockIndex];
    bytes[pointerOffset + 0] = static_cast<uint8_t>(address & 0xFF);
    bytes[pointerOffset + 1] = static_cast<uint8_t>((address >> 8) & 0xFF);
    bytes[pointerOffset + 2] = static_cast<uint8_t>((address >> 16) & 0xFF);
    bytes[pointerOffset + 3] = static_cast<uint8_t>((address >> 24) & 0xFF);
    newAddress = address;
    return true;
}

bool writeTerrainEntry(Rom& rom, const MapEntry& entry, int index, uint32_t raw) {
    if (entry.terrainData == 0 || index < 0 || index > 255) return false;
    const uint32_t address = entry.terrainData + static_cast<uint32_t>(index) * 4;
    if (!rom.rangeOk(address, 4)) return false;
    uint8_t* bytes = rom.mutableData();
    const size_t at = address - kRomBase;
    for (int i = 0; i < 4; ++i) {
        bytes[at + static_cast<size_t>(i)] = static_cast<uint8_t>((raw >> (8 * i)) & 0xFF);
    }
    return true;
}

bool writeTerrainIndex(Rom& rom, const MapEntry& entry, int x, int y, uint8_t index) {
    if (entry.terrainMap == 0) return false;
    if (x < 0 || y < 0 || x >= entry.width || y >= entry.height) return false;
    const size_t cell = static_cast<size_t>(y) * entry.width + x;
    if (!rom.rangeOk(entry.terrainMap, cell + 1)) return false;
    rom.mutableData()[entry.terrainMap - kRomBase + cell] = index;
    return true;
}

bool writeMapCell(MapBlocks& blocks, const MapEntry& entry, int layer, int x, int y,
                  uint16_t value) {
    if (layer < 1 || layer > 3) return false;
    const int blockIndex = 2 + layer;
    if (!blocks.has(blockIndex)) return false;
    if (x < 0 || y < 0 || x >= entry.width || y >= entry.height) return false;
    std::vector<uint8_t>& block = blocks.block[blockIndex];
    const size_t index = static_cast<size_t>(y) * entry.width + x;
    if ((index + 1) * 2 > block.size()) return false;
    block[index * 2] = static_cast<uint8_t>(value & 0xFF);
    block[index * 2 + 1] = static_cast<uint8_t>((value >> 8) & 0xFF);
    return true;
}

}  // namespace hm
