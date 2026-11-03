#pragma once

#include <cstdint>
#include <string>
#include <vector>

#include "rom.hpp"

namespace hm {

// Every sprite (portrait, item icon, character, UI widget, effect) uses the same
// container: 7 counts, each followed by its pool.
struct SpriteDef {
    uint32_t address = 0;
    // anims, frames, oam, tiles, palettes, affines, instructions
    uint32_t counts[7] = {0, 0, 0, 0, 0, 0, 0};
    // consecutive pools: anim table, frame table, oam, tiles, palettes, affine, ins
    uint32_t pools[7] = {0, 0, 0, 0, 0, 0, 0};
    uint32_t end = 0;

    int animCount() const { return static_cast<int>(counts[0]); }
    int frameCount() const { return static_cast<int>(counts[1]); }
    int paletteCount() const { return static_cast<int>(counts[4]); }
};

bool parseSpriteDef(const Rom& rom, uint32_t address, SpriteDef& def);
bool spriteDefPlausible(const Rom& rom, const SpriteDef& def);

struct SpriteFrameInfo {
    uint16_t oamLen = 0, oamStart = 0;
    uint16_t tileLen = 0, tileStart = 0;
    uint16_t colLen = 0, colStart = 0;
    uint16_t affLen = 0, affStart = 0;
};

bool readFrameInfo(const Rom& rom, const SpriteDef& def, int frameIndex, SpriteFrameInfo& info);

struct RenderedSprite {
    bool ok = false;
    std::string error;
    int width = 0;
    int height = 0;
    int originX = 0;  // bounding box top-left in sprite space
    int originY = 0;
    std::vector<uint8_t> rgba;
};

RenderedSprite renderSpriteFrame(const Rom& rom, const SpriteDef& def, int frameIndex);

// Renders into a fixed canvas so animation frames do not jump around.
// Bounding box of one frame in sprite space (no tile decoding).
bool spriteFrameBounds(const Rom& rom, const SpriteDef& def, int frameIndex, int& x0, int& y0,
                       int& x1, int& y1);

RenderedSprite renderSpriteFrameAnchored(const Rom& rom, const SpriteDef& def, int frameIndex,
                                         int originX, int originY, int width, int height);

struct SpriteAnimation {
    bool ok = false;
    uint16_t length = 0;
    uint16_t start = 0;
    std::vector<uint16_t> frames;
    std::vector<uint16_t> times;
};

SpriteAnimation readAnimation(const Rom& rom, const SpriteDef& def, int animIndex);

enum SpriteCategory {
    kSpritePortraits = 0,
    kSpriteItems = 1,
    kSpriteCharacters = 2,
    kSpriteWidgets = 3,
    kSpriteCategoryCount = 4,
};

struct SpriteBank {
    SpriteDef def;
    std::string name;
    int category = kSpriteWidgets;
};

const char* spriteCategoryName(int category);

// Scans the ROM for sprite definitions and names the known ones by their pool
// sizes (works on both the CN and the US build).
std::vector<SpriteBank> detectSpriteBanks(const Rom& rom);

}  // namespace hm
