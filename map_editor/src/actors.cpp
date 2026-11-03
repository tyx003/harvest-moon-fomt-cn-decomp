#include "eventedit.hpp"
#include "maps.hpp"
#include "rom.hpp"
#include "script.hpp"
#include "util.hpp"

#include <cstdio>
#include <cstdlib>
#include <map>
#include <set>
#include <string>
#include <vector>

namespace {

struct ActorStats {
    std::vector<uint32_t> events;      // event ids where the actor appears
    std::vector<uint32_t> speakEvents; // event ids where the actor speaks
    int speaker = 0;
    int position = 0;
    int animation = 0;
    int hide = 0;
    int facing = 0;
    std::map<int, int> portraits;
    std::vector<std::string> samples;
};

}  // namespace

namespace hm {

int commandActors(const std::string& romPath) {
    hm::Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    hm::MapTable maps = hm::locateMapTable(rom);
    (void)maps;
    hm::ScriptInfo info = hm::locateScriptTable(rom);
    hm::ScriptDatabase db;
    db.load(rom, info);

    std::map<uint32_t, ActorStats> stats;
    for (const hm::Script& script : db.scripts()) {
        if (!script.ok) continue;
        std::vector<uint32_t> args;
        std::vector<std::string> argKinds;
        int lastPortrait = -1;
        for (size_t i = 0; i < script.instructions.size(); ++i) {
            const hm::Instruction& ins = script.instructions[i];
            if (ins.opcode == 0x23 || ins.opcode == 0x22 || ins.opcode == 0x17) {
                args.push_back(ins.operand);
                argKinds.push_back("imm");
                continue;
            }
            if (ins.opcode == 0x13) {
                args.push_back(ins.operand);
                argKinds.push_back("var");
                continue;
            }
            if (ins.opcode == 0x21) {
                uint32_t id = ins.funcId;
                auto imm = [&](size_t back) -> long {
                    if (args.size() < back) return -1;
                    size_t index = args.size() - back;
                    if (argKinds[index] != "imm") return -1;
                    return static_cast<long>(args[index]);
                };
                if (id == 0x02F) {
                    long v = imm(1);
                    if (v >= 0) lastPortrait = static_cast<int>(v);
                } else if (id == 0x02C) {
                    long v = imm(1);
                    if (v >= 0) {
                        ActorStats& entry = stats[static_cast<uint32_t>(v)];
                        entry.speaker += 1;
                        if (entry.speakEvents.size() < 2 &&
                            (entry.speakEvents.empty() || entry.speakEvents.back() != script.eventId)) {
                            entry.speakEvents.push_back(script.eventId);
                        }
                        if (lastPortrait >= 0) entry.portraits[lastPortrait] += 1;
                        // look ahead for the text of this line
                        for (size_t k = i + 1; k < script.instructions.size() && k < i + 6; ++k) {
                            const hm::Instruction& next = script.instructions[k];
                            if (next.opcode == 0x21) {
                                uint32_t fid = next.funcId;
                                if (fid >= 0x021 && fid <= 0x024 && k > 0) {
                                    const hm::Instruction& push = script.instructions[k - 1];
                                    if ((push.opcode == 0x23 || push.opcode == 0x22 ||
                                         push.opcode == 0x17) &&
                                        push.operand < script.texts.size() &&
                                        entry.samples.size() < 3) {
                                        entry.samples.push_back(script.texts[push.operand]);
                                    }
                                }
                                break;
                            }
                            if (next.opcode == 0x21 || next.opcode == 0x20) break;
                        }
                    }
                } else if (id == 0x002) {
                    long actor = imm(4);
                    if (actor >= 0) {
                        ActorStats& entry = stats[static_cast<uint32_t>(actor)];
                        entry.position += 1;
                        if (entry.events.empty() || entry.events.back() != script.eventId) {
                            entry.events.push_back(script.eventId);
                        }
                    }
                } else if (id == 0x00D) {
                    long actor = imm(2);
                    if (actor >= 0) stats[static_cast<uint32_t>(actor)].animation += 1;
                } else if (id == 0x00F) {
                    long actor = imm(1);
                    if (actor >= 0) stats[static_cast<uint32_t>(actor)].hide += 1;
                } else if (id == 0x005) {
                    long actor = imm(2);
                    if (actor >= 0) stats[static_cast<uint32_t>(actor)].facing += 1;
                }
                args.clear();
                argKinds.clear();
                continue;
            }
            if (ins.opcode >= 0x18 && ins.opcode <= 0x1E) {
                args.clear();
                argKinds.clear();
            }
        }
    }

    std::printf("id   spk   pos   anim  hide  face  portraits        sample\n");
    for (const auto& item : stats) {
        const ActorStats& entry = item.second;
        std::string portraits;
        int shown = 0;
        for (const auto& portrait : entry.portraits) {
            if (shown++ >= 3) break;
            if (!portraits.empty()) portraits += ",";
            portraits += std::to_string(portrait.first);
        }
        std::string sample = entry.samples.empty() ? "" : entry.samples.front();
        if (sample.size() > 28) sample = sample.substr(0, 28) + "…";
        std::printf("%-4u %-5d %-5d %-5d %-5d %-5d %-16s %s\n", item.first, entry.speaker,
                    entry.position, entry.animation, entry.hide, entry.facing, portraits.c_str(),
                    sample.c_str());
    }
    std::printf("total ids: %zu\n", stats.size());
    return 0;
}

int commandActorsCsv(const std::string& romPath, const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) return 1;
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase db;
    db.load(rom, info);

