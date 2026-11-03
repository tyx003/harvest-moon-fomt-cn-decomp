-- trace_events.lua -- 记录每条轨道"当前播放位置"的完整变化序列
--
-- 原理：轨道状态块的第一个字段是 currentPointer（指向 ROM 里的音序数据）。
-- 引擎每读掉一个事件，它就往前跳一次。把跳变序列记下来，
-- 就等于拿到了"真实的事件边界"，可以反推每个操作码的字节数。
--
-- 用法：
--   Tools -> Scripting -> Load script -> trace_events.lua
--   音乐播着时敲：  trace()
--   等 10~15 秒
--   敲：            report()
--   把输出整段发回
--
-- 输出示例：
--   0x02000130  (37 次)
--     0x082A4B1B 0x082A4B1C 0x082A4B1F 0x082A4B22 ...
--     以上相邻两个值的差 = 该处事件的字节数

local SCAN_BASE = 0x02000100
local SCAN_LEN = 0x200
local MAX_KEEP = 80

local slots = {}      -- address -> {values = {...}, count = n}
local active = false
local frame = 0

local function hex(v) return string.format("0x%08X", v) end
local function isRom(v) return v >= 0x08000000 and v < 0x08800000 end

local function find_slots()
    slots = {}
    for off = 0, SCAN_LEN - 4, 4 do
        local addr = SCAN_BASE + off
        local v = emu:read32(addr)
        if isRom(v) then
            slots[addr] = { last = v, values = { v }, count = 0 }
        end
    end
    console:log(string.format("trace_events: 找到 %d 个轨道指针槽位", (function()
        local n = 0
        for _ in pairs(slots) do n = n + 1 end
        return n
    end)()))
end

function trace()
    find_slots()
    active = true
    console:log("trace_events: 开始记录")
end

local function step()
    frame = frame + 1
    if not active then return end
    for addr, slot in pairs(slots) do
        local v = emu:read32(addr)
        if v ~= slot.last then
            slot.last = v
            slot.count = slot.count + 1
            if #slot.values < MAX_KEEP then
                slot.values[#slot.values + 1] = v
            end
        end
    end
end

function report()
    active = false
    for addr, slot in pairs(slots) do
        if slot.count > 0 then
            console:log(string.format("%s  (%d 次变化)", hex(addr), slot.count))
            local line = "   "
            for i, v in ipairs(slot.values) do
                line = line .. hex(v) .. " "
                if i % 6 == 0 then
                    console:log(line)
                    line = "   "
                end
            end
            if line ~= "   " then console:log(line) end
        end
    end
end

console:log("trace_events 已加载。音乐播放时敲 trace()，10 秒后 report()。")
callbacks:add("frame", step)
