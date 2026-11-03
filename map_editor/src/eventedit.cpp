#include "eventedit.hpp"

#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <cstring>
#include <utility>

namespace hm {
namespace {

struct ActorName {
    uint32_t id;
    const char* name;
};

#include "data_actors.inc"

int opcodeSize(uint8_t op) {
    switch (op) {
        case 0x13:
        case 0x14:
        case 0x17:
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

// Argument count of a call (stage 4 CN table + stage 6 choice table + stage 7 A tier).
int callArity(uint32_t funcId) {
    if (funcId >= 0x026 && funcId <= 0x02B) {
        switch (funcId) {
            case 0x027: return 3;
            case 0x028: return 4;
            case 0x029: return 5;
            case 0x026: return 6;
            case 0x02A: return 6;
            case 0x02B: return 7;
            default: return 0;
        }
    }
    switch (funcId) {
        case 0x002: return 4;  // setActorPosition
        case 0x005: return 2;  // setActorFacing
        case 0x00B: return 3;
        case 0x00C: return 1;
        case 0x00D: return 2;  // setActorAnim
        case 0x00F: return 1;  // disableActor
        case 0x016: return 3;  // SET_MAP
        case 0x017: return 3;
        case 0x019: return 2;  // playBgm
        case 0x01B: return 2;  // playSong
        case 0x021: return 1;  // talkDisplay
        case 0x022: return 1;
        case 0x023: return 1;
        case 0x024: return 1;
        case 0x02D: return 1;
        case 0x02C: return 1;  // speaker
        case 0x02F: return 1;  // portrait
        case 0x033: return 2;  // fadeOut
        case 0x034: return 2;  // fadeIn
        case 0x036: return 1;  // wait
        case 0x037: return 1;  // PLAY_SCRIPT
        case 0x03D: return 1;  // var_read
        case 0x03E: return 2;  // var_write
        case 0x01F: return 0;  // 准备对话框
        case 0x020: return 0;  // 显示对话框
        case 0x02E: return 0;  // 关闭说话者
        case 0x030: return 0;  // 关闭立绘
        case 0x07C: return 1;  // 读好感度
        case 0x07D: return 2;  // 好感度 +=
        case 0x07E: return 2;  // 好感度 =
        case 0x080: return 1;  // 标记已对话
        case 0x081: return 1;  // 检查标志 A
        case 0x082: return 1;  // 检查标志 B
        case 0x083: return 1;  // 检查标志 C
        case 0x072: return 0;  // 获得竹筐
        case 0x073: return 0;  // 已有竹筐
        case 0x0EC: return 0;  // 持有金钱
        case 0x0EE: return 1;  // 扣除金钱
        default: return -1;
    }
}

// Stage 7 section 6: semantic ranges on top of the push width.
struct Range {
    uint32_t max;
    const char* hint;
};

Range argRange(uint32_t funcId, int index) {
    switch (funcId) {
        case 0x02C: return {1023, "角色 0-1023"};
        case 0x02F: return {183, "立绘 0-183"};
        case 0x021:
        case 0x022:
        case 0x023:
        case 0x024:
        case 0x02D: return {4095, "字符串索引"};
        case 0x036: return {255, "帧数 0-255"};
        case 0x019: return {210, "曲目 0-210"};
        case 0x01B: return {210, "音效 0-210"};
        case 0x016:
            if (index == 0) return {65, "地图 0-65"};
            return {65535, "坐标 0-65535"};
        case 0x002:
            if (index == 0) return {1023, "角色 0-1023"};
            if (index == 3) return {3, "朝向 0-3"};
            return {4095, "坐标 0-4095"};
        case 0x005:
            if (index == 0) return {1023, "角色 0-1023"};
            return {3, "朝向 0-3"};
        case 0x00D:
            if (index == 0) return {1023, "角色 0-1023"};
            return {2550, "动画 0-2550"};
        case 0x00F: return {1023, "角色 0-1023"};
        case 0x037: return {1327, "脚本 0-1327"};
        default: return {0xFFFFFFFFu, ""};
    }
}

// Actor names come from the hand-verified table (data_actors.inc); until an id is
// in that table we render the number only.
const char* actorName(uint32_t actor) {
    for (const ActorName& entry : kActorNames) {
        if (entry.id == actor) return entry.name;
    }
    // entity ids beyond the actor table (stage 7 addendum)
    if (actor == 0x2B) return "狗";
    if (actor == 0x2C) return "马";
    if (actor >= 0x55 && actor <= 0x57) return "鸡";
    if (actor >= 0x58 && actor <= 0x5A) return "牛";
    if (actor == 0x5B) return "汉娜";
    return nullptr;
}

const char* facingName(uint32_t facing) {
    switch (facing) {
        case 0: return "下";
        case 1: return "上";
        case 2: return "左";
        case 3: return "右";
        default: return "?";
    }
}

}  // namespace

namespace {

// Text for a query that is NOT folded into a condition.
std::string queryText(uint32_t funcId, const std::vector<EventArg>& args) {
    uint32_t first = args.empty() ? 0 : args[0].value;
    char line[96];
    switch (funcId) {
        case 0x03D: std::snprintf(line, sizeof(line), "读取事件变量 %u", first); break;
        case 0x006: std::snprintf(line, sizeof(line), "读取角色 %u 的朝向", first); break;
        case 0x014: std::snprintf(line, sizeof(line), "读取角色 %u 的位置", first); break;
        case 0x013: std::snprintf(line, sizeof(line), "取反朝向 %u", first); break;
        default:
            if (funcId >= 0x07C && funcId <= 0x083) {
                std::snprintf(line, sizeof(line), "实体 %u 状态查询 %u",
                              args.size() > 0 ? args[0].value : 0,
                              args.size() > 1 ? args[1].value : 0);
            } else {
                std::snprintf(line, sizeof(line), "索引状态查询 %u", first);
            }
            break;
    }
    return line;
}

// True when the next meaningful instruction consumes a value pushed by a query.
bool consumesValue(const Script& script, size_t index) {
    for (size_t i = index + 1; i < script.instructions.size() && i < index + 3; ++i) {
        uint8_t op = script.instructions[i].opcode;
        if (op == 0x12 || op == 0x0C || op == 0x0D) return true;               // cmp/and/or
        if (op >= 0x18 && op <= 0x1E) return true;                             // branch
        if (op == 0x07 || op == 0x08 || op == 0x09 || op == 0x0A || op == 0x0B) return true;
        if (op == 0x23 || op == 0x22 || op == 0x17 || op == 0x13) continue;    // another operand
        break;
    }
    return false;
}

}  // namespace

namespace {

// Turns one readable-renderer line into the RM style row (stage 7 example).
// Returns an empty string when the line should not appear as its own row.
std::string translateConditionLine(const std::string& text) {
    if (text == "}" || text == "{") return "";
    if (text.rfind("goto ", 0) == 0) return "";
    if (text == "return;") return "结束";
    if (text == "} else {") return "否则";
    for (const char* prefix : {"talkDisplay(", "talkDisplayFast(", "talkDisplayInstant("}) {
        if (text.rfind(prefix, 0) != 0) continue;
        size_t close = text.find(')', std::strlen(prefix));
        if (close == std::string::npos) break;
        std::string index = text.substr(std::strlen(prefix), close - std::strlen(prefix));
        size_t quote = text.find("「");
        std::string content = quote == std::string::npos ? "" : text.substr(quote);
        return "显示文本 [" + index + "] " + content;
    }
    // long guard chains: compress the || chain of event-variable terms
    if (text.find("||") != std::string::npos && text.find("事件变量") != std::string::npos) {
        std::vector<long> values;
        size_t pos = 0;
        while (pos < text.size()) {
            size_t at = text.find("事件变量", pos);
            if (at == std::string::npos) break;
            size_t digits = at + std::strlen("事件变量");
            values.push_back(std::strtol(text.c_str() + digits, nullptr, 10));
            pos = digits;
        }
        if (values.size() >= 8) {
            char summary[192];
            std::snprintf(summary, sizeof(summary),
                          "[守卫] %zu 项事件变量检查，任一成立则结束（默认折叠；%ld, %ld, %ld … %ld）",
                          values.size(), values.front(), values[1], values[2], values.back());
            return summary;
        }
    }
    if (text.rfind("if (", 0) == 0) {
        const std::string tailReturn = ") return;";
        const std::string tailBlock = ") {";
        if (text.size() > tailReturn.size() &&
            text.compare(text.size() - tailReturn.size(), tailReturn.size(), tailReturn) == 0) {
            std::string cond = text.substr(4, text.size() - 4 - tailReturn.size());
            return "如果 (" + cond + ") 则 结束";
        }
        if (text.size() > tailBlock.size() &&
            text.compare(text.size() - tailBlock.size(), tailBlock.size(), tailBlock) == 0) {
            std::string cond = text.substr(4, text.size() - 4 - tailBlock.size());
            return "如果 (" + cond + ") 则";
        }
    }
    if (text.rfind("switch (", 0) == 0) {
        std::string inner = text.substr(8);
        // strip the trailing ") {" of "switch (vN) {"
        size_t close = inner.rfind(")");
        if (close != std::string::npos) inner = inner.substr(0, close);
        while (!inner.empty() && inner.back() == ' ') inner.pop_back();
        return "多路分支 " + inner;
    }
    return text;
}

}  // namespace

// Empty events compile to `end` plus padding nops; they are not worth listing.
bool isEmptyEvent(const Script& script) {
    for (const Instruction& ins : script.instructions) {
        if (ins.opcode != 0x20 && ins.opcode != 0x00) return false;
    }
    return true;
}

std::vector<EventCommand> buildEventCommands(const Script& script) {
    std::vector<EventCommand> commands;
    if (isEmptyEvent(script)) {
        EventCommand placeholder;
        placeholder.kind = kCmdEnd;
        placeholder.text = "（空事件，无指令）";
        commands.push_back(placeholder);
        return commands;
    }
    const std::vector<Instruction>& instructions = script.instructions;

    // Conditions come from the readable renderer, so both panels show the same text.
    ReadableScript readable = renderReadable(script);
    std::map<uint32_t, std::string> conditionRows;   // offset -> translated text
    std::map<uint32_t, int> indentRows;              // offset -> nesting depth
    for (const ReadableLine& line : readable.lines) {
        if (line.kind == ReadableLine::Label || line.kind == ReadableLine::Comment) continue;
        if (indentRows.find(line.offset) == indentRows.end()) {
            indentRows[line.offset] = line.indent;
        }
        if (line.kind != ReadableLine::Condition && line.kind != ReadableLine::Branch) continue;
        std::string text = translateConditionLine(line.text);
        if (text.empty()) continue;
        if (conditionRows.find(line.offset) == conditionRows.end()) {
            conditionRows[line.offset] = text;
        }
    }

    for (size_t index = 0; index < instructions.size(); ++index) {
        const Instruction& ins = instructions[index];

        // folded condition: one row instead of the query/cmp/and machinery
        if (ins.opcode >= 0x18 && ins.opcode <= 0x1E) {
            auto it = conditionRows.find(ins.offset);
            if (it != conditionRows.end() && it->second.rfind("goto ", 0) != 0) {
                EventCommand command;
                command.kind = kCmdCondition;
                command.callOffset = ins.offset;
                command.text = it->second;
                command.depth = 0;
                commands.push_back(command);
            }
            continue;
        }
        if (ins.opcode == 0x24) {  // switch
            auto it = conditionRows.find(ins.offset);
            if (it != conditionRows.end()) {
                EventCommand command;
                command.kind = kCmdCondition;
                command.callOffset = ins.offset;
                command.text = it->second;
                command.depth = 0;
                commands.push_back(command);
            }
            continue;
        }

        if (ins.opcode == 0x20) {  // end
            EventCommand command;
            command.kind = kCmdEnd;
            command.callOffset = ins.offset;
            command.text = "结束";
            commands.push_back(command);
            continue;
        }
        if (ins.opcode != 0x21) continue;

        uint32_t funcId = ins.funcId;
        EventCommand command;
        command.callOffset = ins.offset;
        command.funcId = funcId;

        // choice menu? `call, equ, disc, pushv, jmp -> switch` (stage 8 section 5.3)
        if (index + 4 < instructions.size() && instructions[index + 1].opcode == 0x01 &&
            instructions[index + 2].opcode == 0x16 && instructions[index + 3].opcode == 0x13 &&
            instructions[index + 4].opcode == 0x18) {
            int pushCount = 0;
            for (size_t k = index; k > 0; --k) {
                uint8_t op = instructions[k - 1].opcode;
                if (op == 0x23 || op == 0x22 || op == 0x17) {
                    ++pushCount;
                    continue;
                }
                break;
            }
            int options = pushCount - (funcId == 0x024 ? 2 : 1);
            if (options >= 1) {
                command.kind = kCmdChoice;
                char label[64];
                std::snprintf(label, sizeof(label), "选择肢 (%d 项)", options);
                command.text = label;
                commands.push_back(command);
                continue;
            }
        }

        bool variableArg = false;
        int arity = callArity(funcId);
        if (arity > 0) {
            std::vector<EventArg> args;
            size_t back = index;
            bool ok = true;
            for (int k = 0; k < arity; ++k) {
                if (back == 0) {
                    ok = false;
                    break;
                }
                --back;
                const Instruction& push = instructions[back];
                EventArg arg;
                arg.pushOffset = push.offset;
                if (push.opcode == 0x23) {
                    arg.width = 1;
                } else if (push.opcode == 0x22) {
                    arg.width = 2;
                } else if (push.opcode == 0x17) {
                    arg.width = 4;
                } else if (push.opcode == 0x13) {
                    arg.width = 0;
                    variableArg = true;
                } else {
                    ok = false;
                    break;
                }
                arg.value = push.operand;
                args.insert(args.begin(), arg);
            }
            if (ok) command.args = args;
        }

        // mem[slot] = var(idx): the compiler copies a state slot into scratch
        // memory. One row, same naming as the pseudo code.
        if (funcId == 0x03D && index >= 2 && index + 1 < instructions.size() &&
            instructions[index + 1].opcode == 0x01 && instructions[index - 2].opcode == 0x23 &&
            (instructions[index - 1].opcode == 0x23 || instructions[index - 1].opcode == 0x22)) {
            char copy[96];
            std::snprintf(copy, sizeof(copy), "mem[%u] = 事件变量%u",
                          instructions[index - 2].operand, instructions[index - 1].operand);
            command.kind = kCmdOther;
            command.text = copy;
            command.callOffset = instructions[index - 2].offset;  // match the readable line
            commands.push_back(command);
            continue;
        }

        // a call whose value is consumed by cmp/and/or/branch is a query: fold it
        // into that condition instead of giving it its own row
        if (consumesValue(script, index)) continue;

        char line[320];
        switch (funcId) {
            case 0x01F:
                command.kind = kCmdDialog;
                std::snprintf(line, sizeof(line), "准备对话框");
                break;
            case 0x020:
                command.kind = kCmdDialog;
                std::snprintf(line, sizeof(line), "显示对话框");
                break;
            case 0x02E:
                command.kind = kCmdDialog;
                std::snprintf(line, sizeof(line), "关闭说话者");
                break;
            case 0x030:
                command.kind = kCmdDialog;
                std::snprintf(line, sizeof(line), "关闭立绘");
                break;
            case 0x03E: {
                command.kind = kCmdVarWrite;
                std::snprintf(line, sizeof(line), "写入事件变量 %u = %u",
                              command.args.size() > 0 ? command.args[0].value : 0,
                              command.args.size() > 1 ? command.args[1].value : 0);
                break;
            }
            case 0x03D:
            case 0x006:
            case 0x013:
            case 0x014: {
                command.kind = kCmdOther;
                std::string text = queryText(funcId, command.args);
                std::snprintf(line, sizeof(line), "%s  // 只读", text.c_str());
                break;
            }
            case 0x021:
            case 0x022:
            case 0x023:
            case 0x024:
            case 0x02D: {
                command.kind = kCmdText;
                uint32_t textIndex = command.args.empty() ? 0 : command.args[0].value;
                std::string text =
                    textIndex < script.texts.size() ? script.texts[textIndex] : std::string("<越界>");
                const char* suffix = "";
                if (funcId == 0x022) suffix = "（慢）";
                else if (funcId == 0x023) suffix = "（快）";
                else if (funcId == 0x024) suffix = "（瞬显）";
                std::snprintf(line, sizeof(line), "显示文本 [%u] \"%s\"%s", textIndex, text.c_str(),
                              suffix);
                command.editable = !command.args.empty() && !variableArg;
                break;
            }
            case 0x02C: {
                command.kind = kCmdSpeaker;
                uint32_t actor = command.args.empty() ? 0 : command.args[0].value;
                const char* name = actorName(actor);
                if (name) {
                    std::snprintf(line, sizeof(line), "设置说话者 %s (%u)", name, actor);
                } else {
                    std::snprintf(line, sizeof(line), "设置说话者 %u", actor);
                }
                command.editable = !command.args.empty() && !variableArg;
                break;
            }
            case 0x02F:
                command.kind = kCmdPortrait;
                std::snprintf(line, sizeof(line), "设置立绘 %u",
                              command.args.empty() ? 0 : command.args[0].value);
                command.editable = !command.args.empty() && !variableArg;
                break;
            case 0x036:
                command.kind = kCmdWait;
                std::snprintf(line, sizeof(line), "等待 %u 帧 (%.1f 秒)",
                              command.args.empty() ? 0 : command.args[0].value,
                              (command.args.empty() ? 0 : command.args[0].value) / 60.0);
                command.editable = !command.args.empty() && !variableArg;
                break;
            case 0x002:
                command.kind = kCmdActorPosition;
                if (command.args.size() == 4) {
                    const char* actor = actorName(command.args[0].value);
                    if (actor) {
                        std::snprintf(line, sizeof(line), "角色 %s 出现在 (%u,%u) 朝 %s", actor,
                                      command.args[1].value, command.args[2].value,
                                      facingName(command.args[3].value));
                    } else {
                        std::snprintf(line, sizeof(line), "角色 %u 出现在 (%u,%u) 朝 %s",
                                      command.args[0].value, command.args[1].value,
                                      command.args[2].value, facingName(command.args[3].value));
                    }
                    command.editable = !variableArg;
                } else {
                    std::snprintf(line, sizeof(line), "移动角色");
                }
                break;
            case 0x005:
                command.kind = kCmdFacing;
                if (command.args.size() == 2) {
                    const char* faceActor = actorName(command.args[0].value);
                    if (faceActor) {
                        std::snprintf(line, sizeof(line), "角色 %s 朝向 %s", faceActor,
                                      facingName(command.args[1].value));
                    } else {
                        std::snprintf(line, sizeof(line), "角色 %u 朝向 %s", command.args[0].value,
                                      facingName(command.args[1].value));
                    }
                    command.editable = !variableArg;
                } else {
                    std::snprintf(line, sizeof(line), "角色朝向");
                }
                break;
            case 0x00D:
                command.kind = kCmdActorAnim;
                if (command.args.size() == 2) {
                    const char* animActor = actorName(command.args[0].value);
                    if (animActor) {
                        std::snprintf(line, sizeof(line), "角色 %s 播放动画 %u", animActor,
                                      command.args[1].value);
                    } else {
                        std::snprintf(line, sizeof(line), "角色 %u 播放动画 %u",
                                      command.args[0].value, command.args[1].value);
                    }
                    command.editable = !variableArg;
                } else {
                    std::snprintf(line, sizeof(line), "角色动画");
                }
                break;
            case 0x00F:
                command.kind = kCmdHideActor;
                {
                    uint32_t hideId = command.args.empty() ? 0 : command.args[0].value;
                    const char* hideName = actorName(hideId);
                    if (hideName) {
                        std::snprintf(line, sizeof(line), "隐藏角色 %s", hideName);
                    } else {
                        std::snprintf(line, sizeof(line), "隐藏角色 %u", hideId);
                    }
                }
                command.editable = !command.args.empty() && !variableArg;
                break;
            case 0x016:
                command.kind = kCmdSetMap;
                if (command.args.size() == 3) {
                    std::snprintf(line, sizeof(line), "切换到地图 %u 到 (%u,%u)", command.args[0].value,
                                  command.args[1].value, command.args[2].value);
                    command.editable = !variableArg;
                } else {
                    std::snprintf(line, sizeof(line), "切换地图");
                }
                break;
            case 0x019:
                command.kind = kCmdBgm;
                std::snprintf(line, sizeof(line), "播放BGM 曲目 %u",
                              command.args.size() > 1 ? command.args[1].value : 0);
                command.editable = command.args.size() == 2 && !variableArg;
                break;
            case 0x01B:
                command.kind = kCmdSound;
                std::snprintf(line, sizeof(line), "播放音效 %u",
                              command.args.size() > 1 ? command.args[1].value : 0);
                command.editable = command.args.size() == 2 && !variableArg;
                break;
            case 0x033:
            case 0x034:
                command.kind = kCmdFade;
                std::snprintf(line, sizeof(line), "%s(%u, %u)",
                              funcId == 0x033 ? "淡出" : "淡入",
                              command.args.size() > 0 ? command.args[0].value : 0,
                              command.args.size() > 1 ? command.args[1].value : 0);
                break;
            case 0x037:
                command.kind = kCmdPlayScript;
                std::snprintf(line, sizeof(line), "播放脚本 %u",
                              command.args.empty() ? 0 : command.args[0].value);
                command.editable = !command.args.empty() && !variableArg;
                break;
            default:
                if (funcId >= 0x026 && funcId <= 0x02B) {
                    command.kind = kCmdChoice;
                    int optionCount = static_cast<int>(command.args.size()) - 1;
                    if (optionCount < 1) optionCount = 0;
                    std::snprintf(line, sizeof(line), "选择肢 (%d 项)  // 只读", optionCount);
                    for (size_t a = 1; a < command.args.size(); ++a) {
                        uint32_t textIndex = command.args[a].value;
                        command.options.push_back(textIndex < script.texts.size()
                                                      ? script.texts[textIndex]
                                                      : std::string("<越界>"));
                    }
                } else if (funcId == 0x03D) {
                    command.kind = kCmdOther;
                    std::snprintf(line, sizeof(line), "读取状态 %u  // 只读",
                                  command.args.empty() ? 0 : command.args[0].value);
                } else if (funcId == 0x080) {
                    command.kind = kCmdOther;
                    const char* who = actorName(command.args.empty() ? 0 : command.args[0].value);
                    if (who) {
                        std::snprintf(line, sizeof(line), "标记 %s(%u) 已对话", who,
                                      command.args[0].value);
                    } else {
                        std::snprintf(line, sizeof(line), "标记角色 %u 已对话",
                                      command.args.empty() ? 0 : command.args[0].value);
                    }
                } else if (funcId == 0x07D || funcId == 0x07E) {
                    command.kind = kCmdOther;
                    uint32_t whoId = command.args.size() > 0 ? command.args[0].value : 0;
                    uint32_t amount = command.args.size() > 1 ? command.args[1].value : 0;
                    const char* who = actorName(whoId);
                    if (who) {
                        std::snprintf(line, sizeof(line), "%s 好感度 %s %u", who,
                                      funcId == 0x07D ? "+=" : "=", amount);
                    } else {
                        std::snprintf(line, sizeof(line), "角色 %u 好感度 %s %u", whoId,
                                      funcId == 0x07D ? "+=" : "=", amount);
                    }
                    command.editable = command.args.size() == 2;
                } else if (cnFuncName(funcId) != nullptr) {
                    command.kind = kCmdOther;
                    std::string joined;
                    for (size_t a = 0; a < command.args.size(); ++a) {
                        if (a) joined += ", ";
                        joined += std::to_string(command.args[a].value);
                    }
                    std::snprintf(line, sizeof(line), "%s(%s)", cnFuncName(funcId), joined.c_str());
                } else if (funcId >= 0x07C && funcId <= 0x083) {
                    command.kind = kCmdOther;
                    std::snprintf(line, sizeof(line), "实体 %u 操作 %u  // 只读",
                                  command.args.size() > 0 ? command.args[0].value : 0,
                                  command.args.size() > 1 ? command.args[1].value : 0);
                } else if (funcId == 0x086 || funcId == 0x087) {
                    command.kind = kCmdOther;
                    std::snprintf(line, sizeof(line), "索引操作 %u  // 只读",
                                  command.args.empty() ? 0 : command.args[0].value);
                } else if (funcId == 0x006) {
                    command.kind = kCmdOther;
                    std::snprintf(line, sizeof(line), "读取角色 %u 的朝向 → 栈",
                                  command.args.empty() ? 0 : command.args[0].value);
                } else {
                    command.kind = kCmdOther;
                    bool allImmediate = !command.args.empty();
                    for (const EventArg& arg : command.args) {
                        if (arg.width <= 0) allImmediate = false;
                    }
                    command.editable = allImmediate;
                    command.advancedOnly = true;
                    std::string joined;
                    for (size_t a = 0; a < command.args.size(); ++a) {
                        if (a) joined += ", ";
                        if (command.args[a].width == 0) {
                            joined += "var[" + std::to_string(command.args[a].value) + "]";
                        } else {
                            joined += std::to_string(command.args[a].value);
                        }
                    }
                    std::snprintf(line, sizeof(line), "call 0x%03X(%s)  // 只读", funcId,
                                  joined.c_str());
                }
                break;
        }
        command.text = line;
        command.depth = 0;
        commands.push_back(command);
    }

    // Second pass: re-emit the rows in the readable renderer's order so guard
    // bodies land under their condition and the indentation is meaningful.
    {
        ReadableScript readable = renderReadable(script);
        std::map<uint32_t, size_t> byOffset;
        for (size_t i = 0; i < commands.size(); ++i) {
            byOffset[commands[i].callOffset] = i;
        }
        std::vector<EventCommand> ordered;
        std::vector<bool> used(commands.size(), false);
        for (const ReadableLine& line : readable.lines) {
            if (line.kind == ReadableLine::Label || line.kind == ReadableLine::Comment) continue;
            auto it = byOffset.find(line.offset);
            if (it != byOffset.end() && !used[it->second]) {
                EventCommand copy = commands[it->second];
                copy.depth = line.indent;
                ordered.push_back(copy);
                used[it->second] = true;
                continue;
            }
            std::string text = translateConditionLine(line.text);
            if (text.empty()) continue;
            EventCommand row;
            row.kind = kCmdCondition;
            row.callOffset = line.offset;
            row.text = text;
            row.depth = line.indent;
            ordered.push_back(row);
        }
        for (size_t i = 0; i < commands.size(); ++i) {
            if (!used[i]) ordered.push_back(commands[i]);
        }
        commands.swap(ordered);
    }

    return commands;
}

ArgWidget argWidget(const EventCommand& command, int index) {
    if (command.kind == kCmdText) return index == 0 ? kArgString : kArgNumber;
    if (command.kind == kCmdSpeaker || command.kind == kCmdHideActor) return kArgActor;
    if (command.kind == kCmdPortrait) return kArgPortrait;
    if (command.kind == kCmdActorPosition) {
        if (index == 0) return kArgActor;
        if (index == 3) return kArgFacing;
        return kArgNumber;
    }
    if (command.kind == kCmdFacing) return index == 0 ? kArgActor : kArgFacing;
    if (command.kind == kCmdActorAnim) return index == 0 ? kArgActor : kArgNumber;
    if (command.kind == kCmdSetMap) return index == 0 ? kArgMap : kArgNumber;
    return kArgNumber;
}

int editableArgCount(const EventCommand& command) {
    if (!command.editable) return 0;
    return static_cast<int>(command.args.size());
}

const char* cnActorName(uint32_t id) { return actorName(id); }

std::vector<std::pair<uint32_t, std::string>> actorNameList() {
    std::vector<std::pair<uint32_t, std::string>> list;
    for (const ActorName& entry : kActorNames) {
        list.emplace_back(entry.id, entry.name);
    }
    std::sort(list.begin(), list.end(),
              [](const std::pair<uint32_t, std::string>& a,
                 const std::pair<uint32_t, std::string>& b) { return a.first < b.first; });
    return list;
}

const char* editableArgName(const EventCommand& command, int index) {
    if (command.kind == kCmdOther) {
        static char names[8][16];
        std::snprintf(names[index & 7], sizeof(names[0]), "参数%d", index + 1);
        return names[index & 7];
    }
    switch (command.kind) {
        case kCmdText: return "字符串";
        case kCmdSpeaker: return "说话者";
        case kCmdPortrait: return "立绘";
        case kCmdWait: return "帧数";
        case kCmdActorPosition:
            switch (index) {
                case 0: return "角色";
                case 1: return "X";
                case 2: return "Y";
                default: return "朝向";
            }
        case kCmdFacing:
        case kCmdActorAnim:
            return index == 0 ? "角色" : "值";
        case kCmdSetMap:
            switch (index) {
                case 0: return "地图";
                case 1: return "X";
                default: return "Y";
            }
        case kCmdBgm:
        case kCmdSound:
            return index == 0 ? "类型" : "编号";
        case kCmdPlayScript: return "脚本";
        case kCmdHideActor: return "角色";
        default: return "参数";
    }
}

uint32_t editableArgMax(const EventCommand& command, int index) {
    const EventArg& arg = command.args[static_cast<size_t>(index)];
    if (command.kind == kCmdOther) {
        return arg.width == 1 ? 0xFFu : (arg.width == 2 ? 0xFFFFu : 0xFFFFFFFFu);
    }
    uint32_t widthMax = arg.width == 1 ? 0xFF : (arg.width == 2 ? 0xFFFF : 0xFFFFFFFFu);
    Range range = argRange(command.funcId, index);
    return range.max < widthMax ? range.max : widthMax;
}

const char* editableArgHint(const EventCommand& command, int index) {
    Range range = argRange(command.funcId, index);
    return range.hint;
}

bool applyCommandEdit(Script& script, const EventCommand& command, int argIndex, uint32_t value) {
    if (argIndex < 0 || argIndex >= static_cast<int>(command.args.size())) return false;
    const EventArg& arg = command.args[static_cast<size_t>(argIndex)];
    if (arg.width <= 0) return false;  // pushv: variable, not editable
    if (arg.width == 1 && value > 0xFF) return false;
    if (arg.width == 2 && value > 0xFFFF) return false;
    if (value > editableArgMax(command, argIndex)) return false;
    if (arg.pushOffset + static_cast<uint32_t>(arg.width) > script.code.size()) return false;
    for (int i = 0; i < arg.width; ++i) {
        script.code[arg.pushOffset + 1 + static_cast<size_t>(i)] =
            static_cast<uint8_t>((value >> (8 * i)) & 0xFF);
    }
    return true;
}


namespace {

size_t scriptTotalSize(size_t codeLen, size_t jumpLen, size_t strLen) {
    // Chunks are even-padded, but the very last chunk is not padded in the ROM
    // (139 scripts have an odd total length; the check below proves it).
    size_t total = 12;  // "RIFF" + size + "SCR "
    total += 8 + codeLen + (codeLen & 1);
    if (jumpLen > 0) total += 8 + jumpLen + (jumpLen & 1);
    total += 8 + strLen;
    return total;
}

}  // namespace

SaveReport validateBeforeSave(const Script& script) {
    SaveReport report;

    // check 1: the bytecode parses completely
    std::vector<bool> boundary(script.code.size() + 1, false);
    size_t position = 0;
    while (position < script.code.size()) {
        boundary[position] = true;
        int size = opcodeSize(script.code[position] & 0x7F);
        if (position + static_cast<size_t>(size) > script.code.size()) {
            report.error = "检查1: 字节码在偏移 " + std::to_string(position) + " 处被截断";
            return report;
        }
        position += static_cast<size_t>(size);
    }
    boundary[script.code.size()] = true;

    // check 2: branch targets
    for (const Instruction& ins : script.instructions) {
        if (ins.opcode >= 0x18 && ins.opcode <= 0x1E) {
            if (ins.operand >= script.code.size() || !boundary[ins.operand]) {
                report.error = "检查2: 跳转目标越界或不在指令边界";
                return report;
            }
        }
    }
    // check 3: JUMP block targets
    for (const SwitchBlock& block : script.switchBlocks) {
        for (const SwitchCase& item : block.cases) {
            if (item.target >= script.code.size() || !boundary[item.target]) {
                report.error = "检查3: JUMP 目标越界或不在指令边界";
                return report;
            }
        }
    }
    // check 4: text indexes stay inside the string table
    for (size_t i = 0; i < script.instructions.size(); ++i) {
        const Instruction& ins = script.instructions[i];
        if (ins.opcode != 0x21) continue;
        uint32_t funcId = ins.funcId;
        bool isText = (funcId >= 0x021 && funcId <= 0x024) || funcId == 0x02D;
        bool isChoice = funcId >= 0x026 && funcId <= 0x02B;
        if (!isText && !isChoice) continue;
        int want = callArity(funcId);
        for (int k = 0; k < want && i >= static_cast<size_t>(k + 1); ++k) {
            const Instruction& push = script.instructions[i - static_cast<size_t>(k) - 1];
            if (push.opcode != 0x23 && push.opcode != 0x22 && push.opcode != 0x17) continue;
            if (isText || (isChoice && k < want - 1)) {
                if (push.operand >= script.texts.size()) {
                    report.error = "检查4: 字符串索引 " + std::to_string(push.operand) + " 越界";
                    return report;
                }
            }
        }
    }
    // check 5: the script must not grow
    report.oldSize = script.riffSize;
    // the CODE chunk length includes its 4-byte opLen prefix
    report.newSize = scriptTotalSize(script.code.size() + 4, script.jumpBlob.size(),
                                     script.strBlob.size());
    if (report.newSize > report.oldSize) {
        report.error = "检查5: 脚本会变长（旧 " + std::to_string(report.oldSize) + " 字节，新 " +
                       std::to_string(report.newSize) + " 字节）";
        return report;
    }
    report.ok = true;
    return report;
}

bool applyTextEdit(Script& script, const ScriptDatabase& db, const EventCommand& command,
                   const std::string& utf8, std::string& error) {
    if (command.kind != kCmdText || command.args.empty()) {
        error = "该指令不是文本指令";
        return false;
    }
    uint32_t textIndex = command.args[0].value;
    return db.setTextContent(script, static_cast<int>(textIndex), utf8, error);
}

bool validateScriptCode(const Script& script, std::string& error) {
    size_t position = 0;
    while (position < script.code.size()) {
        uint8_t opcode = script.code[position] & 0x7F;
        int size = opcodeSize(opcode);
        if (position + static_cast<size_t>(size) > script.code.size()) {
            error = "bytecode truncated at offset " + std::to_string(position);
            return false;
        }
        position += static_cast<size_t>(size);
    }
    return true;
}

bool setScriptFacingGate(Script& script, uint8_t facing) {
    for (size_t i = 0; i + 6 < script.code.size(); ++i) {
        if (script.code[i] != 0x23) continue;   // push8
        if (script.code[i + 2] != 0x21) continue;  // call
        const uint32_t funcId = script.code[i + 3] | (script.code[i + 4] << 8) |
                                (static_cast<uint32_t>(script.code[i + 5]) << 16) |
                                (static_cast<uint32_t>(script.code[i + 6]) << 24);
        if (funcId != 0x006) continue;
        script.code[i + 1] = facing;
        return true;
    }
    return false;
}

bool saveScriptToRom(Rom& rom, const std::string& romPath, const Script& script,
                     std::string& error) {
    if (!script.ok || script.code.empty()) {
        error = "脚本不可写";
        return false;
    }
    // stage 7 section 4.3: checks 1-5 must all pass before anything is written
    SaveReport report = validateBeforeSave(script);
    if (!report.ok) {
        error = report.error;
        return false;
    }
    if (!rom.rangeOk(script.address, 12)) {
        error = "脚本地址越界";
        return false;
    }
    size_t offset = script.address - kRomBase;
    if (std::memcmp(rom.data() + offset, "RIFF", 4) != 0) {
        error = "不是 RIFF 脚本";
        return false;
    }
    uint32_t riffSize = rom.u32(offset + 4);
    size_t end = offset + 8 + riffSize;
    if (end > rom.size()) {
        error = "RIFF 长度越界";
        return false;
    }
    // locate the CODE chunk and verify the length did not change
    size_t pos = offset + 12;
    bool found = false;
    bool strWritten = false;
    while (pos + 8 <= end) {
        char tag[5] = {0, 0, 0, 0, 0};
        std::memcpy(tag, rom.data() + pos, 4);
        uint32_t length = rom.u32(pos + 4);
        size_t data = pos + 8;
        if (data + length > rom.size()) break;
        if (std::strcmp(tag, "CODE") == 0) {
            if (length < 4) {
                error = "CODE 块太小";
                return false;
            }
            uint32_t payloadLength = rom.u32(data);
            if (payloadLength != script.code.size()) {
                error = "新事件长度 " + std::to_string(script.code.size()) + " 字节与原事件长度 " +
                        std::to_string(payloadLength) + " 字节不一致";
                return false;
            }
            std::memcpy(rom.mutableData() + data + 4, script.code.data(), script.code.size());
            found = true;
        }
        if (std::strcmp(tag, "STR ") == 0) {
            if (script.strBlob.size() != length) {
                error = "STR 块长度变化（不允许）";
                return false;
            }
            std::memcpy(rom.mutableData() + data, script.strBlob.data(), script.strBlob.size());
            strWritten = true;
        }
        pos = data + length + (length & 1);
    }
    if (!found) {
        error = "找不到 CODE 块";
        return false;
    }
    if (script.hasStr && !script.strBlob.empty() && !strWritten) {
        error = "找到 STR 块但未写入";
        return false;
    }
    // check 6: read the chunks back and compare byte for byte
    {
        size_t check = offset + 12;
        bool codeOk = false;
        bool strOk = script.strBlob.empty();
        while (check + 8 <= end) {
            char tag[5] = {0, 0, 0, 0, 0};
            std::memcpy(tag, rom.data() + check, 4);
            uint32_t length = rom.u32(check + 4);
            size_t data = check + 8;
            if (data + length > rom.size()) break;
            if (std::strcmp(tag, "CODE") == 0 && length >= 4) {
                codeOk = std::memcmp(rom.data() + data + 4, script.code.data(),
                                     script.code.size()) == 0;
            } else if (std::strcmp(tag, "STR ") == 0) {
                strOk = script.strBlob.size() != length ||
                        std::memcmp(rom.data() + data, script.strBlob.data(), length) == 0;
            }
            check = data + length + (length & 1);
        }
        if (!codeOk || !strOk) {
            error = "检查6: 写回校验失败";
            return false;
        }
    }
    if (!rom.save(romPath, error)) return false;
    return true;
}

}  // namespace hm
