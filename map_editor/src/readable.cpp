#include "readable.hpp"

#include <algorithm>
#include <cstdio>
#include <cstring>
#include <unordered_map>
#include <unordered_set>

namespace hm {
namespace {

struct CnFunc {
    uint32_t id;
    const char* name;
    int arity;
};

// MAP_EDITOR_PROMPT_STAGE4.md section 1 (measured on the Chinese build).
const CnFunc kCnFuncs[] = {
    {0x002, "setActorPosition", 4}, {0x003, "getActorX", 1},        {0x004, "getActorY", 1},
    {0x005, "setActorFacing", 2},   {0x006, "getActorFacing", 1},   {0x007, "setActorUnk21", 2},
    {0x00A, "actor_00A", 3},        {0x00B, "actor_00B", 3},        {0x00C, "actor_00C", 1},
    {0x00D, "setActorAnim", 2},     {0x00F, "disableActor", 1},     {0x013, "opposite", 1},
    {0x014, "getActorLocation", 1}, {0x016, "SET_MAP", 3},          {0x017, "camera2", 3},
    {0x019, "playBgm", 2},          {0x01A, "stopBgm", 0},          {0x01B, "playSong", 2},
    {0x01C, "stopAllSounds", 0},    {0x01E, "talkEnd", 0},          {0x01F, "准备对话框", 0},
    {0x020, "显示对话框", 0},       {0x021, "talkDisplay", 1},      {0x022, "talkDisplayFast", 1},
    {0x023, "talkDisplayInstant", 1}, {0x024, "func024", 4},        {0x026, "choice", 6},           // 5 options
    {0x027, "choice", 3},           // 2 options
    {0x028, "choice", 4},           // 3 options
    {0x029, "choice", 5},           // 4 options
    {0x02A, "choice", 6},           // 5 options (variant)
    {0x02B, "choice", 7},           // 6 options
    {0x02C, "设置说话者", 1},
    {0x02D, "talkTextMenu", 1},     {0x02F, "设置立绘", 1},         {0x033, "fadeOut", 2},
    {0x034, "fadeIn", 2},           {0x036, "wait", 1},             {0x037, "PLAY_SCRIPT", 1},
    {0x03D, "var_read", -1},        {0x03E, "写入事件变量", 2},        {0x03F, "手上没拿东西", 0},
    {0x040, "抱起鸡状态", 0},          {0x063, "骑马状态", 0},          {0x072, "获得竹筐", 0},
    {0x073, "已有竹筐", 0},
    {0x080, "标记已对话", 1},
    {0x07C, "读好感度", 1},
    {0x07D, "好感度加", 2},
    {0x07E, "好感度设", 2},
    {0x02E, "关闭说话者", 0},
    {0x030, "关闭立绘", 0},
    {0x081, "检查标志A", 1},
    {0x082, "检查标志B", 1},
    {0x083, "检查标志C", 1},
    {0x0EC, "持有金钱", 0},
    {0x0EE, "扣除金钱", 1},
    {0x134, "mineInit", 2},
};

const CnFunc* findCnFunc(uint32_t id) {
    for (const CnFunc& func : kCnFuncs) {
        if (func.id == id) return &func;
    }
    return nullptr;
}

struct Ins {
    uint32_t offset = 0;
    uint8_t op = 0;
    uint32_t operand = 0;
    uint8_t raw = 0;
};

uint32_t readU32(const uint8_t* data) {
    return static_cast<uint32_t>(data[0]) | (static_cast<uint32_t>(data[1]) << 8) |
           (static_cast<uint32_t>(data[2]) << 16) | (static_cast<uint32_t>(data[3]) << 24);
}

uint32_t readU16(const uint8_t* data) {
    return static_cast<uint32_t>(data[0]) | (static_cast<uint32_t>(data[1]) << 8);
}

std::string toHex(uint32_t value) {
    char buffer[16];
    std::snprintf(buffer, sizeof(buffer), "%X", value);
    return buffer;
}

// Flips a simple comparison; anything else gets wrapped.
std::string negate(const std::string& text) {
    static const struct {
        const char* from;
        const char* to;
    } kFlips[] = {
        {" == ", " != "}, {" != ", " == "}, {" >= ", " < "},
        {" <= ", " > "},  {" > ", " <= "},  {" < ", " >= "},
    };
    if (text.size() >= 2 && text.front() == '(' && text.back() == ')') {
        for (const auto& flip : kFlips) {
            size_t pos = text.find(flip.from);
            if (pos == std::string::npos) continue;
            std::string out = text;
            out.replace(pos, std::strlen(flip.from), flip.to);
            return out;
        }
    }
    return "!(" + text + ")";
}


// Removes one redundant paren layer: "((a && b) && c)" -> "(a && b) && c"
std::string unwrapTop(const std::string& text, const char* op) {
    if (text.size() < 3 || text.front() != '(' || text.back() != ')') return text;
    int depth = 0;
    for (size_t i = 0; i < text.size(); ++i) {
        if (text[i] == '(') ++depth;
        else if (text[i] == ')') {
            --depth;
            if (depth == 0 && i + 1 != text.size()) return text;  // wrapping is not the whole string
        }
    }
    std::string inner = text.substr(1, text.size() - 2);
    // top-level operator?
    depth = 0;
    for (size_t i = 0; i + 1 < inner.size(); ++i) {
        if (inner[i] == '(') ++depth;
        else if (inner[i] == ')') --depth;
        else if (depth == 0 && inner.compare(i, std::strlen(op), op) == 0) return inner;
    }
    return text;
}

std::string combine(const std::string& a, const std::string& b, const char* op) {
    return "(" + unwrapTop(a, op) + " " + op + " " + unwrapTop(b, op) + ")";
}

// Drops the outer parens of a complete condition for display.
std::string conditionText(const std::string& text) {
    if (text.size() < 3 || text.front() != '(' || text.back() != ')') return text;
    int depth = 0;
    for (size_t i = 0; i < text.size(); ++i) {
        if (text[i] == '(') ++depth;
        else if (text[i] == ')') {
            --depth;
            if (depth == 0 && i + 1 != text.size()) return text;
        }
    }
    return text.substr(1, text.size() - 2);
}

const char* compareOpForBranch(uint8_t op) {
    switch (op) {
        case 0x19: return "<";   // blt
        case 0x1A: return "<=";  // ble
        case 0x1B: return "==";  // beq
        case 0x1C: return "!=";  // bne
        case 0x1D: return ">=";  // bge
        case 0x1E: return ">";   // bgt
        default: return nullptr;
    }
}

class Renderer {
public:
    explicit Renderer(const Script& script) : script_(script) {}

