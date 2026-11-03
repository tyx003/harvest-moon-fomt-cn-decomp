#include "sprite.hpp"

#include <algorithm>
#include <cstdio>
#include <cstring>

namespace hm {
namespace {

constexpr uint32_t kPoolSizes[7] = {4, 16, 8, 32, 32, 8, 4};
// sanity bounds so a random word cannot pass as a header
constexpr uint32_t kLimits[7] = {5000, 8000, 20000, 60000, 4000, 100, 20000};

const int kSizeW[3][4] = {{8, 16, 32, 64}, {16, 32, 32, 64}, {8, 8, 16, 32}};
const int kSizeH[3][4] = {{8, 16, 32, 64}, {8, 8, 16, 32}, {16, 32, 32, 64}};

struct SpriteNameEntry {
    uint32_t anims, frames, oam, tiles, pals;
    const char* name;
    uint32_t cnAddress;
};

#include "data_sprite_names.inc"

struct Signature {
    uint32_t anims, frames, oam, tiles, pals;
};

const Signature kBigBanks[3] = {
    {184, 184, 1037, 11586, 52},   // portraits
    {493, 500, 101, 1624, 342},    // item icons
    {2551, 3009, 4795, 24398, 162},// character animations
};

bool matches(const Signature& sig, const SpriteDef& def) {
    return sig.anims == def.counts[0] && sig.frames == def.counts[1] && sig.oam == def.counts[2] &&
           sig.tiles == def.counts[3] && sig.pals == def.counts[4];
}

}  // namespace

bool parseSpriteDef(const Rom& rom, uint32_t address, SpriteDef& def) {
    def = SpriteDef{};
    if (address < kRomBase || address + 28 > kRomBase + rom.size()) return false;
    size_t offset = address - kRomBase;
    for (int i = 0; i < 7; ++i) {
        uint32_t count = rom.u32(offset);
        def.counts[i] = count;
        if (count > kLimits[i]) return false;
        offset += 4;
        def.pools[i] = static_cast<uint32_t>(kRomBase + offset);
        offset += static_cast<size_t>(count) * kPoolSizes[i];
        if (offset > rom.size()) return false;
    }
    def.address = address;
    def.end = static_cast<uint32_t>(kRomBase + offset);
    return true;
}

bool spriteDefPlausible(const Rom& rom, const SpriteDef& def) {
    if (def.counts[0] == 0 || def.counts[1] == 0) return false;
    // A definition without OAM entries or tiles cannot draw anything; the empty
    // placeholders mentioned in the spec land here.
    if (def.counts[2] == 0 || def.counts[3] == 0) return false;
    if (def.end > kRomBase + rom.size()) return false;
    // Sample animations: start + length must stay inside the instruction pool.
    int animStep = std::max<int>(1, def.animCount() / 16);
    for (int i = 0; i < def.animCount(); i += animStep) {
        size_t offset = def.pools[0] - kRomBase + static_cast<size_t>(i) * 4;
        uint32_t length = rom.u16(offset);
        uint32_t start = rom.u16(offset + 2);
        if (static_cast<uint64_t>(start) + length > def.counts[6]) return false;
    }
    // Sample frames: every sub-range must stay inside its pool.
    int frameStep = std::max<int>(1, def.frameCount() / 32);
    for (int i = 0; i < def.frameCount(); i += frameStep) {
        size_t offset = def.pools[1] - kRomBase + static_cast<size_t>(i) * 16;
        uint32_t oamLen = rom.u16(offset);
        uint32_t oamStart = rom.u16(offset + 2);
        uint32_t tileLen = rom.u16(offset + 4);
        uint32_t tileStart = rom.u16(offset + 6);
        uint32_t colLen = rom.u16(offset + 8);
        uint32_t colStart = rom.u16(offset + 10);
        if (oamStart + oamLen > def.counts[2]) return false;
        if (tileStart + tileLen > def.counts[3]) return false;
        if (colStart + colLen > def.counts[4]) return false;
    }
    return true;
}

bool readFrameInfo(const Rom& rom, const SpriteDef& def, int frameIndex, SpriteFrameInfo& info) {
    if (frameIndex < 0 || frameIndex >= def.frameCount()) return false;
    size_t offset = def.pools[1] - kRomBase + static_cast<size_t>(frameIndex) * 16;
    if (offset + 16 > rom.size()) return false;
    info.oamLen = rom.u16(offset);
    info.oamStart = rom.u16(offset + 2);
    info.tileLen = rom.u16(offset + 4);
    info.tileStart = rom.u16(offset + 6);
    info.colLen = rom.u16(offset + 8);
    info.colStart = rom.u16(offset + 10);
    info.affLen = rom.u16(offset + 12);
    info.affStart = rom.u16(offset + 14);
    return true;
}

SpriteAnimation readAnimation(const Rom& rom, const SpriteDef& def, int animIndex) {
    SpriteAnimation anim;
    if (animIndex < 0 || animIndex >= def.animCount()) return anim;
    size_t offset = def.pools[0] - kRomBase + static_cast<size_t>(animIndex) * 4;
    anim.length = rom.u16(offset);
    anim.start = rom.u16(offset + 2);
    if (static_cast<uint32_t>(anim.start) + anim.length > def.counts[6]) {
        return anim;
    }
    anim.frames.reserve(anim.length);
    anim.times.reserve(anim.length);
    for (int i = 0; i < anim.length; ++i) {
        size_t entry = def.pools[6] - kRomBase + static_cast<size_t>(anim.start + i) * 4;
        anim.frames.push_back(rom.u16(entry));
        anim.times.push_back(rom.u16(entry + 2));
    }
    anim.ok = true;
    return anim;
}

namespace {

struct Piece {
    int x, y, w, h;
    uint32_t tile;
    uint32_t palette;
    bool flipH, flipV;
};

RenderedSprite renderInternal(const Rom& rom, const SpriteDef& def, int frameIndex, bool anchored,
                              int canvasOriginX, int canvasOriginY, int canvasWidth,
                              int canvasHeight) {
    RenderedSprite out;
    SpriteFrameInfo frame;
    if (!readFrameInfo(rom, def, frameIndex, frame)) {
        out.error = "frame index out of range";
        return out;
    }

    std::vector<Piece> pieces;
    int x0 = 1 << 30, y0 = 1 << 30, x1 = -(1 << 30), y1 = -(1 << 30);
    for (int i = 0; i < frame.oamLen; ++i) {
        size_t offset = def.pools[2] - kRomBase + static_cast<size_t>(frame.oamStart + i) * 8;
        if (offset + 8 > rom.size()) break;
        uint16_t attr0 = rom.u16(offset);
        uint16_t attr1 = rom.u16(offset + 2);
        uint16_t attr2 = rom.u16(offset + 4);
        if (((attr0 >> 10) & 3) == 2) continue;  // hidden
        int shape = (attr0 >> 14) & 3;
        int size = (attr1 >> 14) & 3;
        if (shape > 2) continue;
        Piece piece;
        piece.w = kSizeW[shape][size];
        piece.h = kSizeH[shape][size];
        piece.x = attr1 & 0x1FF;
        if (piece.x >= 256) piece.x -= 512;
        piece.y = attr0 & 0xFF;
        if (piece.y >= 128) piece.y -= 256;
        piece.tile = frame.tileStart + (attr2 & 0x3FF);
        piece.palette = frame.colStart + ((attr2 >> 12) & 0xF);
        piece.flipH = ((attr1 >> 12) & 1) != 0;
        piece.flipV = ((attr1 >> 13) & 1) != 0;
        pieces.push_back(piece);
        x0 = std::min(x0, piece.x);
        y0 = std::min(y0, piece.y);
        x1 = std::max(x1, piece.x + piece.w);
        y1 = std::max(y1, piece.y + piece.h);
    }
    if (pieces.empty()) {
        out.error = "frame has no visible pieces";
        return out;
    }

    int width = x1 - x0;
    int height = y1 - y0;
    int originX = x0;
    int originY = y0;
    if (anchored) {
        width = canvasWidth;
        height = canvasHeight;
        originX = canvasOriginX;
        originY = canvasOriginY;
    }
    if (width <= 0 || height <= 0 || width > 4096 || height > 4096) {
        out.error = "implausible frame size";
        return out;
    }

    out.width = width;
    out.height = height;
    out.originX = x0;
    out.originY = y0;
    out.rgba.assign(static_cast<size_t>(width) * height * 4, 0);

    uint8_t palette[16][4];
    for (const Piece& piece : pieces) {
        if (piece.palette >= def.counts[4]) continue;
        size_t palOffset = def.pools[4] - kRomBase + static_cast<size_t>(piece.palette) * 32;
        if (palOffset + 32 > rom.size()) continue;
        for (int i = 0; i < 16; ++i) {
            uint16_t colour = rom.u16(palOffset + i * 2);
            uint32_t r = colour & 0x1F;
            uint32_t g = (colour >> 5) & 0x1F;
            uint32_t b = (colour >> 10) & 0x1F;
            palette[i][0] = static_cast<uint8_t>((r << 3) | (r >> 2));
            palette[i][1] = static_cast<uint8_t>((g << 3) | (g >> 2));
            palette[i][2] = static_cast<uint8_t>((b << 3) | (b >> 2));
            palette[i][3] = 255;
        }

        int tilesPerRow = (piece.w + 7) / 8;
        int tilesPerColumn = (piece.h + 7) / 8;
        for (int ty = 0; ty < tilesPerColumn; ++ty) {
            for (int tx = 0; tx < tilesPerRow; ++tx) {
                // GBA OAM flips the whole OBJ: the tile grid itself is mirrored,
                // not just the pixels inside each tile.
                int sourceX = piece.flipH ? (tilesPerRow - 1 - tx) : tx;
                int sourceY = piece.flipV ? (tilesPerColumn - 1 - ty) : ty;
                uint32_t tileIndex =
                    piece.tile + static_cast<uint32_t>(sourceY * tilesPerRow + sourceX);
                if (tileIndex >= def.counts[3]) continue;
                size_t tileOffset = def.pools[3] - kRomBase + static_cast<size_t>(tileIndex) * 32;
                if (tileOffset + 32 > rom.size()) continue;
                for (int y = 0; y < 8; ++y) {
                    for (int x = 0; x < 8; ++x) {
                        int sx = piece.flipH ? 7 - x : x;
                        int sy = piece.flipV ? 7 - y : y;
                        uint8_t packed = rom.u8(tileOffset + static_cast<size_t>(sy) * 4 + sx / 2);
                        int value = (sx & 1) ? (packed >> 4) : (packed & 0xF);
                        if (value == 0) continue;
                        int px = piece.x - originX + tx * 8 + x;
                        int py = piece.y - originY + ty * 8 + y;
                        if (px < 0 || py < 0 || px >= width || py >= height) continue;
                        uint8_t* pixel = out.rgba.data() + (static_cast<size_t>(py) * width + px) * 4;
                        pixel[0] = palette[value][0];
                        pixel[1] = palette[value][1];
                        pixel[2] = palette[value][2];
                        pixel[3] = 255;
                    }
                }
            }
        }
    }
    out.ok = true;
    return out;
}

}  // namespace

RenderedSprite renderSpriteFrame(const Rom& rom, const SpriteDef& def, int frameIndex) {
    return renderInternal(rom, def, frameIndex, false, 0, 0, 0, 0);
}

bool spriteFrameBounds(const Rom& rom, const SpriteDef& def, int frameIndex, int& x0, int& y0,
                       int& x1, int& y1) {
    SpriteFrameInfo frame;
    if (!readFrameInfo(rom, def, frameIndex, frame)) return false;
    x0 = y0 = 1 << 30;
    x1 = y1 = -(1 << 30);
    for (int i = 0; i < frame.oamLen; ++i) {
        size_t offset = def.pools[2] - kRomBase + static_cast<size_t>(frame.oamStart + i) * 8;
        if (offset + 8 > rom.size()) break;
        uint16_t attr0 = rom.u16(offset);
        uint16_t attr1 = rom.u16(offset + 2);
        if (((attr0 >> 10) & 3) == 2) continue;
        int shape = (attr0 >> 14) & 3;
        int size = (attr1 >> 14) & 3;
        if (shape > 2) continue;
        int px = attr1 & 0x1FF;
        if (px >= 256) px -= 512;
        int py = attr0 & 0xFF;
        if (py >= 128) py -= 256;
        x0 = std::min(x0, px);
        y0 = std::min(y0, py);
        x1 = std::max(x1, px + kSizeW[shape][size]);
        y1 = std::max(y1, py + kSizeH[shape][size]);
    }
    return x1 > x0 && y1 > y0;
}

RenderedSprite renderSpriteFrameAnchored(const Rom& rom, const SpriteDef& def, int frameIndex,
                                         int originX, int originY, int width, int height) {
    return renderInternal(rom, def, frameIndex, true, originX, originY, width, height);
}

const char* spriteCategoryName(int category) {
    switch (category) {
        case kSpritePortraits: return "立绘";
        case kSpriteItems: return "物品";
        case kSpriteCharacters: return "角色";
        default: return "小组件";
    }
}

std::vector<SpriteBank> detectSpriteBanks(const Rom& rom) {
    std::vector<SpriteBank> banks;
    // 1) the three big banks, located by their pool signature
    for (int category = 0; category < 3; ++category) {
        for (uint32_t offset = 0; offset + 64 < rom.size(); offset += 4) {
            uint32_t address = static_cast<uint32_t>(kRomBase + offset);
            SpriteDef def;
            if (!parseSpriteDef(rom, address, def)) continue;
            if (!matches(kBigBanks[category], def)) continue;
            if (!spriteDefPlausible(rom, def)) continue;
            SpriteBank bank;
            bank.def = def;
            bank.category = category;
            bank.name = spriteCategoryName(category);
            banks.push_back(bank);
            break;
        }
    }
    // 2) every other plausible definition becomes a widget; skip candidates that
    //    fall inside an already accepted definition (nested false positives)
    uint32_t coveredUntil = 0;
    for (uint32_t offset = 0; offset + 64 < rom.size(); offset += 4) {
        uint32_t address = static_cast<uint32_t>(kRomBase + offset);
        if (address < coveredUntil) continue;
        SpriteDef def;
        if (!parseSpriteDef(rom, address, def)) continue;
        if (!spriteDefPlausible(rom, def)) continue;
        coveredUntil = def.end;
        bool isBig = false;
        for (const SpriteBank& bank : banks) {
            if (bank.def.address == address) isBig = true;
        }
        if (isBig) continue;
        SpriteBank bank;
        bank.def = def;
        bank.category = kSpriteWidgets;
        const char* name = nullptr;
        for (const SpriteNameEntry& entry : kSpriteNames) {
            if (entry.anims == def.counts[0] && entry.frames == def.counts[1] &&
                entry.oam == def.counts[2] && entry.tiles == def.counts[3] &&
                entry.pals == def.counts[4]) {
                name = entry.name;
                break;
            }
        }
        char buffer[64];
        if (name) {
            bank.name = name;
        } else {
            std::snprintf(buffer, sizeof(buffer), "sprite @0x%08X", address);
            bank.name = buffer;
        }
        banks.push_back(bank);
    }
    return banks;
}

}  // namespace hm
