#pragma once

#include <cstdint>
#include <string>
#include <vector>

#include "readable.hpp"
#include "rom.hpp"
#include "script.hpp"

namespace hm {

// One argument of a call: the push instruction that produced it.
struct EventArg {
    uint32_t pushOffset = 0;
    int width = 0;   // 1 (push8), 2 (push16), 4 (push32)
    uint32_t value = 0;
};

enum EventCommandKind {
    kCmdText = 0,      // talkDisplay / talkDisplayFast / talkDisplayInstant
    kCmdSpeaker,
    kCmdPortrait,
    kCmdWait,
    kCmdActorPosition,
    kCmdActorAnim,
    kCmdSetMap,
    kCmdChoice,
    kCmdEnd,
    kCmdOther,
    kCmdFade,
    kCmdPlayScript,
    kCmdDialog,
    kCmdFacing,
    kCmdHideActor,
    kCmdBgm,
    kCmdSound,
    kCmdCondition,   // folded condition (queries are consumed here)
    kCmdVarWrite,    // 0x03E: writes a state slot
};

struct EventCommand {
    EventCommandKind kind = kCmdOther;
    uint32_t callOffset = 0;   // offset of the call instruction (0 for end)
    uint32_t funcId = 0;
    std::vector<EventArg> args;
    std::string text;          // rendered line
    std::vector<std::string> options;  // choice entries
    bool editable = false;
    bool advancedOnly = false;  // B tier: only editable with the advanced switch on
    int depth = 0;              // nesting level for the structured list
};

// Builds the RPG-Maker style command list for one script.
std::vector<EventCommand> buildEventCommands(const Script& script);

// Which control the editor should use for an argument (stage 7 section 1.2).
enum ArgWidget {
    kArgNumber = 0,
    kArgActor,
    kArgPortrait,
    kArgMap,
    kArgString,
    kArgFacing,
};

ArgWidget argWidget(const EventCommand& command, int index);

// Hand-verified actor names (data_actors.inc); nullptr when the id is unnamed.
const char* cnActorName(uint32_t id);

// Sorted (id, name) list for the dropdown; unnamed ids that appear in the ROM
// are appended with an empty name.
std::vector<std::pair<uint32_t, std::string>> actorNameList();

// Editable argument count / labels for a command.
int editableArgCount(const EventCommand& command);
const char* editableArgName(const EventCommand& command, int index);
uint32_t editableArgMax(const EventCommand& command, int index);
const char* editableArgHint(const EventCommand& command, int index);

// Patches the argument value in place (bytecode length never changes).
bool applyCommandEdit(Script& script, const EventCommand& command, int argIndex, uint32_t value);

// Result of the pre-save validation (stage 7 section 4.3).
struct SaveReport {
    bool ok = false;
    std::string error;
    size_t oldSize = 0;
    size_t newSize = 0;
};

// Checks 1-5 from stage 7 section 4.3.
SaveReport validateBeforeSave(const Script& script);

// Rewrites the direction gate of an exit script (`push8 <facing>; call 0x006`).
// Returns false when the script has no such gate.
bool setScriptFacingGate(Script& script, uint8_t facing);

// Writes the (possibly edited) bytecode back into the ROM file. The CODE chunk
// keeps its length, so no other data moves.
bool saveScriptToRom(Rom& rom, const std::string& romPath, const Script& script,
                     std::string& error);

// Replaces the text of a text command (shorter or equal length only).
bool applyTextEdit(Script& script, const ScriptDatabase& db, const EventCommand& command,
                   const std::string& utf8, std::string& error);

// Validates that the bytecode still disassembles completely.
bool validateScriptCode(const Script& script, std::string& error);

}  // namespace hm
