#include "pieces.hpp"

#include <cstdio>
#include <cstring>

#include "render.hpp"

namespace hm {
namespace {

int gLayoutMode = 0;

constexpr uint32_t kMaxDimension = 64;
constexpr int kMaxBlocks = 4;

}  // namespace

PieceTable locatePieces(const Rom& rom, const MapTable& maps) {
    PieceTable table;
    if (!maps.found || maps.entries.empty()) {
        table.error = "map table missing";
        return table;
    }
    // Fixed 0x18 records: [size][block0][block1][block2 or 0][maskA][maskB]
    table.base = maps.base + static_cast<uint32_t>(maps.entries.size() * 0x28);
    const size_t base = table.base - kRomBase;
    for (size_t index = 0; index < 256; ++index) {
        const size_t at = base + index * 0x18;
        if (at + 0x18 > rom.size()) break;

        MapPiece piece;
        piece.address = static_cast<uint32_t>(kRomBase + at);
        piece.recordSize = 0x18;
        const uint32_t size = rom.u32(at);
        piece.width = static_cast<uint16_t>(size & 0xFF);
        piece.height = static_cast<uint16_t>((size >> 8) & 0xFF);
        if (piece.width == 0 || piece.height == 0 || piece.width > kMaxDimension ||
            piece.height > kMaxDimension) {
            break;
        }
        const size_t tiles = static_cast<size_t>(piece.width) * piece.height;
        for (int slot = 0; slot < 3; ++slot) {
            const uint32_t pointer = rom.u32(at + 4 + slot * 4);
            if (pointer == 0) continue;  // absent block
            if (!rom.rangeOk(pointer, tiles * 2)) {
                piece.blocks.clear();
                break;
            }
            piece.blocks.push_back(pointer);
        }
        piece.mask[0] = rom.u32(at + 0x10);
        piece.mask[1] = rom.u32(at + 0x14);
        // a record may legitimately have no tile blocks (mask-only decoration)
        if (piece.blocks.empty() && piece.mask[0] == 0 && piece.mask[1] == 0) break;
        table.entries.push_back(piece);
    }
    table.found = !table.entries.empty();
    if (!table.found) table.error = "no pieces found after the map table";
    return table;
}

std::vector<uint16_t> readPieceBlock(const Rom& rom, const MapPiece& piece, int block) {
    std::vector<uint16_t> out;
    if (block < 0 || block >= static_cast<int>(piece.blocks.size())) return out;
    const uint32_t address = piece.blocks[static_cast<size_t>(block)];
    const size_t tiles = static_cast<size_t>(piece.width) * piece.height;
    if (address == 0 || !rom.rangeOk(address, tiles * 2)) return out;
    const size_t offset = address - kRomBase;
    out.resize(tiles);
    for (size_t i = 0; i < tiles; ++i) out[i] = rom.u16(offset + i * 2);
    return out;
}

bool writePieceCell(Rom& rom, const MapPiece& piece, int block, int x, int row, uint16_t value) {
    if (block < 0 || block >= static_cast<int>(piece.blocks.size())) return false;
    if (x < 0 || row < 0 || x >= piece.width || row >= piece.height) return false;
    const uint32_t address = piece.blocks[static_cast<size_t>(block)];
    if (address == 0) return false;
    const size_t index = static_cast<size_t>(row) * piece.width + x;
    if (!rom.rangeOk(address, index * 2 + 2)) return false;
    uint8_t* bytes = rom.mutableData();
    const size_t offset = address - kRomBase + index * 2;
    bytes[offset] = static_cast<uint8_t>(value & 0xFF);
    bytes[offset + 1] = static_cast<uint8_t>((value >> 8) & 0xFF);
    return true;
}

bool renderPiece(const Rom& rom, const MapPiece& piece, const MapBlocks& tilesFrom,
                 const GlobalBank& bank, MapImage& out, std::string& error) {
    if (!tilesFrom.has(0)) {
        error = "tileset block missing";
        return false;
    }
    if (piece.blocks.empty()) {
        error = "piece has no blocks";
        return false;
    }
    const int width = piece.width * 8;
    const int rows = static_cast<int>(piece.totalRows());
    const int height = rows * 8;
    out.width = width;
    out.height = height;
    out.rgba.assign(static_cast<size_t>(width) * height * 4, 0);

    const std::vector<uint8_t>& tiles = tilesFrom.block[0];
    uint16_t colours[16] = {0};
    for (size_t block = 0; block < piece.blocks.size(); ++block) {
        const uint32_t address = piece.blocks[block];
        if (address == 0) continue;
        const size_t tilesNeeded = static_cast<size_t>(piece.width) * piece.height;
        if (!rom.rangeOk(address, tilesNeeded * 2)) continue;
        const size_t base = address - kRomBase;
        for (int row = 0; row < piece.height; ++row) {
            for (int cx = 0; cx < piece.width; ++cx) {
                size_t source = static_cast<size_t>(row) * piece.width + cx;
                if (gLayoutMode == 2) {  // column major
                    source = static_cast<size_t>(cx) * piece.height + row;
                }
                const uint16_t value = rom.u16(base + source * 2);
                const TileInfo info = decodeTile(value);
                if (info.index == 0 && info.group == 0) continue;
                const size_t tileBase = static_cast<size_t>(info.index) * 32;
                if (tileBase + 32 > tiles.size()) continue;
                resolvePalette(tilesFrom, bank, info.group, colours);
                for (int y = 0; y < 8; ++y) {
                    const int sy = info.flipV ? 7 - y : y;
                    for (int x = 0; x < 8; ++x) {
                        const int sx = info.flipH ? 7 - x : x;
                        const uint8_t packed = tiles[tileBase + static_cast<size_t>(sy) * 4 + sx / 2];
                        const uint8_t nibble = (sx & 1) ? (packed >> 4) : (packed & 0xF);
                        if (nibble == 0) continue;  // transparent
                        const uint32_t colour = rgb555ToRgba(colours[nibble]);
                        const int px = cx * 8 + x;
                        // blocks stack bottom-up: block 0 sits at the bottom
                        int slot = static_cast<int>(block);
                        if (gLayoutMode != 1) {
                            slot = static_cast<int>(piece.blocks.size()) - 1 - slot;
                        }
                        int stackRow = slot * piece.height + row;
                        if (gLayoutMode == 3) stackRow = row * static_cast<int>(piece.blocks.size()) + slot;
                        const int py = stackRow * 8 + y;
                        uint8_t* pixel = out.rgba.data() + (static_cast<size_t>(py) * width + px) * 4;
                        pixel[0] = static_cast<uint8_t>(colour & 0xFF);
                        pixel[1] = static_cast<uint8_t>((colour >> 8) & 0xFF);
                        pixel[2] = static_cast<uint8_t>((colour >> 16) & 0xFF);
                        pixel[3] = 0xFF;
                    }
                }
            }
        }
    }
    return true;
}

void setPieceLayoutMode(int mode) { gLayoutMode = mode; }
int pieceLayoutMode() { return gLayoutMode; }

}  // namespace hm
