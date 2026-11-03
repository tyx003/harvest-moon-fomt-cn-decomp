#include "script.hpp"

#include <algorithm>
#include <cstdio>
#include <cstring>
#include <unordered_map>

#include "readable.hpp"
#include "util.hpp"

namespace hm {
namespace {

struct GlyphEntry {
    int index;
    const char* text;
};

#include "data_glyphs.inc"

struct FuncDef {
    uint32_t id;
    const char* name;
    int arity;
};

#include "data_functions.inc"

constexpr int kGlyphCount = 7850;
// The Chinese code table sits right after the font in the retail CN build.
constexpr size_t kGlyphTableOffset = 0x77B76C;

uint32_t readU32(const uint8_t* data) {
    return static_cast<uint32_t>(data[0]) | (static_cast<uint32_t>(data[1]) << 8) |
           (static_cast<uint32_t>(data[2]) << 16) | (static_cast<uint32_t>(data[3]) << 24);
}

uint32_t readU16(const uint8_t* data) {
    return static_cast<uint32_t>(data[0]) | (static_cast<uint32_t>(data[1]) << 8);
}

// Corrected operand sizes: every immediate except push8 (1 byte) / push16 (2 bytes)
// is a 4-byte value, i.e. the instruction is 5 bytes.
size_t opSize(uint8_t opcode) {
    switch (opcode) {
        case 0x13:  // pushm
        case 0x14:  // popm
        case 0x17:  // push
            return 5;
        case 0x18:
        case 0x19:
        case 0x1A:
        case 0x1B:
        case 0x1C:
        case 0x1D:
        case 0x1E:
        case 0x21:
        case 0x24:
            return 5;
        case 0x22:
            return 3;
        case 0x23:
            return 2;
        default:
            return 1;
    }
}

// Sizes used by analysis/events_all.txt / events_summary.txt: the stage-2
// reference files were generated with pushm/popm/push treated as 2-byte
// instructions, so the reference renderers keep that walk to stay byte-identical.
size_t opSizeLegacy(uint8_t opcode) {
    switch (opcode) {
        case 0x13:
        case 0x14:
        case 0x17:
            return 2;
        default:
            return opSize(opcode);
    }
}

const char* opcodeName(uint8_t opcode) {
    static const char* kNames[0x25] = {
        "nop",   "equ",   "addequ", "subequ", "mulequ", "divequ", "modequ", "add",
        "sub",   "mul",   "div",    "mod",    "and",    "or",     "inc",    "dec",
        "neg",   "not",   "cmp",    "pushm",  "popm",   "dup",    "pop",    "push",
        "b",     "blt",   "ble",    "beq",    "bne",    "bge",    "bgt",    "bi",
        "end",   "call",  "push16", "push8",  "select",
    };
    return opcode <= 0x24 ? kNames[opcode] : nullptr;
}

// python's tuple repr: (0,) / (1, 54) / ()
std::string tupleRepr(const std::vector<uint32_t>& values) {
    if (values.empty()) return "()";
    std::string out = "(";
    for (size_t i = 0; i < values.size(); ++i) {
        if (i) out += ", ";
        out += std::to_string(values[i]);
    }
    if (values.size() == 1) out += ",";
    out += ")";
    return out;
}

const std::unordered_map<int, const char*>& glyphTexts() {
    static const std::unordered_map<int, const char*> kMap = [] {
        std::unordered_map<int, const char*> map;
        for (const GlyphEntry& entry : kGlyphTable) {
            map[entry.index] = entry.text;
        }
        return map;
    }();
    return kMap;
}

const std::unordered_map<uint32_t, const FuncDef*>& funcDefs() {
    static const std::unordered_map<uint32_t, const FuncDef*> kMap = [] {
        std::unordered_map<uint32_t, const FuncDef*> map;
        for (const FuncDef& def : kFuncTable) {
            map[def.id] = &def;
        }
        return map;
    }();
    return kMap;
}

// Names used by analysis/event_summary2.py, kept for byte-exact validation.
const char* summaryName(uint32_t id) {
    switch (id) {
        case 0x002: return "setActorPosition";
        case 0x006: return "getActorFacing";
        case 0x00D: return "setActorAnim";
        case 0x016: return "SET_MAP";
        case 0x017: return "camera2";
        case 0x019: return "playBgm";
        case 0x01B: return "playSong";
        case 0x01C: return "stopAllSounds";
        case 0x01F: return "talkBegin";
        case 0x020: return "talkBegin2";
        case 0x021: return "talkClose";
        case 0x022: return "talkDisplay";
        case 0x023: return "talkDisplay";
        case 0x024: return "talkDisplay";
        default: return "";
    }
}

// Names used by analysis/event_dump.py, kept for byte-exact validation.
const char* dumpName(uint32_t id) {
    switch (id) {
        case 0x000: return "null0";
        case 0x001: return "null1";
        case 0x002: return "setActorPosition";
        case 0x003: return "getActorX";
        case 0x004: return "getActorY";
        case 0x005: return "setActorFacing";
        case 0x006: return "getActorFacing";
        case 0x007: return "setActorUnk21";
        case 0x00D: return "setActorAnim";
        case 0x00F: return "disableActor";
        case 0x013: return "opposite";
        case 0x014: return "getActorLocation";
        case 0x016: return "camera_016";
        case 0x017: return "camera_017";
        case 0x018: return "camera_018";
        case 0x019: return "playBgm";
        case 0x01A: return "stopBgm";
        case 0x01B: return "playSong";
        case 0x01C: return "stopAllSounds";
        case 0x01D: return "stopBgmFaded";
        case 0x01E: return "talkEnd";
        case 0x01F: return "talkBegin";
        case 0x020: return "talkBegin2";
        case 0x021: return "talkClose";
        case 0x022: return "talkDisplay";
        case 0x023: return "talkDisplay";
        case 0x024: return "talkDisplay";
        case 0x025: return "talkDisplay";
        case 0x026: return "talkDisplay";
        case 0x027: return "talkDisplay";
        case 0x028: return "talkDisplay";
        case 0x029: return "talkDisplay";
        case 0x02D: return "talk_02D";
        case 0x030: return "talk_030";
        case 0x031: return "talk_031";
        case 0x034: return "func034";
        case 0x035: return "func035";
        case 0x037: return "func037";
        case 0x03E: return "func03E";
        case 0x03F: return "func03F";
        case 0x040: return "func040";
        case 0x080: return "func080";
        case 0x104: return "func104";
        case 0x105: return "func105";
        case 0x106: return "func106";
        case 0x117: return "func117";
        default: return "?";
    }
}

struct ScriptBlob {
    bool ok = false;
    std::vector<uint8_t> code;
    std::vector<uint8_t> jump;
    std::vector<uint8_t> str;
};

ScriptBlob splitRiff(const Rom& rom, uint32_t address) {
    ScriptBlob blob;
    if (!rom.rangeOk(address, 8)) return blob;
    size_t offset = address - kRomBase;
    if (std::memcmp(rom.data() + offset, "RIFF", 4) != 0) return blob;
    uint32_t size = rom.u32(offset + 4);
    size_t pos = offset + 8;
    if (pos + 4 > rom.size() || std::memcmp(rom.data() + pos, "SCR ", 4) != 0) return blob;
    pos += 4;

    size_t end = std::min<size_t>(offset + 8 + static_cast<size_t>(size), rom.size());
    blob.ok = true;
    while (pos < end && pos + 8 <= rom.size()) {
        char tag[5] = {0, 0, 0, 0, 0};
        std::memcpy(tag, rom.data() + pos, 4);
        uint32_t length = rom.u32(pos + 4);
        size_t data = pos + 8;
        if (data > rom.size()) break;
        size_t available = std::min<size_t>(length, rom.size() - data);
        if (std::strcmp(tag, "CODE") == 0) {
            blob.code.assign(rom.data() + data, rom.data() + data + available);
        } else if (std::strcmp(tag, "JUMP") == 0) {
            blob.jump.assign(rom.data() + data, rom.data() + data + available);
        } else if (std::strcmp(tag, "STR ") == 0) {
            blob.str.assign(rom.data() + data, rom.data() + data + available);
        }
        pos = data + length + (length & 1);
    }
    return blob;
}

}  // namespace

int mapFromLocation(int location) {
    return location >= 10 ? location + 10 : location;
}

bool ScriptDatabase::locateGlyphTable(const Rom& rom) {
    if (kGlyphTableOffset + kGlyphCount * 2 > rom.size()) return false;
    const uint8_t* table = rom.data() + kGlyphTableOffset;
    uint16_t values[64];
    bool seen[65536] = {false};
    int unique = 0;
    for (int i = 0; i < 64; ++i) {
        values[i] = static_cast<uint16_t>(table[i * 2] | (table[i * 2 + 1] << 8));
        if (!seen[values[i]]) {
            seen[values[i]] = true;
            ++unique;
        }
    }
    // The CN table has thousands of distinct glyph indexes; a filler area has one.
    if (unique < 32) {
        glyphTable_.clear();
        cjk_ = false;
        return false;
    }
    glyphTable_.resize(kGlyphCount);
    for (int i = 0; i < kGlyphCount; ++i) {
        glyphTable_[i] = static_cast<uint16_t>(table[i * 2] | (table[i * 2 + 1] << 8));
    }
    cjk_ = true;
    return true;
}

void ScriptDatabase::recompute(Script& script) const {
    script.calls.clear();
    script.setMap = SetMapTarget{};
    script.switchBlocks.clear();
    disassemble(script);

    // JUMP chunk: u32 blockCount, blockCount * u32 block offsets (relative to the
    // byte right after the count); each block is u32 caseCount, u32 magic, then
    // {case, target} pairs.
    const std::vector<uint8_t>& jump = script.jumpBlob;
    if (jump.size() >= 4) {
        uint32_t blockCount = readU32(jump.data());
        if (blockCount > 0 && blockCount <= 64 && 4 + blockCount * 4 <= jump.size()) {
            for (uint32_t i = 0; i < blockCount; ++i) {
                uint32_t blockOffset = 4 + readU32(jump.data() + 4 + i * 4);
                SwitchBlock block;
                if (blockOffset + 8 <= jump.size()) {
                    uint32_t caseCount = readU32(jump.data() + blockOffset);
                    if (caseCount <= 512 &&
                        blockOffset + 8 + static_cast<size_t>(caseCount) * 8 <= jump.size()) {
                        for (uint32_t k = 0; k < caseCount; ++k) {
                            const uint8_t* entry = jump.data() + blockOffset + 8 + k * 8;
                            SwitchCase item;
                            item.value = readU32(entry);
                            item.target = readU32(entry + 4);
                            block.cases.push_back(item);
                        }
                    }
                }
                script.switchBlocks.push_back(block);
            }
        }
    }

    std::vector<bool> boundary(script.code.size() + 1, false);
    for (const Instruction& ins : script.instructions) {
        if (ins.offset < boundary.size()) boundary[ins.offset] = true;
    }
    boundary[script.code.size()] = true;
    for (SwitchBlock& block : script.switchBlocks) {
        block.targetsValid = !block.cases.empty();
        for (const SwitchCase& item : block.cases) {
            if (item.target >= boundary.size() || !boundary[item.target]) {
                block.targetsValid = false;
            }
        }
    }

    std::vector<uint32_t> args;
    for (const Instruction& ins : script.instructions) {
        if (ins.opcode == 0x23 || ins.opcode == 0x22) {
            args.push_back(ins.operand);
        } else if (ins.opcode == 0x21) {
            uint32_t arity = funcArity(ins.funcId);
            std::vector<uint32_t> callArgs;
            if (arity != 0xFFFFFFFFu) {
                if (args.size() >= arity) {
                    callArgs.assign(args.end() - arity, args.end());
                } else {
                    callArgs = args;
                }
            } else {
                if (args.size() > 4) {
                    callArgs.assign(args.end() - 4, args.end());
                } else {
                    callArgs = args;
                }
            }
            script.calls.push_back(CallSite{ins.offset, ins.funcId, callArgs});
            args.clear();
        } else if (ins.opcode >= 0x18 && ins.opcode <= 0x1E) {
            args.clear();
        }
    }

    for (const CallSite& call : script.calls) {
        if (call.funcId == 0x016 && call.args.size() >= 3) {
            script.setMap.present = true;
            script.setMap.offset = call.offset;
            script.setMap.location = static_cast<int>(call.args[0]);
            script.setMap.x = static_cast<int>(call.args[1]);
            script.setMap.y = static_cast<int>(call.args[2]);
            script.setMap.map = mapFromLocation(script.setMap.location);
            break;
        }
    }
}

void ScriptDatabase::reparse(Script& script) const { recompute(script); }

void ScriptDatabase::load(const Rom& rom, const ScriptInfo& table) {
    table_ = table;
    scripts_.clear();
    locateGlyphTable(rom);
    if (!table.found) return;

    scripts_.resize(static_cast<size_t>(table.count));
    for (int index = 1; index < table.count; ++index) {
        Script& script = scripts_[static_cast<size_t>(index)];
        script.index = index;
        script.eventId = static_cast<uint16_t>(index * 2);
        size_t entryOffset = table.table - kRomBase + static_cast<size_t>(index) * 4;
        if (entryOffset + 4 > rom.size()) continue;
        uint32_t address = rom.u32(entryOffset);
        script.address = address;
        if (address == 0) continue;  // empty slot
        if (!rom.rangeOk(address, 12)) {
            script.error = "pointer outside ROM";
            continue;
        }
        ScriptBlob blob = splitRiff(rom, address);
        if (!blob.ok) {
            script.error = "not a RIFF/SCR blob";
            continue;
        }
        if (blob.code.size() < 5) {
            script.error = "CODE chunk too small";
            continue;
        }
        script.code.assign(blob.code.begin() + 4, blob.code.end());
        script.ok = true;

        // Reference behaviour: decode straight from payload + 8.
        if (blob.str.size() > 8) {
            script.hasStr = true;
            script.firstText = decodeText(blob.str.data() + 8, blob.str.size() - 8);
        }

        script.strBlob = blob.str;
        // Proper string table: count, offsets, then the data.
        if (blob.str.size() >= 12) {
            uint32_t count = readU32(blob.str.data());
            size_t base = 4 + static_cast<size_t>(count) * 4;
            script.strBase = static_cast<uint32_t>(base);
            script.strOffsets.clear();
            for (uint32_t i = 0; i < count && 4 + i * 4 + 4 <= blob.str.size(); ++i) {
                script.strOffsets.push_back(readU32(blob.str.data() + 4 + i * 4));
            }
            if (count > 0 && count < 4096 && base <= blob.str.size()) {
                for (uint32_t i = 0; i < count; ++i) {
                    uint32_t start = readU32(blob.str.data() + 4 + i * 4);
                    uint32_t stop = (i + 1 < count) ? readU32(blob.str.data() + 4 + (i + 1) * 4)
                                                    : static_cast<uint32_t>(blob.str.size() - base);
                    size_t from = base + start;
                    size_t to = base + stop;
                    if (from > blob.str.size() || to > blob.str.size() || to < from) continue;
                    script.texts.push_back(decodeText(blob.str.data() + from, to - from));
                }
            }
        }

        script.jumpBlob = blob.jump;
        if (rom.rangeOk(address, 8)) script.riffSize = rom.u32at(address + 4);
        recompute(script);
    }
}

void ScriptDatabase::disassemble(Script& script) const {
    script.instructions.clear();
    script.truncated = false;
    size_t position = 0;
    while (position < script.code.size()) {
        uint8_t raw = script.code[position];
        uint8_t opcode = raw & 0x7F;
        size_t size = opSize(opcode);
        if (position + size > script.code.size()) {
            script.truncated = true;
            break;
        }
        Instruction instruction;
        instruction.offset = static_cast<uint32_t>(position);
        instruction.opcode = opcode;
        instruction.relative = (raw & 0x80) != 0;
        const uint8_t* operands = script.code.data() + position + 1;
        switch (opcode) {
            case 0x21:
                instruction.funcId = readU32(operands);
                instruction.operand = instruction.funcId;
                instruction.funcName = funcName(instruction.funcId, false);
                break;
            case 0x22:
                instruction.operand = readU16(operands);
                break;
            case 0x18:
            case 0x19:
            case 0x1A:
            case 0x1B:
            case 0x1C:
            case 0x1D:
            case 0x1E:
                instruction.operand = readU32(operands);
                break;
            case 0x13:
            case 0x14:
            case 0x17:
            case 0x24:
                instruction.operand = readU32(operands);
                break;
            case 0x23:
                instruction.operand = operands[0];
                break;
            default:
                break;
        }
        script.instructions.push_back(instruction);
        position += size;
    }
}

// Byte-for-byte reproduction of analysis/events_all.txt + events_summary.txt:
// those files were produced with pushm/popm/push read as 2-byte instructions.
void walkLegacy(const std::vector<uint8_t>& code, std::vector<Instruction>* outInstructions,
                std::vector<CallSite>* outCalls) {
    std::vector<uint32_t> args;
    size_t position = 0;
    while (position < code.size()) {
        uint8_t raw = code[position];
        uint8_t opcode = raw & 0x7F;
        size_t size = opSizeLegacy(opcode);
        if (position + size > code.size()) break;
        Instruction instruction;
        instruction.offset = static_cast<uint32_t>(position);
        instruction.opcode = opcode;
        instruction.relative = (raw & 0x80) != 0;
        const uint8_t* operands = code.data() + position + 1;
        switch (opcode) {
            case 0x21:
                instruction.funcId = readU32(operands);
                instruction.operand = instruction.funcId;
                break;
            case 0x22:
                instruction.operand = readU16(operands);
                break;
            case 0x18:
            case 0x19:
            case 0x1A:
            case 0x1B:
            case 0x1C:
            case 0x1D:
            case 0x1E:
                instruction.operand = readU32(operands);
                break;
            case 0x13:
            case 0x14:
            case 0x17:
            case 0x24:
            case 0x23:
                instruction.operand = operands[0];
                break;
            default:
                break;
        }
        if (outInstructions) outInstructions->push_back(instruction);

        if (opcode == 0x23 || opcode == 0x22) {
            args.push_back(instruction.operand);
        } else if (opcode == 0x21) {
            uint32_t arity = 0xFFFFFFFFu;
            switch (instruction.funcId) {
                case 0x016: arity = 3; break;
                case 0x017: arity = 3; break;
                case 0x07C: arity = 1; break;
                default: break;
            }
            std::vector<uint32_t> callArgs;
            if (arity != 0xFFFFFFFFu) {
                if (args.size() >= arity) callArgs.assign(args.end() - arity, args.end());
                else callArgs = args;
            } else if (args.size() > 4) {
                callArgs.assign(args.end() - 4, args.end());
            } else {
                callArgs = args;
            }
            if (outCalls) outCalls->push_back(CallSite{instruction.offset, instruction.funcId, callArgs});
            args.clear();
        } else if (opcode >= 0x18 && opcode <= 0x1E) {
            args.clear();
        }
        position += size;
    }
}

uint32_t ScriptDatabase::funcArity(uint32_t funcId) const {
    // Only these three functions have an argument count that cannot be inferred
    // from the preceding pushes; everything else uses the "last 4 pushes" rule,
    // matching the reference generator.
    switch (funcId) {
        case 0x016: return 3;
        case 0x017: return 3;
        case 0x07C: return 1;
        default: return 0xFFFFFFFFu;
    }
}

const char* ScriptDatabase::funcName(uint32_t funcId, bool summaryMode) const {
    if (summaryMode) return summaryName(funcId);
    // Stage 2: 0x016 is the map switch (see MAP_EDITOR_PROMPT_STAGE2.md 1.6).
    if (funcId == 0x016) return "SET_MAP";
    const auto& map = funcDefs();
    auto it = map.find(funcId);
    if (it != map.end()) return it->second->name;
    return "?";
}

const Script* ScriptDatabase::at(int index) const {
    if (index < 0 || index >= static_cast<int>(scripts_.size())) return nullptr;
    const Script& script = scripts_[static_cast<size_t>(index)];
    return script.ok ? &script : nullptr;
}

Script* ScriptDatabase::mutableAt(int index) {
    if (index < 0 || index >= static_cast<int>(scripts_.size())) return nullptr;
    return &scripts_[static_cast<size_t>(index)];
}

const Script* ScriptDatabase::forEventId(uint16_t eventId) const {
    if (eventId == 0 || (eventId & 1) != 0) return nullptr;
    return at(eventId / 2);
}

std::string ScriptDatabase::decodeText(const uint8_t* data, size_t size) const {
    std::string out;
    const auto& texts = glyphTexts();
    size_t i = 0;
    while (i < size) {
        uint8_t byte = data[i];
        if (byte == 0x05 && i + 1 < size && data[i + 1] == 0) break;
        if (byte == 0x0D) {
            out += '/';
            ++i;
            continue;
        }
        if (byte == 0x0A) {
            ++i;
            continue;
        }
        if (byte == 0xFF && i + 1 < size) {  // control code (0xFF prefix)
            uint8_t code = data[i + 1];
            switch (code) {
                // FF xx 是文本参数槽：名字类 + 日期类 + 婚后称呼（stage 8 addendum）
                case 0x21: out += "[player_name]"; break;
                case 0x22: out += "[horse_name]"; break;
                case 0x23: out += "[dog_name]"; break;
                case 0x24: out += "[farm_name]"; break;
                // 25-28 are reused numeric slots: dates (year/season/day/weekday),
                // clock texts (hour/minute) and animal events fill them differently
                case 0x25: out += "[slot25]"; break;
                case 0x26: out += "[slot26]"; break;
                case 0x27: out += "[slot27]"; break;
                case 0x28: out += "[slot28]"; break;
                case 0x29: out += "[nickname]"; break;
                case 0x2A: out += "[person_name]"; break;
                case 0x2B: out += "[other_farm_name]"; break;
                case 0x2C: out += "[other_farm_owner]"; break;
                case 0x2D: out += "[other_farm_owner2]"; break;
                default: {
                    char marker[16];
                    std::snprintf(marker, sizeof(marker), "[ctrl %02X]", code);
                    out += marker;
                    break;
                }
            }
            if (false) {
                char marker[16];
                std::snprintf(marker, sizeof(marker), "[ctrl %02X]", code);
                out += marker;
            }
            i += 2;
            continue;
        }
        if (byte < 0x81) {
            if (byte >= 32 && byte < 127) out += static_cast<char>(byte);
            ++i;
            continue;
        }
        if (i + 1 >= size) break;
        int key = -1;
        uint8_t hi = byte;
        uint8_t lo = data[i + 1];
        if (hi >= 0x81 && hi <= 0x9F) {
            key = (hi - 0x81) * 189 + (lo - 0x40);
        } else if (hi >= 0xE0 && hi <= 0xEA) {
            key = (hi - 0xC1) * 189 + (lo - 0x40);
        }
        if (key >= 0 && key < kGlyphCount && cjk_) {
            uint16_t glyph = glyphTable_[static_cast<size_t>(key)];
            if (glyph == 0xFFFF) {
                out += '?';
            } else {
                auto it = texts.find(glyph);
                out += (it != texts.end()) ? it->second : "?";
            }
        } else {
            out += '?';
        }
        i += 2;
    }
    return out;
}


namespace {

// Decodes one UTF-8 code point; returns the byte length (0 on error).
size_t utf8Next(const std::string& text, size_t index, uint32_t& code) {
    if (index >= text.size()) return 0;
    unsigned char first = static_cast<unsigned char>(text[index]);
    if (first < 0x80) {
        code = first;
        return 1;
    }
    int extra = 0;
    if ((first & 0xE0) == 0xC0) {
        code = first & 0x1F;
        extra = 1;
    } else if ((first & 0xF0) == 0xE0) {
        code = first & 0x0F;
        extra = 2;
    } else if ((first & 0xF8) == 0xF0) {
        code = first & 0x07;
        extra = 3;
    } else {
        return 0;
    }
    if (index + static_cast<size_t>(extra) >= text.size()) return 0;
    for (int i = 1; i <= extra; ++i) {
        unsigned char next = static_cast<unsigned char>(text[index + static_cast<size_t>(i)]);
        if ((next & 0xC0) != 0x80) return 0;
        code = (code << 6) | (next & 0x3F);
    }
    return static_cast<size_t>(extra) + 1;
}

}  // namespace

bool ScriptDatabase::encodeText(const std::string& utf8, std::vector<uint8_t>& out,
                                std::string& error) const {
    out.clear();
    if (!cjk_) {
        error = "该 ROM 没有中文字形表";
        return false;
    }
    const auto& texts = glyphTexts();
    // glyph index -> SJIS key (first occurrence wins)
    std::unordered_map<uint16_t, int> glyphToKey;
    for (int key = 0; key < kGlyphCount; ++key) {
        uint16_t glyph = glyphTable_[static_cast<size_t>(key)];
        if (glyph == 0xFFFF) continue;
        if (glyphToKey.count(glyph) == 0) glyphToKey[glyph] = key;
    }
    // UTF-8 char -> glyph index
    std::unordered_map<std::string, uint16_t> textToGlyph;
    for (const auto& entry : texts) {
        if (textToGlyph.count(entry.second) == 0) textToGlyph[entry.second] = entry.first;
    }

    size_t index = 0;
    while (index < utf8.size()) {
        uint32_t code = 0;
        size_t length = utf8Next(utf8, index, code);
        if (length == 0) {
            error = "文本不是合法的 UTF-8";
            return false;
        }
        if (code == '/') {
            out.push_back(0x0D);
            index += length;
            continue;
        }
        if (code >= 32 && code < 127) {
            out.push_back(static_cast<uint8_t>(code));
            index += length;
            continue;
        }
        std::string glyphText = utf8.substr(index, length);
        auto it = textToGlyph.find(glyphText);
        if (it == textToGlyph.end()) {
            error = "字形表里找不到这个字符: " + glyphText;
            return false;
        }
        auto keyIt = glyphToKey.find(it->second);
        if (keyIt == glyphToKey.end()) {
            error = "该字符没有对应的编码";
            return false;
        }
        int key = keyIt->second;
        int hiIndex = key / 189;
        int lo = 0x40 + (key % 189);
        int hi = (hiIndex < 0x1F) ? (0x81 + hiIndex) : (0xC1 + hiIndex);
        if (hi < 0x81 || hi > 0xFF || lo < 0x40 || lo > 0xFF) {
            error = "字符编码越界";
            return false;
        }
        out.push_back(static_cast<uint8_t>(hi));
        out.push_back(static_cast<uint8_t>(lo));
        index += length;
    }
    return true;
}

bool ScriptDatabase::setTextContent(Script& script, int textIndex, const std::string& utf8,
                                    std::string& error) const {
    if (textIndex < 0 || textIndex >= static_cast<int>(script.strOffsets.size())) {
        error = "字符串索引越界";
        return false;
    }
    uint32_t start = script.strOffsets[static_cast<size_t>(textIndex)];
    uint32_t stop;
    if (textIndex + 1 < static_cast<int>(script.strOffsets.size())) {
        stop = script.strOffsets[static_cast<size_t>(textIndex + 1)];
    } else {
        if (script.strBase > script.strBlob.size()) {
            error = "STR 块结构无效";
            return false;
        }
        stop = static_cast<uint32_t>(script.strBlob.size() - script.strBase);
    }
    if (stop < start || script.strBase + stop > script.strBlob.size()) {
        error = "STR 块偏移无效";
        return false;
    }
    size_t available = stop - start;
    std::vector<uint8_t> encoded;
    if (!encodeText(utf8, encoded, error)) return false;
    // terminator 05 00 counts towards the length
    if (encoded.size() + 2 > available) {
        error = "文本变长 " + std::to_string(encoded.size() + 2) + " 字节，可用空间只有 " +
                std::to_string(available) + " 字节（缩短文本后重试）";
        return false;
    }
    size_t base = script.strBase + start;
    std::fill(script.strBlob.begin() + static_cast<long>(base),
              script.strBlob.begin() + static_cast<long>(base + available), 0xFF);
    std::copy(encoded.begin(), encoded.end(), script.strBlob.begin() + static_cast<long>(base));
    script.strBlob[base + encoded.size()] = 0x05;
    script.strBlob[base + encoded.size() + 1] = 0x00;
    if (textIndex < static_cast<int>(script.texts.size())) {
        script.texts[static_cast<size_t>(textIndex)] = utf8;
    }
    return true;
}

void ScriptDatabase::renderSummary(std::string& out) const {
    char line[512];
    // Same as Python's '\n'.join(lines): no trailing newline after the last entry.
    auto addLine = [&out](const std::string& text) {
        if (!out.empty()) out += '\n';
        out += text;
    };
    for (size_t i = 1; i < scripts_.size(); ++i) {
        const Script& script = scripts_[i];
        if (!script.ok) continue;
        std::snprintf(line, sizeof(line), "#%-5d ev0x%04X  0x%08X", script.index, script.eventId,
                      script.address);
        addLine(line);
        if (!script.firstText.empty()) {
            addLine("   文本: " + script.firstText);
        }
        std::vector<CallSite> legacyCalls;
        walkLegacy(script.code, nullptr, &legacyCalls);
        for (const CallSite& call : legacyCalls) {
            std::string args = call.args.empty() ? std::string() : tupleRepr(call.args);
            if (call.funcId == 0x016 && !call.args.empty()) {
                args += "   → 地图 " + std::to_string(mapFromLocation(static_cast<int>(call.args[0])));
            }
            std::snprintf(line, sizeof(line), "   call 0x%03X %-16s ", call.funcId,
                          summaryName(call.funcId));
            addLine(std::string(line) + args);
        }
        addLine("");
    }
}

void ScriptDatabase::renderDump(std::string& out) const {
    char line[512];
    const std::string rule(78, '=');
    auto addLine = [&out](const std::string& text) {
        if (!out.empty()) out += static_cast<char>(10);
        out += text;
    };
    for (size_t i = 1; i < scripts_.size(); ++i) {
        const Script& script = scripts_[i];
        if (!script.ok) continue;
        addLine(rule);
        std::snprintf(line, sizeof(line), "脚本 #%-5d 事件 0x%04X   地址 0x%08X   CODE %d 字节",
                      script.index, script.eventId, script.address,
                      static_cast<int>(script.code.size() + 4));
        addLine(line);
        addLine(rule);
        if (script.hasStr) {
            addLine("[文本]");
            addLine("   " + script.firstText);
            addLine("");
        }
        addLine("[字节码]");
        std::vector<Instruction> legacyInstructions;
        walkLegacy(script.code, &legacyInstructions, nullptr);
        for (const Instruction& ins : legacyInstructions) {
            const char* name = dumpName(ins.funcId);
            switch (ins.opcode) {
                case 0x21:
                    std::snprintf(line, sizeof(line), "%-6u call  0x%03X %s", ins.offset, ins.funcId,
                                  name);
                    break;
                case 0x22:
                    std::snprintf(line, sizeof(line), "%-6u push16 %u%s", ins.offset, ins.operand,
                                  ins.relative ? "*" : "");
                    break;
                case 0x23:
                    std::snprintf(line, sizeof(line), "%-6u push8  %u%s", ins.offset, ins.operand,
                                  ins.relative ? "*" : "");
                    break;
                case 0x13:
                case 0x14:
                case 0x17:
                    std::snprintf(line, sizeof(line), "%-6u %-6s %u%s", ins.offset,
                                  opcodeName(ins.opcode), ins.operand, ins.relative ? "*" : "");
                    break;
                case 0x24:
                    std::snprintf(line, sizeof(line), "%-6u select %u", ins.offset, ins.operand);
                    break;
                default:
                    if (ins.opcode >= 0x18 && ins.opcode <= 0x1E) {
                        std::snprintf(line, sizeof(line), "%-6u %-6s %u", ins.offset,
                                      opcodeName(ins.opcode), ins.operand);
                    } else if (const char* op = opcodeName(ins.opcode)) {
                        std::snprintf(line, sizeof(line), "%-6u %s", ins.offset, op);
                    } else {
                        std::snprintf(line, sizeof(line), "%-6u ?%02X", ins.offset, ins.opcode);
                    }
                    break;
            }
            addLine(line);
        }
        addLine("");
    }
}

std::string ScriptDatabase::renderJson(
    const Rom& rom, uint32_t mapTableBase,
    const std::function<bool(int, int&, int&)>& resolveLoc) const {
    char address[32];
    std::string out = "{\n";
    out += "  \"rom\": \"" + jsonEscape(rom.fileName()) + "\",\n";
    out += "  \"sha1\": \"" + rom.sha1() + "\",\n";
    std::snprintf(address, sizeof(address), "0x%08X", mapTableBase);
    out += "  \"mapTable\": \"" + std::string(address) + "\",\n";
    std::snprintf(address, sizeof(address), "0x%08X", table_.table);
    out += "  \"scriptTable\": \"" + std::string(address) + "\",\n";
    out += "  \"scripts\": [";
    bool first = true;
    for (size_t i = 1; i < scripts_.size(); ++i) {
        const Script& script = scripts_[i];
        if (!script.ok) continue;
        out += first ? "\n" : ",\n";
        first = false;
        std::snprintf(address, sizeof(address), "0x%08X", script.address);
        out += "    {\"index\": " + std::to_string(script.index) +
               ", \"eventId\": " + std::to_string(script.eventId) + ", \"address\": \"" + address +
               "\", \"text\": [";
        for (size_t t = 0; t < script.texts.size(); ++t) {
            if (t) out += ", ";
            out += "\"" + jsonEscape(script.texts[t]) + "\"";
        }
        out += "]";
        if (script.setMap.present) {
            int winter = -1;
            int summer = -1;
            int mapId = script.setMap.map;
            bool seasonal = false;
            if (resolveLoc &&
                resolveLoc(script.setMap.location, winter, summer) && summer >= 0) {
                mapId = summer;
                seasonal = winter != summer;
            }
            out += ", \"setMap\": {\"location\": " + std::to_string(script.setMap.location) +
                   ", \"map\": " + std::to_string(mapId) +
                   (seasonal ? ", \"winterMap\": " + std::to_string(winter) : std::string()) +
                   ", \"x\": " + std::to_string(script.setMap.x) +
                   ", \"y\": " + std::to_string(script.setMap.y) + "}";
        }
        out += ", \"calls\": [";
        for (size_t c = 0; c < script.calls.size(); ++c) {
            const CallSite& call = script.calls[c];
            if (c) out += ", ";
            // Stage 4: prefer the measured CN names over the US/mary table.
            const char* cnName = cnFuncName(call.funcId);
            const char* name = cnName ? cnName : funcName(call.funcId, false);
            out += "{\"offset\": " + std::to_string(call.offset) +
                   ", \"func\": " + std::to_string(call.funcId) + ", \"name\": \"" +
                   jsonEscape(name) + "\", \"args\": [";
            for (size_t a = 0; a < call.args.size(); ++a) {
                if (a) out += ", ";
                out += std::to_string(call.args[a]);
            }
            out += "]}";
        }
        out += "]}";
    }
    out += "\n  ]\n}\n";
    return out;
}

}  // namespace hm
