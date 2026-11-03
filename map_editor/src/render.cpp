#include "render.hpp"

#include <algorithm>
#include <cstdio>
#include <cstring>
#include <filesystem>
#include <unordered_set>

#include "util.hpp"

namespace hm {
namespace {

constexpr uint16_t kEmptyTile = 0x03FF;
constexpr size_t kTileBytes = 32;

struct Rgba {
    uint8_t r, g, b, a;
};

Rgba colourOf(uint16_t rgb555) {
    Rgba c;
    c.r = static_cast<uint8_t>((rgb555 & 0x1F) << 3);
    c.g = static_cast<uint8_t>(((rgb555 >> 5) & 0x1F) << 3);
    c.b = static_cast<uint8_t>(((rgb555 >> 10) & 0x1F) << 3);
    c.a = 255;
    return c;
}

void blend(Rgba& dst, Rgba src, float alpha) {
    auto mix = [alpha](uint8_t a, uint8_t b) {
        return static_cast<uint8_t>(a * (1.0f - alpha) + b * alpha);
    };
    dst.r = mix(dst.r, src.r);
    dst.g = mix(dst.g, src.g);
    dst.b = mix(dst.b, src.b);
    dst.a = 255;
}

// Distinct, readable colours used to tell event ids apart.
const Rgba kEventPalette[] = {
    {230, 60, 60, 255},   {240, 150, 40, 255},  {230, 210, 60, 255},  {110, 210, 90, 255},
    {70, 200, 200, 255},  {80, 140, 240, 255},  {170, 110, 240, 255}, {240, 110, 190, 255},
};

Rgba eventColour(uint16_t eventId) {
    uint32_t index = (static_cast<uint32_t>(eventId) * 2654435761u) % 8u;
    return kEventPalette[index];
}

}  // namespace

bool loadMgbaPalette(const std::string& path, GlobalBank& bank, std::string& error) {
    std::vector<uint8_t> data;
    if (!readFile(path, data, error)) {
        return false;
    }
    if (data.size() < 0x18) {
        error = "palette file too small";
        return false;
    }

    if (std::memcmp(data.data(), "RIFF", 4) != 0 || std::memcmp(data.data() + 8, "PAL ", 4) != 0) {
        error = "not a RIFF PAL file";
        return false;
    }

    // Walk the RIFF chunks to find "data".
    size_t pos = 12;
    while (pos + 8 <= data.size()) {
        uint32_t chunkSize = static_cast<uint32_t>(data[pos + 4]) |
                             (static_cast<uint32_t>(data[pos + 5]) << 8) |
                             (static_cast<uint32_t>(data[pos + 6]) << 16) |
                             (static_cast<uint32_t>(data[pos + 7]) << 24);
        if (std::memcmp(data.data() + pos, "data", 4) == 0) {
            size_t payload = pos + 8;
            if (payload + 4 > data.size()) {
                error = "truncated palette data";
                return false;
            }
            uint16_t version = static_cast<uint16_t>(data[payload] | (data[payload + 1] << 8));
            int colours = data[payload + 2] | (data[payload + 3] << 8);
            size_t coloursOffset = payload + 4;
            if (version != 0x0300) {
                error = "unsupported palette version";
                return false;
            }
            if (static_cast<size_t>(colours) * 4 + coloursOffset > data.size()) {
                colours = static_cast<int>((data.size() - coloursOffset) / 4);
            }
            if (colours < 16) {
                error = "palette has fewer than 16 colours";
                return false;
            }
            for (int i = 0; i < 16; ++i) {
                size_t o = coloursOffset + static_cast<size_t>(i) * 4;
                uint16_t r = (data[o] >> 3) & 0x1F;
                uint16_t g = (data[o + 1] >> 3) & 0x1F;
                uint16_t b = (data[o + 2] >> 3) & 0x1F;
                bank.colors[i] = static_cast<uint16_t>(r | (g << 5) | (b << 10));
            }
            bank.fromFile = true;
            bank.source = path;
            return true;
        }
        pos += 8 + chunkSize + (chunkSize & 1);
    }
    error = "no data chunk in palette";
    return false;
}

std::string findPaletteNear(const std::string& romPath) {
    namespace fs = std::filesystem;
    std::error_code ec;
    fs::path rom(romPath);
    fs::path dir = rom.parent_path();
    if (dir.empty()) dir = ".";

    fs::path candidate = rom;
    candidate.replace_extension(".pal");
    if (fs::exists(candidate, ec)) return candidate.string();

    std::vector<fs::path> found;
    auto consider = [&](const fs::directory_iterator& it) {
        if (!it->is_regular_file(ec)) return;
        if (it->path().extension() == ".pal") found.push_back(it->path());
    };
    for (auto it = fs::directory_iterator(dir, ec); !ec && it != fs::directory_iterator(); it.increment(ec)) {
        consider(it);
    }
    if (found.empty()) {
        // One level down too: emulators often keep their palettes in a subfolder.
        for (auto it = fs::directory_iterator(dir, ec); !ec && it != fs::directory_iterator();
             it.increment(ec)) {
            if (!it->is_directory(ec)) continue;
            std::error_code ec2;
            for (auto sub = fs::directory_iterator(it->path(), ec2);
                 !ec2 && sub != fs::directory_iterator(); sub.increment(ec2)) {
                consider(sub);
            }
        }
    }
    if (found.empty()) return {};
    std::sort(found.begin(), found.end());
    return found.front().string();
}

bool renderMap(const Rom& rom, const MapEntry& entry, const MapBlocks& blocks,
               const GlobalBank& bank, const RenderOptions& options, MapImage& out,
               std::string& error) {
    if (!blocks.has(0)) {
        error = "tile block unavailable";
        return false;
    }
    if (!blocks.has(1)) {
        error = "palette block unavailable";
        return false;
    }

    const std::vector<uint8_t>& tiles = blocks.block[0];
    const std::vector<uint8_t>& palette = blocks.block[1];
    out.width = static_cast<int>(entry.width) * 8;
    out.height = static_cast<int>(entry.height) * 8;
    out.rgba.assign(static_cast<size_t>(out.width) * out.height * 4, 0);
    for (size_t i = 3; i < out.rgba.size(); i += 4) out.rgba[i] = 255;

    uint16_t mapal[256] = {0};
    size_t paletteCount = std::min<size_t>(palette.size() / 2, 256);
    for (size_t i = 0; i < paletteCount; ++i) {
        mapal[i] = static_cast<uint16_t>(palette[i * 2] | (palette[i * 2 + 1] << 8));
    }

    Rgba* pixels = reinterpret_cast<Rgba*>(out.rgba.data());

    for (int layer = 0; layer < 3; ++layer) {
        if (options.onlyLayer != kAllLayers && options.onlyLayer != layer + 1) continue;
        if (!blocks.has(3 + layer)) continue;
        const std::vector<uint8_t>& tilemap = blocks.block[3 + layer];
        size_t expected = static_cast<size_t>(entry.width) * entry.height * 2;
        if (tilemap.size() < expected) continue;

        for (int cy = 0; cy < entry.height; ++cy) {
            for (int cx = 0; cx < entry.width; ++cx) {
                size_t cell = static_cast<size_t>(cy) * entry.width + cx;
                uint16_t value = static_cast<uint16_t>(tilemap[cell * 2] | (tilemap[cell * 2 + 1] << 8));
                if (value == kEmptyTile) continue;

                uint32_t tileIndex = value & 0x3FF;
                bool flipH = (value >> 10) & 1;
                bool flipV = (value >> 11) & 1;
                uint32_t group = (value >> 12) & 0xF;

                size_t base = tileIndex * kTileBytes;
                if (base + kTileBytes > tiles.size()) continue;

                for (int ty = 0; ty < 8; ++ty) {
                    int sy = flipV ? 7 - ty : ty;
                    for (int tx = 0; tx < 8; ++tx) {
                        int sx = flipH ? 7 - tx : tx;
                        uint8_t packed = tiles[base + static_cast<size_t>(sy) * 4 + sx / 2];
                        uint8_t nibble = (sx & 1) ? (packed >> 4) : (packed & 0xF);
                        if (nibble == 0 && layer > 0) continue;

                        uint16_t colour;
                        if (group == 0) {
                            colour = bank.colors[nibble & 0xF];
                        } else {
                            size_t index = static_cast<size_t>(group - 1) * 16 + nibble;
                            if (index >= paletteCount) continue;
                            colour = mapal[index];
                        }

                        int px = cx * 8 + tx;
                        int py = cy * 8 + ty;
                        pixels[static_cast<size_t>(py) * out.width + px] = colourOf(colour);
                    }
                }
            }
        }
    }

    // Terrain overlays need the uncompressed tables.
    bool haveTerrain = entry.terrainData != 0 && entry.terrainMap != 0 &&
                       rom.rangeOk(entry.terrainMap, static_cast<size_t>(entry.width) * entry.height) &&
                       rom.rangeOk(entry.terrainData, 4);
    bool hasMarks = options.showExits && options.exitMarks && !options.exitMarks->empty();
    if (!haveTerrain || (!options.showWalkability && !options.showEvents && !hasMarks)) {
        return true;
    }

    size_t terrainMapOffset = entry.terrainMap - kRomBase;
    size_t terrainDataOffset = entry.terrainData - kRomBase;

    for (int cy = 0; cy < entry.height; ++cy) {
        for (int cx = 0; cx < entry.width; ++cx) {
            size_t cell = static_cast<size_t>(cy) * entry.width + cx;
            uint8_t index = rom.u8(terrainMapOffset + cell);
            if (terrainDataOffset + static_cast<size_t>(index) * 4 + 4 > rom.size()) continue;
            uint32_t attribute = rom.u32(terrainDataOffset + static_cast<size_t>(index) * 4);

            uint16_t low16 = static_cast<uint16_t>(attribute & 0xFFFF);
            uint16_t eventId = static_cast<uint16_t>(attribute >> 16);
            bool walkable = low16 == 0;

            Rgba tint{0, 0, 0, 255};
            bool paint = false;
            if (options.showWalkability && !walkable && eventId == 0 && low16 <= 2) {
                tint = Rgba{255, 40, 40, 255};
                paint = true;
            }
            if (options.showEvents && eventId != 0) {
                tint = options.colourByEventId ? eventColour(eventId) : Rgba{235, 45, 45, 255};
                paint = true;
            }
            if (!paint) continue;

            for (int dy = 0; dy < 8; ++dy) {
                for (int dx = 0; dx < 8; ++dx) {
                    int px = cx * 8 + dx;
                    int py = cy * 8 + dy;
                    blend(pixels[static_cast<size_t>(py) * out.width + px], tint, 0.55f);
                }
            }
        }
    }

    // Stage 3: exit rectangles, drawn as a filled box with a darker border so
    // they stay visible on grass and on stone.
    if (options.showExits && options.exitMarks) {
        for (const ExitMark& mark : *options.exitMarks) {
            Rgba fill = mark.kind == 0 ? Rgba{40, 220, 70, 255} : Rgba{255, 150, 40, 255};
            Rgba border = mark.kind == 0 ? Rgba{90, 255, 110, 255} : Rgba{255, 200, 90, 255};
            Rgba outline = mark.kind == 0 ? Rgba{0, 70, 20, 255} : Rgba{90, 45, 0, 255};
            int px0 = std::max(0, mark.x0 * 8);
            int py0 = std::max(0, mark.y0 * 8);
            int px1 = std::min(out.width - 1, mark.x1 * 8 + 7);
            int py1 = std::min(out.height - 1, mark.y1 * 8 + 7);
            if (px1 < px0 || py1 < py0) continue;
            for (int y = py0; y <= py1; ++y) {
                for (int x = px0; x <= px1; ++x) {
                    int distance = std::min(std::min(x - px0, px1 - x), std::min(y - py0, py1 - y));
                    Rgba& pixel = pixels[static_cast<size_t>(y) * out.width + x];
                    if (distance <= 1) {
                        pixel = border;
                    } else if (distance == 2) {
                        pixel = outline;
                    } else {
                        blend(pixel, fill, 0.45f);
                    }
                }
            }
        }
    }
    return true;
}

TileInfo decodeTile(uint16_t value) {
    TileInfo info;
    info.index = value & 0x3FF;
    info.flipH = ((value >> 10) & 1) != 0;
    info.flipV = ((value >> 11) & 1) != 0;
    info.group = (value >> 12) & 0xF;
    return info;
}

void resolvePalette(const MapBlocks& blocks, const GlobalBank& bank, int group, uint16_t out[16]) {
    if (group == 0 || !blocks.has(1)) {
        for (int i = 0; i < 16; ++i) out[i] = bank.colors[i];
        return;
    }
    const std::vector<uint8_t>& palette = blocks.block[1];
    size_t count = palette.size() / 2;
    for (int i = 0; i < 16; ++i) {
        size_t index = static_cast<size_t>(group - 1) * 16 + i;
        out[i] = index < count ? static_cast<uint16_t>(palette[index * 2] | (palette[index * 2 + 1] << 8))
                               : 0;
    }
}

void renderTilePixels(const MapBlocks& blocks, const GlobalBank& bank, uint16_t value,
                      uint8_t* rgba) {
    std::memset(rgba, 0xFF, 64 * 4);
    if (!blocks.has(0)) return;
    TileInfo info = decodeTile(value);
    const std::vector<uint8_t>& tiles = blocks.block[0];
    size_t base = static_cast<size_t>(info.index) * kTileBytes;
    if (base + kTileBytes > tiles.size()) return;

    uint16_t colours[16];
    resolvePalette(blocks, bank, info.group, colours);

    for (int y = 0; y < 8; ++y) {
        int sy = info.flipV ? 7 - y : y;
        for (int x = 0; x < 8; ++x) {
            int sx = info.flipH ? 7 - x : x;
            uint8_t packed = tiles[base + static_cast<size_t>(sy) * 4 + sx / 2];
            uint8_t nibble = (sx & 1) ? (packed >> 4) : (packed & 0xF);
            Rgba colour = colourOf(colours[nibble]);
            uint8_t* pixel = rgba + (static_cast<size_t>(y) * 8 + x) * 4;
            pixel[0] = colour.r;
            pixel[1] = colour.g;
            pixel[2] = colour.b;
            pixel[3] = 255;
        }
    }
}

TerrainInfo terrainAt(const Rom& rom, const MapEntry& entry, int cellX, int cellY) {
    TerrainInfo info;
    if (cellX < 0 || cellY < 0 || cellX >= entry.width || cellY >= entry.height) return info;
    if (entry.terrainData == 0 || entry.terrainMap == 0) return info;
    if (!rom.rangeOk(entry.terrainMap, static_cast<size_t>(entry.width) * entry.height)) return info;

    size_t cell = static_cast<size_t>(cellY) * entry.width + cellX;
    size_t mapOffset = entry.terrainMap - kRomBase + cell;
    info.index = rom.u8(mapOffset);

    size_t dataOffset = entry.terrainData - kRomBase + static_cast<size_t>(info.index) * 4;
    if (dataOffset + 4 > rom.size()) return info;
    info.attribute = rom.u32(dataOffset);
    info.low16 = static_cast<uint16_t>(info.attribute & 0xFFFF);
    info.eventId = static_cast<uint16_t>(info.attribute >> 16);
    info.walkable = info.low16 == 0;
    info.hasEvent = info.eventId != 0 || info.low16 > 2;
    info.edgeExit = info.eventId == 0 && info.low16 > 2;
    return info;
}

ScriptInfo locateScriptTable(const Rom& rom) {
    ScriptInfo info;

    std::unordered_set<size_t> scripts;
    for (size_t i = 0; i + 12 <= rom.size(); ++i) {
        if (rom.data()[i] != 'R' || rom.data()[i + 1] != 'I' || rom.data()[i + 2] != 'F' ||
            rom.data()[i + 3] != 'F') {
            continue;
        }
        if (std::memcmp(rom.data() + i + 8, "SCR ", 4) != 0) continue;
        scripts.insert(i);
    }
    if (scripts.empty()) {
        info.error = "no RIFF/Script blobs found";
        return info;
    }

    int bestCount = 0;
    size_t bestOffset = 0;
    size_t offset = 0;
    while (offset + 4 <= rom.size()) {
        uint32_t pointer = rom.u32(offset);
        bool ok = pointer >= kRomBase && pointer < kRomBase + rom.size() &&
                  scripts.count(pointer - kRomBase) != 0;
        if (!ok) {
            offset += 4;
            continue;
        }
        int run = 0;
        size_t probe = offset;
        while (probe + 4 <= rom.size()) {
            uint32_t value = rom.u32(probe);
            if (value < kRomBase || value >= kRomBase + rom.size() ||
                scripts.count(value - kRomBase) == 0) {
                break;
            }
            ++run;
            probe += 4;
        }
        if (run > bestCount) {
            bestCount = run;
            bestOffset = offset;
        }
        offset = probe;
    }

    if (bestCount < 32) {
        info.error = "script pointer table not found";
        return info;
    }

    // Index 0 is a null placeholder in FOMT, so walks start one entry late.
    if (bestOffset >= 4 && rom.u32(bestOffset - 4) == 0) {
        bestOffset -= 4;
        ++bestCount;
    }

    info.found = true;
    info.table = static_cast<uint32_t>(kRomBase + bestOffset);
    info.count = bestCount;
    info.source = "riff-scan";
    return info;
}

bool readScript(const Rom& rom, const ScriptInfo& info, uint16_t eventId,
                std::vector<uint8_t>& blob, std::string& error) {
    if (!info.found) {
        error = "script table unknown";
        return false;
    }
    size_t index = eventId / 2;
    if (index >= static_cast<size_t>(info.count)) {
        error = "script index out of range";
        return false;
    }
    size_t entryOffset = info.table - kRomBase + index * 4;
    if (entryOffset + 4 > rom.size()) {
        error = "script pointer outside ROM";
        return false;
    }
    uint32_t pointer = rom.u32(entryOffset);
    if (pointer == 0) {
        error = "script pointer is null";
        return false;
    }
    if (!rom.rangeOk(pointer, 12)) {
        error = "script pointer outside ROM";
        return false;
    }
    size_t offset = pointer - kRomBase;
    uint32_t riffSize = rom.u32(offset + 4);
    size_t total = std::min<size_t>(static_cast<size_t>(riffSize) + 8, rom.size() - offset);
    if (total < 12) {
        error = "script blob too small";
        return false;
    }
    blob.assign(rom.data() + offset, rom.data() + offset + total);
    return true;
}

}  // namespace hm
