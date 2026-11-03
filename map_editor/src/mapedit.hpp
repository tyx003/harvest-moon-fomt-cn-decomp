#pragma once

#include <cstdint>
#include <string>
#include <vector>

#include "maps.hpp"
#include "rom.hpp"

namespace hm {

// Writes `data` (one decompressed block of `mapId`) into the ROM as a new popuri
// stream and repoints the map table at it. The block may change size; the old
// bytes are simply left unused.
bool saveMapBlock(Rom& rom, const MapTable& table, size_t mapId, int blockIndex,
                  const std::vector<uint8_t>& data, uint32_t& newAddress, std::string& error);

// Writes one whole terrain-table entry (flags | eventId << 16) in place.
bool writeTerrainEntry(Rom& rom, const MapEntry& entry, int index, uint32_t raw);

// Writes one terrain-map byte (the per-cell terrain index) in place.
bool writeTerrainIndex(Rom& rom, const MapEntry& entry, int x, int y, uint8_t index);

// Writes one tile value (layer 1..3) into the decompressed block.
bool writeMapCell(MapBlocks& blocks, const MapEntry& entry, int layer, int x, int y,
                  uint16_t value);

}  // namespace hm
