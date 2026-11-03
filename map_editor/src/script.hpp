#pragma once

#include <cstdint>
#include <functional>
#include <string>
#include <vector>

#include "render.hpp"
#include "rom.hpp"

namespace hm {

// ---------------------------------------------------------------------------
// Event script VM (see ref/FOMT-DOC-master/EventScripts.txt)
// ---------------------------------------------------------------------------

struct Instruction {
    uint32_t offset = 0;
    uint8_t opcode = 0;
    bool relative = false;   // bit 7 of the opcode byte
    uint32_t operand = 0;
    uint32_t funcId = 0;     // for call
    const char* funcName = nullptr;
};

struct CallSite {
    uint32_t offset = 0;
    uint32_t funcId = 0;
    std::vector<uint32_t> args;
};

struct SetMapTarget {
    bool present = false;
    uint32_t offset = 0;
    int location = 0;
    int x = 0;
    int y = 0;
    int map = 0;             // resolved map table id
};

// Jump table entry: one switch case.
struct SwitchCase {
    uint32_t value = 0;   // case value
    uint32_t target = 0;  // bytecode offset
};

struct SwitchBlock {
    std::vector<SwitchCase> cases;
    bool targetsValid = false;  // every target lands on an instruction boundary
};

struct Script {
    int index = 0;
    uint16_t eventId = 0;
    uint32_t address = 0;
    bool ok = false;
    std::string error;
    std::vector<uint8_t> code;         // bytecode after the u32 length prefix
    bool hasStr = false;               // STR chunk longer than its 8-byte header
    std::string firstText;             // decode(STR + 8) — matches the reference dumps
    std::vector<std::string> texts;    // properly split strings (count + offset table)
    std::vector<SwitchBlock> switchBlocks;  // JUMP chunk, one block per switch instruction
    std::vector<uint8_t> jumpBlob;          // raw JUMP chunk payload
    uint32_t riffSize = 0;                  // RIFF size field (== total script length)
    std::vector<uint8_t> strBlob;           // raw STR chunk payload
    std::vector<uint32_t> strOffsets;       // per-string offset (relative to strBase)
    uint32_t strBase = 0;                   // 4 + count*4
    std::vector<Instruction> instructions;
    std::vector<CallSite> calls;
    SetMapTarget setMap;
    bool truncated = false;
};

// indoor maps are location + 10 (verified: 12->22, 15->25, 19->29, 21->31)
int mapFromLocation(int location);

class ScriptDatabase {
public:
    void load(const Rom& rom, const ScriptInfo& table);

    bool loaded() const { return !scripts_.empty(); }
    bool cjkSupported() const { return cjk_; }
    const ScriptInfo& table() const { return table_; }
    const std::vector<Script>& scripts() const { return scripts_; }

    // scripts_[0] is a placeholder so indexes match eventId / 2.
    const Script* at(int index) const;
    Script* mutableAt(int index);   // stage 6: in-memory script editing
    // Re-runs disassembly and the derived data (calls, setMap, switch targets)
    // after the bytecode was patched in place.
    void reparse(Script& script) const;

    // Text editing (stage 6A section 2): encode UTF-8 back to the game's
    // Shift-JIS style glyph codes and patch the STR block in place.
    bool encodeText(const std::string& utf8, std::vector<uint8_t>& out, std::string& error) const;
    bool setTextContent(Script& script, int textIndex, const std::string& utf8,
                        std::string& error) const;
    const Script* forEventId(uint16_t eventId) const;

    // Validation renderers: reproduce analysis/events_summary.txt and
    // analysis/events_all.txt byte for byte.
    void renderSummary(std::string& out) const;
    void renderDump(std::string& out) const;

    // JSON export (stage 2, section 2.5). `resolveLoc` turns a SET_MAP location
    // into the real (winter, summer) map ids; without it the stage-2 approximation
    // (location + 10 for indoor) is used.
    std::string renderJson(
        const Rom& rom, uint32_t mapTableBase,
        const std::function<bool(int, int&, int&)>& resolveLoc = {}) const;

    std::string decodeText(const uint8_t* data, size_t size) const;

private:
    void disassemble(Script& script) const;
    void recompute(Script& script) const;
    uint32_t funcArity(uint32_t funcId) const;  // 0xFFFFFFFF when unknown
    const char* funcName(uint32_t funcId, bool summaryMode) const;
    bool locateGlyphTable(const Rom& rom);

    ScriptInfo table_;
    std::vector<Script> scripts_;
    std::vector<uint16_t> glyphTable_;  // 7850 entries
    bool cjk_ = false;
};

}  // namespace hm