    std::map<uint32_t, ActorStats> stats;
    for (const Script& script : db.scripts()) {
        if (!script.ok) continue;
        std::vector<uint32_t> args;
        std::vector<bool> isVar;
        for (size_t i = 0; i < script.instructions.size(); ++i) {
            const Instruction& ins = script.instructions[i];
            if (ins.opcode == 0x23 || ins.opcode == 0x22 || ins.opcode == 0x17) {
                args.push_back(ins.operand);
                isVar.push_back(false);
                continue;
            }
            if (ins.opcode == 0x13) {
                args.push_back(ins.operand);
                isVar.push_back(true);
                continue;
            }
            if (ins.opcode != 0x21) {
                if (ins.opcode >= 0x18 && ins.opcode <= 0x1E) {
                    args.clear();
                    isVar.clear();
                }
                continue;
            }
            uint32_t id = ins.funcId;
            auto imm = [&](size_t back) -> long {
                if (args.size() < back) return -1;
                size_t index = args.size() - back;
                if (isVar[index]) return -1;
                return static_cast<long>(args[index]);
            };
            long actor = -1;
            bool speaks = false;
            if (id == 0x02C) {
                actor = imm(1);
                speaks = true;
            } else if (id == 0x002) {
                actor = imm(4);
            } else if (id == 0x00D) {
                actor = imm(2);
            } else if (id == 0x00F) {
                actor = imm(1);
            } else if (id == 0x005) {
                actor = imm(2);
            }
            if (actor >= 0) {
                ActorStats& entry = stats[static_cast<uint32_t>(actor)];
                if (speaks) {
                    entry.speaker += 1;
                    if (entry.speakEvents.size() < 2 &&
                        (entry.speakEvents.empty() || entry.speakEvents.back() != script.eventId)) {
                        entry.speakEvents.push_back(script.eventId);
                    }
                }
                if (entry.events.size() < 2 &&
                    (entry.events.empty() || entry.events.back() != script.eventId)) {
                    entry.events.push_back(script.eventId);
                }
            }
            args.clear();
            isVar.clear();
        }
    }

    std::string csv;
    csv += static_cast<char>(0xEF);  // UTF-8 BOM so Excel reads it correctly
    csv += static_cast<char>(0xBB);
    csv += static_cast<char>(0xBF);
    csv += "ID,事件1,事件2,角色名";
    csv += static_cast<char>(10);
    for (const auto& item : stats) {
        const ActorStats& entry = item.second;
        uint32_t first = 0;
        uint32_t second = 0;
        if (!entry.speakEvents.empty()) {
            first = entry.speakEvents[0];
            if (entry.speakEvents.size() > 1) second = entry.speakEvents[1];
        }
        if (first == 0 && !entry.events.empty()) first = entry.events[0];
        if (second == 0 && entry.events.size() > 1) second = entry.events[1];
        char line[128];
        if (second != 0) {
            std::snprintf(line, sizeof(line), "%u,0x%04X,0x%04X,", item.first, first, second);
        } else if (first != 0) {
            std::snprintf(line, sizeof(line), "%u,0x%04X,,", item.first, first);
        } else {
            std::snprintf(line, sizeof(line), "%u,,,", item.first);
        }
        csv += line;
        csv += static_cast<char>(10);
    }
    if (!writeFile(outPath, csv.data(), csv.size(), error)) return 1;
    std::printf("wrote %s (%zu ids)", outPath.c_str(), stats.size());
    return 0;
}

}  // namespace hm
