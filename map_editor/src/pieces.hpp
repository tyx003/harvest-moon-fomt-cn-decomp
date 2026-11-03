#pragma once

#include <cstdint>
#include <string>
#include <vector>

#include "maps.hpp"
#include "render.hpp"
#include "rom.hpp"

namespace hm {

// A "piece" is a vertical strip of a layer: `width` tiles wide, `height` tiles
// tall per block, with a NULL-terminated list of blocks that the game blits one
// below another (see the routine at 0x080A560F).
// Record layout: word0 = (height << 8) | width, block pointers, a zero
// terminator, then two mask pointers.
struct MapPiece {
    uint16_t width = 0;
    uint16_t height = 0;
    std::vector<uint32_t> blocks;
    uint32_t mask[2] = {0, 0};
    uint32_t address = 0;
    size_t recordSize = 0;

    size_t totalRows() const { return static_cast<size_t>(height) * blocks.size(); }
};

struct PieceTable {
    bool found = false;
    std::string error;
    uint32_t base = 0;
    std::vector<MapPiece> entries;
};

// Locates the piece table right after the map table (validation based).
PieceTable locatePieces(const Rom& rom, const MapTable& maps);

// Reads one block of a piece (empty when the pointer is zero).
std::vector<uint16_t> readPieceBlock(const Rom& rom, const MapPiece& piece, int block);

// Writes one tile of a piece block back into the ROM in place (fixed size).
bool writePieceCell(Rom& rom, const MapPiece& piece, int block, int x, int row, uint16_t value);

// How the block data is laid out. 0 = row major, bottom-up stacking (default);
// 1 = column major; 2 = blocks swapped; 3 = rows interleaved between blocks.
void setPieceLayoutMode(int mode);
int pieceLayoutMode();

// Renders a piece (all blocks stacked) using the tileset/palettes of `tilesFrom`.
bool renderPiece(const Rom& rom, const MapPiece& piece, const MapBlocks& tilesFrom,
                 const GlobalBank& bank, MapImage& out, std::string& error);

}  // namespace hm
