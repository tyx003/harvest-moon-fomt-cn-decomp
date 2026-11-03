#pragma once

#include <cstdint>
#include <string>
#include <vector>

#include "rom.hpp"

namespace hm {

// 0x28-byte record in the map table.
struct MapEntry {
    uint32_t tiles = 0;
    uint32_t palette = 0;
    uint32_t palette2 = 0;
    uint32_t layer[3] = {0, 0, 0};
    uint32_t terrainData = 0;
    uint32_t terrainMap = 0;
    uint16_t width = 0;
    uint16_t height = 0;
    uint8_t unk24 = 0;

    uint32_t blockPtr(int index) const {
        switch (index) {
            case 0: return tiles;
            case 1: return palette;
            case 2: return palette2;
            case 3: return layer[0];
            case 4: return layer[1];
            default: return layer[2];
        }
    }
};

struct MapTable {
    bool found = false;
    std::string error;
    uint32_t base = 0;
    uint32_t getter = 0;  // address of the detected accessor, 0 when not found
    std::string source;   // "thumb-scan", "table-scan", "manual"
    std::vector<MapEntry> entries;
};

// Tries to locate the map table without any hardcoded address.
MapTable locateMapTable(const Rom& rom, int minimumEntries = 40);

// Same validation, but for a user supplied address.
MapTable mapTableAt(const Rom& rom, uint32_t address);

// Checks one 0x28-byte record; returns why it was rejected when invalid.
bool validateEntry(const Rom& rom, size_t offset, MapEntry& entry, std::string& why);

struct MapBlocks {
    std::vector<uint8_t> block[6];
    bool ok[6] = {false, false, false, false, false, false};
    std::string error;

    bool has(int index) const { return ok[index]; }
};

// Decompresses the six blocks of one entry.
MapBlocks decompressMap(const Rom& rom, const MapEntry& entry);

// Terrain helpers.
struct TerrainInfo {
    uint8_t index = 0;
    uint32_t attribute = 0;
    bool walkable = false;
    uint16_t eventId = 0;
    uint16_t low16 = 0;
    bool hasEvent = false;
    bool edgeExit = false;
};

}  // namespace hm