    // Branch targets of a choice: the JUMP blocks hold (option, target) pairs.
    // Returns option -> code offset for targets that follow the call.
    std::vector<std::pair<int, uint32_t>> branchTargets(uint32_t callOffset, int optionCount) const {
        // Pick the JUMP block whose targets start closest after this choice call.
        const SwitchBlock* best = nullptr;
        uint32_t bestFirst = 0xFFFFFFFFu;
        for (const SwitchBlock& block : script_.switchBlocks) {
            if (block.cases.empty()) continue;
            if (static_cast<int>(block.cases.size()) > optionCount + 1) continue;
            uint32_t first = 0xFFFFFFFFu;
            bool usable = true;
            for (const SwitchCase& item : block.cases) {
                if (item.value < 1 || item.value > 8) {
                    usable = false;
                    break;
                }
                if (item.target <= callOffset || item.target >= script_.code.size()) {
                    usable = false;
                    break;
                }
                first = std::min(first, item.target);
            }
            if (!usable) continue;
            if (first < bestFirst) {
                bestFirst = first;
                best = &block;
            }
        }
        std::vector<std::pair<int, uint32_t>> out;
        if (!best) return out;
        for (const SwitchCase& item : best->cases) {
            out.emplace_back(static_cast<int>(item.value), item.target);
        }
        std::sort(out.begin(), out.end(),
                  [](const std::pair<int, uint32_t>& a, const std::pair<int, uint32_t>& b) {
                      return a.first < b.first;
                  });
        return out;
    }
    ReadableScript run();

private:
    bool decode();
    void collectTargets();
    void renderRange(int begin, int end, int depth);
    // Follows an out-of-line block to the epilogue. Returns false when the path
    // branches or loops back; `endIdx` is one past the terminating `end`.
    bool blockExits(int start, int& bodyEnd, std::vector<int>& chain) const;
    void mergeNestedIfs();
    void dropUnusedLabels();
    void emit(uint32_t offset, int kind, std::string text, int depth);

    std::string popValue() {
        if (stack_.empty()) return "?";
        std::string value = stack_.back();
        stack_.pop_back();
        return value;
    }
    void pushValue(const std::string& text) {
        stack_.push_back(text);
        if (stack_.size() > 32) stack_.erase(stack_.begin());
    }

    int indexOf(uint32_t offset) const {
        auto it = indexByOffset_.find(offset);
        return it == indexByOffset_.end() ? -1 : it->second;
    }
    bool isCondBranch(uint8_t op) const { return op >= 0x19 && op <= 0x1E; }

    // [push c] [cmp?] [cc L1] [push8 0] [b L2] [L1: push8 1] [L2:]
    bool matchTail(int branchIndex, int& next, int& trueIndex) const;
    bool matchMaterialize(int i, std::string& left, std::string& right, std::string& op,
                          int& next) const;
    bool matchCmpMaterialize(int i, std::string& left, std::string& right, std::string& op,
                             int& next) const;
    bool matchVarAssign(int i) const;

