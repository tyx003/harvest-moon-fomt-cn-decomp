#pragma once

#include <cstdint>
#include <string>
#include <vector>

#include "render.hpp"
#include "script.hpp"

namespace hm {

// Chinese build script function ids (measured, see MAP_EDITOR_PROMPT_STAGE4.md).
// The CN numbering differs from the US EventScripts.txt/mary table.
const char* cnFuncName(uint32_t id);
int cnFuncArity(uint32_t id);  // -1 when unknown

struct ReadableLine {
    enum Kind { Statement = 0, Condition = 1, Label = 2, Comment = 3, Branch = 4 };
    uint32_t offset = 0;
    int indent = 0;
    int kind = Statement;
    std::string text;
};

struct DialogueLine {
    uint32_t offset = 0;
    int speaker = -1;
    int portrait = -1;
    std::string text;
};

struct ReadableScript {
    bool ok = false;
    std::string error;
    std::vector<ReadableLine> lines;
    std::vector<DialogueLine> dialogue;
};

// Renders the script as C-like pseudo code: symbolised calls, folded boolean
// expressions, if/return blocks and inlined dialogue text.
ReadableScript renderReadable(const Script& script);

// Corrected instruction size table: pushm/popm carry a 4-byte operand.
size_t readableOpSize(uint8_t opcode);

struct DecodedIns {
    uint32_t offset = 0;
    uint8_t op = 0;
    bool relative = false;
    uint32_t operand = 0;
};

// Decodes bytecode with the corrected size table (used by the disassembly view).
std::vector<DecodedIns> decodeInstructions(const std::vector<uint8_t>& code);

}  // namespace hm
