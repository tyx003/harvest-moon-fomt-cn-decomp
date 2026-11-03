#pragma once

#include <cstdint>
#include <string>
#include <unordered_map>
#include <vector>

#include "render.hpp"
#include "rom.hpp"
#include "script.hpp"

namespace hm {

enum class ExitKind {
    Resolved,  // script call 0x016 + locToMap both worked
    Mine,      // loc > 51: mine levels, generated at runtime (stage 3 section 4.1)
    Broken,    // the script exists but has no call 0x016
    NoScript,  // exit id maps to the null script slot
};

// One door/edge exit found in a map's terrain.
struct ExitInfo {
    int mapId = 0;
    uint16_t exitId = 0;
    int scriptIndex = 0;
    uint32_t scriptAddr = 0;
    int loc = -1;
    int targetWinter = -1;  // locToMap, loc > 51 -> -1 (mine / unresolved)
    int targetSummer = -1;
    int spawnX = 0;
    int spawnY = 0;
    int x0 = 0, y0 = 0, x1 = 0, y1 = 0;  // bounding box, in 8x8 cells
    int cellCount = 0;
    ExitKind kind = ExitKind::NoScript;

    bool resolved() const { return kind == ExitKind::Resolved; }
    const char* statusText() const;
    std::string targetLabel(int season) const;  // season 0 = summer, 1 = winter
};

class ExitDatabase {
public:
    // Scans every map (all cells, not just the border) and resolves the targets
    // from the ROM: no external tables are read.
    void load(const Rom& rom, const MapTable& maps, const ScriptInfo& scripts,
              const ScriptDatabase& scriptDb);

    bool loaded() const { return loaded_; }
    const std::vector<ExitInfo>& all() const { return exits_; }
    const std::vector<ExitInfo>& forMap(int mapId) const;
    bool empty(int mapId) const { return forMap(mapId).empty(); }

    // loc -> map ids. Returns false for the mine branch (loc > 51).
    bool locToMap(int loc, int& winter, int& summer);
    bool resolved(uint16_t exitId) const;
    const ExitInfo* find(int mapId, uint16_t exitId) const;

    // TSV used by the "export exits" command; mapNames is only for display.
    std::string renderTsv(const std::vector<std::string>& mapNames) const;

    int unresolvedCount() const;

private:
    bool loadHandlers(const Rom& rom);
    int emulateHandler(uint32_t handler, bool winter, bool& ok) const;

    bool loaded_ = false;
    Rom const* rom_ = nullptr;
    std::vector<ExitInfo> exits_;
    std::unordered_map<int, std::vector<ExitInfo>> byMap_;
    std::vector<uint32_t> handlerTable_;   // 52 entries, 0x0803A6B0
    std::vector<uint32_t> handlerStarts_;  // sorted unique
    std::unordered_map<uint32_t, uint32_t> handlerEnds_;
    std::unordered_map<int, std::pair<int, int>> locCache_;
};

}  // namespace hm