    const Script& script_;
    std::vector<Ins> ins_;
    std::unordered_map<uint32_t, int> indexByOffset_;
    std::unordered_set<uint32_t> jumpTargets_;
    std::unordered_map<uint32_t, int> targetCount_;
    std::vector<bool> consumed_;
    std::vector<std::string> stack_;
    std::vector<ReadableLine> lines_;
    std::vector<DialogueLine> dialogue_;
    int switchSeen_ = 0;
    int lastSpeaker_ = -1;
    int lastPortrait_ = -1;
};

size_t opSize(uint8_t op) {
    switch (op) {
        case 0x13:  // pushm
        case 0x14:  // popm
        case 0x17:  // push   (4-byte immediate, like pushm/popm)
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
        case 0x23:  // push8
            return 2;
        case 0x22:  // push16
            return 3;
        default:
            return 1;
    }
}

bool Renderer::decode() {
    size_t position = 0;
    while (position < script_.code.size()) {
        Ins ins;
        ins.offset = static_cast<uint32_t>(position);
        ins.raw = script_.code[position];
        ins.op = ins.raw & 0x7F;
        size_t size = opSize(ins.op);
        if (position + size > script_.code.size()) return false;
        const uint8_t* operand = script_.code.data() + position + 1;
        switch (ins.op) {
            case 0x13:
            case 0x14:
            case 0x18:
            case 0x19:
            case 0x1A:
            case 0x1B:
            case 0x1C:
            case 0x1D:
            case 0x1E:
            case 0x21:
            case 0x24:
                ins.operand = readU32(operand);
                break;
            case 0x22:
                ins.operand = readU16(operand);
                break;
            case 0x17:
                ins.operand = readU32(operand);
                break;
            case 0x23:
                ins.operand = operand[0];
                break;
            default:
                break;
        }
        indexByOffset_[ins.offset] = static_cast<int>(ins_.size());
        ins_.push_back(ins);
        position += size;
    }
    return true;
}

void Renderer::collectTargets() {
    for (const Ins& ins : ins_) {
        if (ins.op == 0x18 || isCondBranch(ins.op)) {
            jumpTargets_.insert(ins.operand);
            targetCount_[ins.operand] += 1;
        }
    }
}

bool Renderer::matchTail(int branchIndex, int& next, int& trueIndex) const {
    // [branch L1] [push8 0] [b L2] [L1: push8 1] [L2:]
    if (branchIndex + 2 >= static_cast<int>(ins_.size())) return false;
    const Ins& branch = ins_[branchIndex];
    if (ins_[branchIndex + 1].op != 0x23 || ins_[branchIndex + 1].operand != 0) return false;
    if (ins_[branchIndex + 2].op != 0x18) return false;
    int target = indexOf(branch.operand);
    if (target != branchIndex + 3) return false;
    if (ins_[target].op != 0x23 || ins_[target].operand != 1) return false;
    trueIndex = target;
    next = indexOf(ins_[branchIndex + 2].operand);
    return next > 0;
}

bool Renderer::matchMaterialize(int i, std::string& left, std::string& right, std::string& op,
                                int& next) const {
    // <expr> [push c] [cmp] [cc L1] ...   (constant form)
    if (i + 2 >= static_cast<int>(ins_.size())) return false;
    const Ins& push = ins_[i];
    if (push.op != 0x23 && push.op != 0x22 && push.op != 0x17) return false;
    int branchIndex = i + 1;
    if (ins_[branchIndex].op == 0x12) ++branchIndex;
    if (!isCondBranch(ins_[branchIndex].op)) return false;
    int trueIndex = 0;
    if (!matchTail(branchIndex, next, trueIndex)) return false;
    right = std::to_string(push.operand);
    op = compareOpForBranch(ins_[branchIndex].op);
    return !op.empty();
}

bool Renderer::matchCmpMaterialize(int i, std::string& left, std::string& right, std::string& op,
                                   int& next) const {
    // <exprA> <exprB> cmp <cc L1> ...    (variable-vs-variable form)
    if (i + 2 >= static_cast<int>(ins_.size())) return false;
    if (ins_[i].op != 0x12) return false;
    if (!isCondBranch(ins_[i + 1].op)) return false;
    int trueIndex = 0;
    if (!matchTail(i + 1, next, trueIndex)) return false;
    op = compareOpForBranch(ins_[i + 1].op);
    return !op.empty();
}

bool Renderer::matchVarAssign(int i) const {
    // push8 slot ; push8|push16 varIndex ; call 0x03D ; equ ; pop
    if (i + 4 >= static_cast<int>(ins_.size())) return false;
    if (ins_[i].op != 0x23) return false;
    if (ins_[i + 1].op != 0x23 && ins_[i + 1].op != 0x22) return false;
    if (ins_[i + 2].op != 0x21 || ins_[i + 2].operand != 0x03D) return false;
    if (ins_[i + 3].op != 0x01) return false;
    if (ins_[i + 4].op != 0x16) return false;
    return true;
}

void Renderer::emit(uint32_t offset, int kind, std::string text, int depth) {
    ReadableLine line;
    line.offset = offset;
    line.kind = kind;
    line.indent = depth;
    line.text = std::move(text);
    lines_.push_back(line);
}

bool Renderer::blockExits(int start, int& bodyEnd, std::vector<int>& chain) const {
    bodyEnd = -1;
    chain.clear();
    int index = start;
    for (int steps = 0; steps < 64; ++steps) {
        if (index < 0 || index >= static_cast<int>(ins_.size())) return false;
        const Ins& ins = ins_[index];
        if (ins.op == 0x20) {  // end
            if (bodyEnd < 0) bodyEnd = index;
            return true;
        }
        if (ins.op == 0x18) {  // jmp: the body stops here, follow the chain
            if (bodyEnd < 0) bodyEnd = index;
            chain.push_back(index);
            index = indexOf(ins.operand);
            if (index < 0) return false;
            continue;
        }
        if (isCondBranch(ins.op)) return false;  // not a straight-line exit block
        ++index;
    }
    return false;
}

void Renderer::renderRange(int begin, int end, int depth) {
    int i = begin;
    while (i < end) {
        if (i < static_cast<int>(consumed_.size()) && consumed_[static_cast<size_t>(i)]) {
            ++i;
            continue;
        }
        const Ins& ins = ins_[i];

        if (jumpTargets_.count(ins.offset) && i != begin) {
            emit(ins.offset, ReadableLine::Label, "L" + toHex(ins.offset) + ":", depth);
        }

        if (matchVarAssign(i)) {
            char buffer[96];
            std::snprintf(buffer, sizeof(buffer), "mem[%u] = 事件变量%u;", ins_[i].operand,
                          ins_[i + 1].operand);
            emit(ins.offset, ReadableLine::Statement, buffer, depth);
            stack_.clear();
            i += 5;
            continue;
        }

        std::string opText;
        std::string leftText;
        std::string rightText;
        int next = 0;
        if (matchMaterialize(i, leftText, rightText, opText, next)) {
            leftText = popValue();
            pushValue("(" + leftText + " " + opText + " " + rightText + ")");
            i = next;
            continue;
        }
        if (matchCmpMaterialize(i, leftText, rightText, opText, next)) {
            rightText = popValue();
            leftText = popValue();
            pushValue("(" + leftText + " " + opText + " " + rightText + ")");
            i = next;
            continue;
        }

        if (isCondBranch(ins.op)) {
            std::string value = popValue();
            int targetIdx = indexOf(ins.operand);
            bool beq = ins.op == 0x1B;
            std::string bodyCond = beq ? value : negate(value);
            std::string exitCond = beq ? negate(value) : value;
            bool targetIsReturn = targetIdx < 0 || targetIdx >= static_cast<int>(ins_.size()) ||
                                  ins_[targetIdx].op == 0x20;
            if (targetIsReturn) {
                emit(ins.offset, ReadableLine::Branch, "if (" + conditionText(exitCond) + ") return;", depth);
                ++i;
                continue;
            }
            // A branch to an out-of-line block that ends at the script epilogue is
            // a guard: `if (cond) { <block>; return; }`. This is how the compiler
            // lays out early exits (see script #469).
            {
                int bodyEnd = -1;
                std::vector<int> chain;
                bool singleEntry = true;
                {
                    auto count = targetCount_.find(ins.operand);
                    if (count != targetCount_.end() && count->second > 1) singleEntry = false;
                }
                // a block that control falls into is a continuation, not a guard body
                if (targetIdx > 0) {
                    uint8_t previous = ins_[static_cast<size_t>(targetIdx - 1)].op;
                    if (previous != 0x18 && previous != 0x20) singleEntry = false;
                }
                if (targetIdx > i && singleEntry && !consumed_[static_cast<size_t>(targetIdx)] &&
                    blockExits(targetIdx, bodyEnd, chain) && bodyEnd > targetIdx) {
                    std::string guardCond = beq ? negate(value) : value;
                    emit(ins.offset, ReadableLine::Condition,
                         "if (" + conditionText(guardCond) + ") {", depth);
                    stack_.clear();
                    renderRange(targetIdx, bodyEnd, depth + 1);
                    stack_.clear();
                    for (int k = targetIdx; k < bodyEnd; ++k) {
                        consumed_[static_cast<size_t>(k)] = true;
                    }
                    for (int k : chain) {
                        if (k >= 0 && k < static_cast<int>(consumed_.size())) {
                            consumed_[static_cast<size_t>(k)] = true;  // plumbing jumps only
                        }
                    }
                    emit(ins.offset, ReadableLine::Branch, "return;", depth + 1);
                    emit(ins.offset, ReadableLine::Condition, "}", depth);
                    ++i;
                    continue;
                }
            }
            if (targetIdx <= i) {  // backward jump: loop
                emit(ins.offset, ReadableLine::Branch,
                     "if (" + bodyCond + ") goto L" + toHex(ins.operand) + ";", depth);
                ++i;
                continue;
            }
            // if-then(-else) block
            int bodyEnd = targetIdx;
            int elseEnd = -1;
            if (bodyEnd - 1 > i && ins_[bodyEnd - 1].op == 0x18) {
                int elseTarget = indexOf(ins_[bodyEnd - 1].operand);
                if (elseTarget > bodyEnd && elseTarget <= end) elseEnd = elseTarget;
            }
            emit(ins.offset, ReadableLine::Condition, "if (" + conditionText(bodyCond) + ") {", depth);
            stack_.clear();
            renderRange(i + 1, elseEnd > 0 ? bodyEnd - 1 : bodyEnd, depth + 1);
            stack_.clear();
            if (elseEnd > 0) {
                emit(ins_[bodyEnd - 1].offset, ReadableLine::Condition, "} else {", depth);
                renderRange(bodyEnd, elseEnd, depth + 1);
                emit(ins_[elseEnd].offset, ReadableLine::Condition, "}", depth);
                i = elseEnd;
            } else {
                emit(ins_[bodyEnd].offset, ReadableLine::Condition, "}", depth);
                i = bodyEnd;
            }
            continue;
        }

        if (ins.op == 0x18) {  // b
            int targetIdx = indexOf(ins.operand);
            if (targetIdx < 0 || targetIdx >= end) {
                emit(ins.offset, ReadableLine::Branch, "return;", depth);
            } else {
                emit(ins.offset, ReadableLine::Branch, "goto L" + toHex(ins.operand) + ";", depth);
            }
            ++i;
            continue;
        }

        if (ins.op == 0x20) {  // end
            emit(ins.offset, ReadableLine::Branch, "return;", depth);
            ++i;
            continue;
        }

        if (ins.op == 0x21) {  // call
            uint32_t funcId = ins.operand;
            const CnFunc* func = findCnFunc(funcId);
            int arity = func ? func->arity : -1;
            if (funcId == 0x03D) {  // var_read: 2 args when followed by equ
                arity = (i + 1 < end && ins_[i + 1].op == 0x01) ? 2 : 1;
            }
            // Choice menu? The compiler emits: call, equ, disc, pushv, jmp -> switch,
            // then the option bodies, each ending with `jmp END`.
            int choiceOptions = 0;
            int choiceSwitch = -1;
            if (i + 4 < end && ins_[i + 1].op == 0x01 && ins_[i + 2].op == 0x16 &&
                ins_[i + 3].op == 0x13 && ins_[i + 4].op == 0x18) {
                int jumpIdx = indexOf(ins_[i + 4].operand);
                if (jumpIdx > 0 && ins_[jumpIdx].op == 0x24) {
                    choiceSwitch = jumpIdx;
                    // argument count comes from the pushes right before the call:
                    // 0x024 is style + prompt + options, 0x026-0x02B are style + options
                    int pushCount = 0;
                    for (int k = i - 1; k >= 0; --k) {
                        uint8_t op = ins_[k].op;
                        if (op == 0x23 || op == 0x22 || op == 0x17) {
                            ++pushCount;
                            continue;
                        }
                        break;
                    }
                    if (funcId == 0x024) {
                        choiceOptions = pushCount - 2;
                    } else if (pushCount > 0) {
                        choiceOptions = pushCount - 1;
                    }
                    if (choiceOptions < 1) {
                        // fall back to the number of jump-table cases
                        for (const SwitchBlock& block : script_.switchBlocks) {
                            int count = 0;
                            for (const SwitchCase& item : block.cases) {
                                if (static_cast<int>(item.value) > count) {
                                    count = static_cast<int>(item.value);
                                }
                            }
                            if (count > 0) {
                                choiceOptions = count;
                                break;
                            }
                        }
                    }
                }
            }
            if (choiceOptions > 0) arity = choiceOptions + 2;  // extra args are ignored

            std::vector<std::string> args;
            if (arity > 0) {
                for (int a = 0; a < arity; ++a) args.insert(args.begin(), popValue());
            } else if (arity < 0 && !stack_.empty()) {
                // Unknown arity: the arguments are pushed right before the call, so take
                // the run of plain literals on top (at most four).
                std::vector<std::string> pending;
                while (!stack_.empty() && pending.size() < 4) {
                    const std::string& top = stack_.back();
                    bool literal = !top.empty() &&
                                   top.find_first_not_of("0123456789-") == std::string::npos;
                    if (!literal) break;
                    pending.push_back(popValue());
                }
                for (auto it = pending.rbegin(); it != pending.rend(); ++it) args.push_back(*it);
            }
            std::string name = func ? func->name : ("func_" + toHex(funcId));
            if (funcId == 0x03D && arity == 1) {
                // 0x03D reads an event variable / event switch
                name = "事件变量";
            }
            std::string call;
            if (funcId == 0x03D && arity == 1) {
                call = name + (args.empty() ? std::string("?") : args[0]);
            } else if (funcId == 0x03E && args.size() == 2) {
                call = "写入事件变量 " + args[0] + " = " + args[1];
            } else {
                call = name + "(";
                for (size_t a = 0; a < args.size(); ++a) {
                    if (a) call += ", ";
                    call += args[a];
                }
                call += ")";
            }

            // Choice menu: option labels from the last N arguments, bodies expanded
            // from the JUMP table's targets.
            if (choiceOptions > 0) {
                emit(ins.offset, ReadableLine::Condition,
                     "◆ 选择肢 (" + std::to_string(choiceOptions) + " 项)", depth);
                std::vector<std::pair<int, uint32_t>> branches =
                    branchTargets(ins.offset, choiceOptions);
                std::vector<std::pair<uint32_t, int>> byTarget;
                for (const auto& branch : branches) {
                    byTarget.emplace_back(branch.second, branch.first);
                }
                std::sort(byTarget.begin(), byTarget.end());
                // labels: the arguments carry one style id plus the option strings;
                // any extra leading argument is the prompt
                size_t labelStart = args.size() > static_cast<size_t>(choiceOptions)
                                        ? args.size() - static_cast<size_t>(choiceOptions)
                                        : 1;
                if (args.size() > static_cast<size_t>(choiceOptions) + 1 && labelStart > 1) {
                    size_t promptIndex =
                        static_cast<size_t>(std::strtoul(args[labelStart - 1].c_str(), nullptr, 10));
                    if (promptIndex < script_.texts.size()) {
                        emit(ins.offset, ReadableLine::Statement,
                             "    提示：" + script_.texts[promptIndex], depth + 1);
                    }
                }
                for (int k = 0; k < choiceOptions; ++k) {
                    size_t argIndex = labelStart + static_cast<size_t>(k);
                    std::string text = argIndex < args.size() ? args[argIndex] : "?";
                    size_t index = static_cast<size_t>(std::strtoul(text.c_str(), nullptr, 10));
                    std::string label = index < script_.texts.size() ? script_.texts[index] : "?";
                    std::string row = "    " + std::to_string(k + 1) + ". " + label;
                    for (const auto& branch : branches) {
                        if (branch.first == k + 1) {
                            row += "   → 偏移 " + std::to_string(branch.second);
                            break;
                        }
                    }
                    emit(ins.offset, ReadableLine::Statement, row, depth + 1);
                }
                if (choiceSwitch > 0 && !byTarget.empty()) {
                    for (size_t k = 0; k < byTarget.size(); ++k) {
                        uint32_t target = byTarget[k].first;
                        int start = indexOf(target);
                        int stop = (k + 1 < byTarget.size()) ? indexOf(byTarget[k + 1].first)
                                                             : choiceSwitch;
                        if (start < 0 || stop <= start) continue;
                        int bodyLimit = stop;
                        // trim the plumbing instructions at the end of the body
                        while (stop > start) {
                            uint8_t op = ins_[static_cast<size_t>(stop - 1)].op;
                            if (op == 0x18 || op == 0x01 || op == 0x16 || op == 0x13) {
                                --stop;
                            } else {
                                break;
                            }
                        }
                        int optionIndex = byTarget[k].second;
                        std::string label = "选项 " + std::to_string(optionIndex);
                        size_t argIndex = labelStart + static_cast<size_t>(optionIndex - 1);
                        if (argIndex < args.size()) {
                            size_t index =
                                static_cast<size_t>(std::strtoul(args[argIndex].c_str(), nullptr, 10));
                            if (index < script_.texts.size()) label = script_.texts[index];
                        }
                        emit(ins.offset, ReadableLine::Condition,
                             std::string(k + 1 < byTarget.size() ? "├─ " : "└─ ") +
                                 std::to_string(optionIndex) + " " + label,
                             depth + 1);
                        renderRange(start, stop, depth + 2);
                        for (int m = start; m < bodyLimit; ++m) {
                            consumed_[static_cast<size_t>(m)] = true;
                        }
                    }
                }
                // the dispatch plumbing right after the call and the switch itself
                // are structural noise once the bodies are expanded
                for (int m = i + 1; m <= i + 5 && m < end; ++m) {
                    consumed_[static_cast<size_t>(m)] = true;
                }
                if (choiceSwitch > 0) {
                    for (int m = choiceSwitch; m < choiceSwitch + 2 && m < end; ++m) {
                        consumed_[static_cast<size_t>(m)] = true;
                    }
                }
                ++i;
                continue;
            }

            // Inline dialogue text for the talk functions.
            std::string comment;
            if ((funcId == 0x021 || funcId == 0x022 || funcId == 0x023 || funcId == 0x02D) &&
                !args.empty()) {
                size_t index = static_cast<size_t>(std::strtoul(args[0].c_str(), nullptr, 10));
                if (index < script_.texts.size()) {
                    comment = "  // 「" + script_.texts[index] + "」";
                    DialogueLine dialogue;
                    dialogue.offset = ins.offset;
                    dialogue.speaker = lastSpeaker_;
                    dialogue.portrait = lastPortrait_;
                    dialogue.text = script_.texts[index];
                    dialogue_.push_back(dialogue);
                }
            }
            if (funcId == 0x02C && !args.empty()) {
                lastSpeaker_ = static_cast<int>(std::strtoul(args[0].c_str(), nullptr, 10));
            }
            if (funcId == 0x02F && !args.empty()) {
                lastPortrait_ = static_cast<int>(std::strtoul(args[0].c_str(), nullptr, 10));
            }

            bool feedsExpression = false;
            if (i + 1 < end) {
                uint8_t n = ins_[i + 1].op;
                if (n == 0x12 || n == 0x0C || n == 0x0D || n == 0x07 || n == 0x08 || n == 0x09 ||
                    n == 0x0A || n == 0x0B || n == 0x01 || n == 0x15 || isCondBranch(n)) {
                    feedsExpression = true;
                } else if ((n == 0x23 || n == 0x22 || n == 0x17 || n == 0x13) && i + 2 < end) {
                    uint8_t m = ins_[i + 2].op;
                    if (m == 0x12 || isCondBranch(m) || m == 0x0C || m == 0x0D) feedsExpression = true;
                }
            }
            if (feedsExpression) {
                pushValue(call);
            } else {
                emit(ins.offset, ReadableLine::Statement, call + ";" + comment, depth);
            }
            ++i;
            continue;
        }

        switch (ins.op) {
            case 0x23:
                pushValue(std::to_string(ins.operand));
                break;
            case 0x22:
                pushValue(std::to_string(ins.operand));
                break;
            case 0x17:
                pushValue(std::to_string(ins.operand));
                break;
            case 0x13:
                pushValue("mem[" + std::to_string(ins.operand) + "]");
                break;
            case 0x12: {  // cmp
                std::string b = popValue();
                std::string a = popValue();
                pushValue("(" + a + " <=> " + b + ")");
                break;
            }
            case 0x0C: {  // and
                std::string b = popValue();
                std::string a = popValue();
                pushValue(combine(a, b, "&&"));
                break;
            }
            case 0x0D: {  // or
                std::string b = popValue();
                std::string a = popValue();
                pushValue(combine(a, b, "||"));
                break;
            }
            case 0x07:
            case 0x08:
            case 0x09:
            case 0x0A:
            case 0x0B: {
                static const char* kOps[] = {"+", "-", "*", "/", "%"};
                std::string b = popValue();
                std::string a = popValue();
                pushValue("(" + a + " " + kOps[ins.op - 0x07] + " " + b + ")");
                break;
            }
            case 0x15: {  // dup
                std::string value = popValue();
                pushValue(value);
                pushValue(value);
                break;
            }
            case 0x01:    // equ
            case 0x02:    // addequ
            case 0x03:    // subequ
            case 0x04:    // mulequ
            case 0x05:    // divequ
            case 0x06:    // modequ
            case 0x16:    // pop
            case 0x00:    // nop
                break;
            case 0x0E:  // inc
                emit(ins.offset, ReadableLine::Statement, "inc();", depth);
                break;
            case 0x0F:  // dec
                emit(ins.offset, ReadableLine::Statement, "dec();", depth);
                break;
            case 0x10: {  // neg
                std::string value = popValue();
                pushValue("-(" + value + ")");
                break;
            }
            case 0x11: {  // not
                std::string value = popValue();
                pushValue("!(" + conditionText(value) + ")");
                break;
            }
            case 0x14: {  // popm
                std::string value = popValue();
                emit(ins.offset, ReadableLine::Statement,
                     "mem[" + std::to_string(ins.operand) + "] = " + value + ";", depth);
                break;
            }
            case 0x1F:  // bi
                emit(ins.offset, ReadableLine::Statement, "bi(" + toHex(ins.operand) + ");", depth);
                break;
            case 0x18:  // b (flat)
                emit(ins.offset, ReadableLine::Branch, "goto L" + toHex(ins.operand) + ";", depth);
                break;
            case 0x19:
            case 0x1A:
            case 0x1B:
            case 0x1C:
            case 0x1D:
            case 0x1E: {  // conditional branches (flat)
                const char* op = compareOpForBranch(ins.op);
                std::string value = popValue();
                emit(ins.offset, ReadableLine::Branch,
                     "if (" + conditionText(value) + " " + (op ? op : "?") + " 0) goto L" +
                         toHex(ins.operand) + ";",
                     depth);
                break;
            }
            case 0x24: {  // switch: jump table lives in the JUMP chunk
                int blockIndex = switchSeen_++;
                const SwitchBlock* block = nullptr;
                if (blockIndex < static_cast<int>(script_.switchBlocks.size())) {
                    block = &script_.switchBlocks[static_cast<size_t>(blockIndex)];
                }
                if (block && block->targetsValid && !block->cases.empty()) {
                    emit(ins.offset, ReadableLine::Condition,
                         "switch (v" + std::to_string(ins.operand) + ") {", depth);
                    for (const SwitchCase& item : block->cases) {
                        char line[96];
                        std::snprintf(line, sizeof(line), "case %u: goto L%X;", item.value,
                                      item.target);
                        emit(ins.offset, ReadableLine::Statement, line, depth + 1);
                        jumpTargets_.insert(item.target);
                    }
                    emit(ins.offset, ReadableLine::Condition, "}", depth);
                } else {
                    emit(ins.offset, ReadableLine::Statement,
                         "switch (v" + std::to_string(ins.operand) +
                             ");  // jump table missing or invalid",
                         depth);
                }
                break;
            }
            default: {
                char buffer[64];
                std::snprintf(buffer, sizeof(buffer), "// ??? unknown opcode 0x%02X (offset %u)",
                              ins.op, ins.offset);
                // Should not happen: with the corrected operand sizes every script
                // decodes into documented opcodes. Keep the line so a future
                // undocumented opcode is visible instead of silently swallowed.
                emit(ins.offset, ReadableLine::Comment, buffer, depth);
                stack_.clear();
                break;
            }
        }
        ++i;
    }
}


namespace {
bool isOpenIf(const ReadableLine& line) {
    return line.kind == ReadableLine::Condition && line.text.rfind("if (", 0) == 0 &&
           !line.text.empty() && line.text.back() == '{';
}
std::string conditionOf(const ReadableLine& line) {
    // "if (EXPR) {" -> "EXPR"
    size_t open = line.text.find('(');
    size_t close = line.text.rfind(") {");
    if (open == std::string::npos || close == std::string::npos || close <= open) return {};
    return line.text.substr(open + 1, close - open - 1);
}
}  // namespace

void Renderer::mergeNestedIfs() {
    bool changed = true;
    while (changed) {
        changed = false;
        for (size_t k = 0; k + 1 < lines_.size(); ++k) {
            if (!isOpenIf(lines_[k])) continue;
            const ReadableLine& inner = lines_[k + 1];
            if (!isOpenIf(inner) || inner.indent != lines_[k].indent + 1) continue;
            // find the matching close of the inner if
            int depth = 0;
            size_t innerClose = 0;
            bool found = false;
            for (size_t j = k + 1; j < lines_.size(); ++j) {
                if (isOpenIf(lines_[j])) ++depth;
                else if (lines_[j].kind == ReadableLine::Condition && lines_[j].text == "}") {
                    --depth;
                    if (depth == 0) {
                        innerClose = j;
                        found = true;
                        break;
                    }
                }
            }
            if (!found) continue;
            // the outer if must contain nothing but the inner one
            if (innerClose + 1 >= lines_.size()) continue;
            const ReadableLine& outerClose = lines_[innerClose + 1];
            if (outerClose.kind != ReadableLine::Condition || outerClose.text != "}" ||
                outerClose.indent != lines_[k].indent) {
                continue;
            }
            std::string outerCond = conditionOf(lines_[k]);
            std::string innerCond = conditionOf(inner);
            if (outerCond.empty() || innerCond.empty()) continue;
            lines_[k].text = "if (" + outerCond + " && " + innerCond + ") {";
            for (size_t j = k + 2; j < innerClose; ++j) --lines_[j].indent;
            lines_.erase(lines_.begin() + static_cast<long>(innerClose));  // inner close
            lines_.erase(lines_.begin() + static_cast<long>(k + 1));       // inner open
            changed = true;
            break;
        }
    }
}

void Renderer::dropUnusedLabels() {
    std::unordered_set<std::string> used;
    for (const ReadableLine& line : lines_) {
        size_t pos = line.text.find("goto L");
        if (pos == std::string::npos) continue;
        size_t start = pos + 5;
        size_t end = line.text.find(';', start);
        used.insert(line.text.substr(start, end == std::string::npos ? std::string::npos : end - start));
    }
    std::vector<ReadableLine> kept;
    kept.reserve(lines_.size());
    for (ReadableLine& line : lines_) {
        if (line.kind == ReadableLine::Label && line.text.size() > 1 &&
            line.text.back() == ':') {
            std::string name = line.text.substr(0, line.text.size() - 1);
            if (name.size() > 1 && name[0] == 'L' && used.count(name.substr(1)) == 0) continue;
        }
        kept.push_back(std::move(line));
    }
    lines_.swap(kept);
}

ReadableScript Renderer::run() {
    ReadableScript result;
    if (!decode()) {
        result.error = "truncated bytecode";
        return result;
    }
    // empty events (end + nops) carry no logic; say so instead of echoing `return`
    bool empty = true;
    for (const Ins& ins : ins_) {
        if (ins.op != 0x20 && ins.op != 0x00) {
            empty = false;
            break;
        }
    }
    if (empty) {
        emit(0, ReadableLine::Statement, "// 空事件（end + nop）", 0);
        result.lines = lines_;
        result.ok = true;
        return result;
    }
    collectTargets();
    consumed_.assign(ins_.size(), false);
    renderRange(0, static_cast<int>(ins_.size()), 0);
    dropUnusedLabels();
    mergeNestedIfs();
    dropUnusedLabels();
    result.ok = true;
    result.lines = std::move(lines_);
    result.dialogue = std::move(dialogue_);
    return result;
}

}  // namespace

const char* cnFuncName(uint32_t id) {
    const CnFunc* func = findCnFunc(id);
    return func ? func->name : nullptr;
}

int cnFuncArity(uint32_t id) {
    const CnFunc* func = findCnFunc(id);
    return func ? func->arity : -1;
}

size_t readableOpSize(uint8_t opcode) { return opSize(opcode); }

std::vector<DecodedIns> decodeInstructions(const std::vector<uint8_t>& code) {
    std::vector<DecodedIns> out;
    size_t position = 0;
    while (position < code.size()) {
        DecodedIns ins;
        ins.offset = static_cast<uint32_t>(position);
        uint8_t raw = code[position];
        ins.op = raw & 0x7F;
        ins.relative = (raw & 0x80) != 0;
        size_t size = opSize(ins.op);
        if (position + size > code.size()) {
            ins.op = 0xFF;  // truncated marker
            out.push_back(ins);
            break;
        }
        const uint8_t* operand = code.data() + position + 1;
        switch (ins.op) {
            case 0x13:
            case 0x14:
            case 0x18:
            case 0x19:
            case 0x1A:
            case 0x1B:
            case 0x1C:
            case 0x1D:
            case 0x1E:
            case 0x21:
            case 0x24:
                ins.operand = readU32(operand);
                break;
            case 0x22:
                ins.operand = readU16(operand);
                break;
            case 0x17:
                ins.operand = readU32(operand);
                break;
            case 0x23:
                ins.operand = operand[0];
                break;
            default:
                ins.operand = 0;
                break;
        }
        out.push_back(ins);
        position += size;
    }
    return out;
}

ReadableScript renderReadable(const Script& script) {
    Renderer renderer(script);
    return renderer.run();
}

}  // namespace hm
