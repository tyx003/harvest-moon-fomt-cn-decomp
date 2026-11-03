#include "exits.hpp"

#include <algorithm>
#include <cstdio>
#include <map>

namespace hm {
namespace {

constexpr uint32_t kLocationTable = 0x0803A6B0;  // 52 handlers
constexpr int kLocationCount = 52;
constexpr int kMaxLoc = 51;

// Thumb "movs r0, #imm" is 0x2000 | imm; handlers are tiny dispatchers.
constexpr uint16_t kOpMovsR0 = 0x2000;
constexpr uint16_t kOpCmpImm = 0x2800;  // 0x2800..0x2FFF: cmp rX, #imm8
constexpr uint16_t kOpBCond = 0xD000;
constexpr uint16_t kOpB = 0xE000;
constexpr uint16_t kOpBxLr = 0x4770;

int signExtend8(int value) { return (value & 0x80) ? value - 0x100 : value; }
int signExtend11(int value) { return (value & 0x400) ? value - 0x800 : value; }

}  // namespace

bool ExitDatabase::loadHandlers(const Rom& rom) {
    handlerTable_.clear();
    handlerStarts_.clear();
    handlerEnds_.clear();
    if (!rom.rangeOk(kLocationTable, kLocationCount * 4)) return false;
    for (int i = 0; i < kLocationCount; ++i) {
        uint32_t handler = rom.u32at(kLocationTable + static_cast<uint32_t>(i) * 4);
        if (handler < kRomBase || handler >= kRomBase + rom.size()) return false;
        handlerTable_.push_back(handler);
    }
    handlerStarts_ = handlerTable_;
    std::sort(handlerStarts_.begin(), handlerStarts_.end());
    handlerStarts_.erase(std::unique(handlerStarts_.begin(), handlerStarts_.end()),
                         handlerStarts_.end());
    for (size_t i = 0; i < handlerStarts_.size(); ++i) {
        uint32_t start = handlerStarts_[i];
        uint32_t end = (i + 1 < handlerStarts_.size()) ? handlerStarts_[i + 1] : start + 0x20;
        handlerEnds_[start] = end;
    }
    return true;
}

// Minimal Thumb interpreter: the handlers only use movs/cmp/branches, and every
// path leaves through the shared epilogue (bx lr / pop {pc}).
int ExitDatabase::emulateHandler(uint32_t handler, bool winter, bool& ok) const {
    ok = false;
    if (!rom_) return -1;
    auto it = handlerEnds_.find(handler);
    if (it == handlerEnds_.end()) return -1;
    const uint32_t start = handler;
    const uint32_t end = it->second;
    const Rom& rom = *rom_;

    int regs[8] = {0, 0, 0, 0, winter ? 3 : 0, 0, 0, 0};
    bool z = false, n = false, c = false, v = false;
    uint32_t pc = start;

    for (int step = 0; step < 64; ++step) {
        if (pc < start || pc >= end || !rom.rangeOk(pc, 2)) break;
        uint16_t instruction = rom.u16at(pc);
        pc += 2;

        if ((instruction & 0xF800) == kOpMovsR0) {
            regs[0] = instruction & 0xFF;
            z = regs[0] == 0;
            n = false;
            ok = true;
            continue;
        }
        if ((instruction & 0xF800) == kOpCmpImm) {
            int reg = (instruction >> 8) & 7;
            int imm = instruction & 0xFF;
            int value = regs[reg];
            int result = value - imm;
            z = result == 0;
            n = result < 0;
            c = value >= imm;
            v = false;
            continue;
        }
        if ((instruction & 0xF000) == kOpBCond) {
            int cond = (instruction >> 8) & 0xF;
            int offset = signExtend8(instruction & 0xFF);
            bool take = false;
            switch (cond) {
                case 0x0: take = z; break;
                case 0x1: take = !z; break;
                case 0x2: take = c; break;
                case 0x3: take = !c; break;
                case 0x4: take = n; break;
                case 0x5: take = !n; break;
                case 0x8: take = c && !z; break;
                case 0x9: take = !c || z; break;
                case 0xA: take = n == v; break;
                case 0xB: take = n != v; break;
                case 0xC: take = !z && (n == v); break;
                case 0xD: take = z || (n != v); break;
                default: return regs[0];  // undefined condition: bail out
            }
            if (take) pc = pc + 2 + static_cast<uint32_t>(offset * 2);
            continue;
        }
        if ((instruction & 0xF800) == kOpB) {
            int offset = signExtend11(instruction & 0x7FF);
            pc = pc + 2 + static_cast<uint32_t>(offset * 2);
            continue;
        }
        if (instruction == kOpBxLr || (instruction & 0xFF00) == 0xBD00 ||
            (instruction & 0xFF00) == 0x4700) {
            ok = true;
            return regs[0];
        }
        // Anything else (push/pop/mov/sub sp...) does not affect the return value.
    }
    return ok ? regs[0] : -1;
}

bool ExitDatabase::locToMap(int loc, int& winter, int& summer) {
    auto cached = locCache_.find(loc);
    if (cached != locCache_.end()) {
        winter = cached->second.first;
        summer = cached->second.second;
        return winter >= 0 && summer >= 0;
    }
    if (loc < 0 || loc >= kLocationCount) {
        locCache_[loc] = {-1, -1};
        winter = summer = -1;
        return false;
    }
    bool okWinter = false;
    bool okSummer = false;
    int winterValue = emulateHandler(handlerTable_[static_cast<size_t>(loc)], true, okWinter);
    int summerValue = emulateHandler(handlerTable_[static_cast<size_t>(loc)], false, okSummer);
    if (!okWinter || !okSummer) {
        locCache_[loc] = {-1, -1};
        winter = summer = -1;
        return false;
    }
    locCache_[loc] = {winterValue, summerValue};
    winter = winterValue;
    summer = summerValue;
    return true;
}

const char* ExitInfo::statusText() const {
    switch (kind) {
        case ExitKind::Resolved: return "已解析";
        case ExitKind::Mine: return "矿洞（未解析）";
        case ExitKind::Broken: return "脚本无切图";
        default: return "无脚本";
    }
}

std::string ExitInfo::targetLabel(int season) const {
    int id = season == 0 ? targetSummer : targetWinter;
    if (id < 0) return "?";
    const char* suffix = season == 0 ? "夏" : "冬";
    return std::to_string(id) + " (" + suffix + ")";
}

void ExitDatabase::load(const Rom& rom, const MapTable& maps, const ScriptInfo& scripts,
                        const ScriptDatabase& scriptDb) {
    (void)scripts;
    rom_ = &rom;
    exits_.clear();
    byMap_.clear();
    locCache_.clear();
    loaded_ = false;
    if (!loadHandlers(rom)) return;
    loaded_ = true;

    for (int mapId = 0; mapId < static_cast<int>(maps.entries.size()); ++mapId) {
        const MapEntry& entry = maps.entries[static_cast<size_t>(mapId)];
        if (entry.terrainData == 0 || entry.terrainMap == 0) continue;
        size_t cells = static_cast<size_t>(entry.width) * entry.height;
        if (!rom.rangeOk(entry.terrainMap, cells) || !rom.rangeOk(entry.terrainData, 4)) continue;

        const size_t mapOffset = entry.terrainMap - kRomBase;
        const size_t dataOffset = entry.terrainData - kRomBase;

        struct Accum {
            int x0 = 1 << 30, y0 = 1 << 30, x1 = -1, y1 = -1, count = 0;
        };
        std::map<uint16_t, Accum> found;
        for (int y = 0; y < entry.height; ++y) {
            for (int x = 0; x < entry.width; ++x) {
                size_t cell = static_cast<size_t>(y) * entry.width + x;
                uint8_t index = rom.u8(mapOffset + cell);
                size_t attributeOffset = dataOffset + static_cast<size_t>(index) * 4;
                if (attributeOffset + 4 > rom.size()) continue;
                uint32_t attribute = rom.u32(attributeOffset);
                uint16_t eventId = static_cast<uint16_t>(attribute >> 16);
                uint16_t flags = static_cast<uint16_t>(attribute & 0xFFFF);
                if (eventId != 0 || flags <= 2) continue;  // not an exit
                Accum& acc = found[flags];
                acc.x0 = std::min(acc.x0, x);
                acc.y0 = std::min(acc.y0, y);
                acc.x1 = std::max(acc.x1, x);
                acc.y1 = std::max(acc.y1, y);
                ++acc.count;
            }
        }

        for (const auto& item : found) {
            ExitInfo info;
            info.mapId = mapId;
            info.exitId = item.first;
            info.x0 = item.second.x0;
            info.y0 = item.second.y0;
            info.x1 = item.second.x1;
            info.y1 = item.second.y1;
            info.cellCount = item.second.count;
            info.scriptIndex = info.exitId / 4;

            if (info.scriptIndex > 0) {
                size_t entryOffset = scriptDb.table().table - kRomBase +
                                     static_cast<size_t>(info.scriptIndex) * 4;
                if (entryOffset + 4 <= rom.size()) {
                    info.scriptAddr = rom.u32(entryOffset);
                }
            }

            const Script* script = scriptDb.at(info.scriptIndex);
            if (info.scriptIndex == 0 || info.scriptAddr == 0) {
                info.kind = ExitKind::NoScript;
            } else if (!script) {
                info.kind = ExitKind::Broken;
            } else if (!script->setMap.present) {
                info.kind = ExitKind::Broken;
            } else {
                info.loc = script->setMap.location;
                info.spawnX = script->setMap.x;
                info.spawnY = script->setMap.y;
                if (locToMap(info.loc, info.targetWinter, info.targetSummer)) {
                    info.kind = ExitKind::Resolved;
                } else {
                    info.kind = ExitKind::Mine;
                }
            }
            exits_.push_back(info);
            byMap_[mapId].push_back(info);
        }
    }
}

const std::vector<ExitInfo>& ExitDatabase::forMap(int mapId) const {
    static const std::vector<ExitInfo> kEmpty;
    auto it = byMap_.find(mapId);
    return it == byMap_.end() ? kEmpty : it->second;
}

bool ExitDatabase::resolved(uint16_t exitId) const {
    for (const ExitInfo& info : exits_) {
        if (info.exitId == exitId) return info.resolved();
    }
    return false;
}

const ExitInfo* ExitDatabase::find(int mapId, uint16_t exitId) const {
    for (const ExitInfo& info : exits_) {
        if (info.mapId == mapId && info.exitId == exitId) return &info;
    }
    return nullptr;
}

int ExitDatabase::unresolvedCount() const {
    int count = 0;
    for (const ExitInfo& info : exits_) {
        if (info.kind == ExitKind::Mine || info.kind == ExitKind::Broken) ++count;
    }
    return count;
}

std::string ExitDatabase::renderTsv(const std::vector<std::string>& mapNames) const {
    auto nameOf = [&mapNames](int mapId) -> std::string {
        if (mapId >= 0 && mapId < static_cast<int>(mapNames.size()) && !mapNames[mapId].empty()) {
            return mapNames[mapId];
        }
        return "map " + std::to_string(mapId);
    };
    char line[512];
    std::string out =
        "source_map\tsource_name\texit_id\tscript\tloc\tcells\tx0\ty0\tx1\ty1\t"
        "target_summer\ttarget_summer_name\ttarget_winter\ttarget_winter_name\tspawn_x\tspawn_y\t"
        "status\n";
    for (const ExitInfo& info : exits_) {
        std::snprintf(line, sizeof(line),
                      "%d\t%s\t0x%04X\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%d\t%s\t%d\t%s\t%d\t%d\t%s\n",
                      info.mapId, nameOf(info.mapId).c_str(), info.exitId, info.scriptIndex,
                      info.loc, info.cellCount, info.x0, info.y0, info.x1, info.y1,
                      info.targetSummer,
                      info.targetSummer >= 0 ? nameOf(info.targetSummer).c_str() : "?",
                      info.targetWinter,
                      info.targetWinter >= 0 ? nameOf(info.targetWinter).c_str() : "?", info.spawnX,
                      info.spawnY, info.statusText());
        out += line;
    }
    return out;
}

}  // namespace hm
