#pragma once

#include <cstdint>
#include <string>
#include <unordered_map>
#include <vector>

#include "maps.hpp"
#include "rom.hpp"

namespace hm {

// The palette bank 0 lives outside the ROM blocks: the game fills it at runtime.
struct GlobalBank {
    uint16_t colors[16] = {0};  // RGB555
    bool fromFile = false;
    std::string source;
};

// Parses an mGBA style .pal (RIFF PAL, 256 x RGBA). Takes the first 16 colours.
bool loadMgbaPalette(const std::string& path, GlobalBank& bank, std::string& error);

// Looks for a usable palette next to the ROM (e.g. HMCN.pal).
std::string findPaletteNear(const std::string& romPath);

enum LayerSelection : int {
    kAllLayers = -1,
    kLayer1 = 1,
    kLayer2 = 2,
    kLayer3 = 3,
};

// One resolved exit rectangle, supplied by the exit database.
struct ExitMark {
    int x0 = 0, y0 = 0, x1 = 0, y1 = 0;  // cells
    int kind = 0;                        // 0 resolved, 1 mine, 2 broken
};

struct RenderOptions {
    int onlyLayer = kAllLayers;
    bool showWalkability = false;
    bool showEvents = false;
    bool showExits = true;
    bool colourByEventId = false;
    const std::vector<ExitMark>* exitMarks = nullptr;
};

struct MapImage {
    int width = 0;   // pixels
    int height = 0;  // pixels
    std::vector<uint8_t> rgba;
};

bool renderMap(const Rom& rom, const MapEntry& entry, const MapBlocks& blocks,
               const GlobalBank& bank, const RenderOptions& options, MapImage& out,
               std::string& error);

// Decoded terrain cell.
TerrainInfo terrainAt(const Rom& rom, const MapEntry& entry, int cellX, int cellY);

// Tile inspection helpers -------------------------------------------------

struct TileInfo {
    uint32_t index = 0;
    int group = 0;
    bool flipH = false;
    bool flipV = false;
};

TileInfo decodeTile(uint16_t value);

// Fills the 16 RGB555 colours a tile uses (group 0 comes from the global bank).
void resolvePalette(const MapBlocks& blocks, const GlobalBank& bank, int group, uint16_t out[16]);

// Renders one 8x8 tile into a 8x8 RGBA buffer (256 bytes).
void renderTilePixels(const MapBlocks& blocks, const GlobalBank& bank, uint16_t value,
                      uint8_t* rgba);

// RGB555 helpers.
inline uint32_t rgb555ToRgba(uint16_t colour) {
    uint32_t r = (colour & 0x1F) << 3;
    uint32_t g = ((colour >> 5) & 0x1F) << 3;
    uint32_t b = ((colour >> 10) & 0x1F) << 3;
    return 0xFF000000u | (b << 16) | (g << 8) | r;  // little endian ABGR byte order
}

struct ScriptInfo {
    bool found = false;
    std::string error;
    uint32_t table = 0;
    int count = 0;
    std::string source;
};

// Finds the table of script pointers (each entry points at a RIFF "SCR " blob).
ScriptInfo locateScriptTable(const Rom& rom);

// Reads the RIFF/CODE/STR bytes of one script. Returns false when unavailable.
bool readScript(const Rom& rom, const ScriptInfo& info, uint16_t eventId,
                 std::vector<uint8_t>& blob, std::string& error);

}  // namespace hm
