-- track_time.lua -- 记录"某一条轨道"的位置变化及对应帧号
--
-- 目的：得到 ROM 字节 ↔ 时间的对照表，从而推断每个命令消耗多少 tick。
--
-- 轨道状态块的第一个字段是当前播放位置（ROM 指针），块之间间隔 0x50。
-- 实测槽位：0x02000130 / 0x02000180 / 0x020001D0 / 0x02000220 / 0x02000270 ...
--
-- 用法：
--   Tools -> Scripting -> Load script -> track_time.lua
--   音乐播放时敲：  tt(0)      -- 0 = 第一个槽位
--   等 20 秒
--   敲：            tr()
--   把输出发回（换 tt(1)、tt(2) 再来一次可选）

local SLOT_BASE = 0x02000130
local SLOT_STEP = 0x50
local MAX_KEEP = 400

local slot = 0
local last = nil
local events = {}
local active = false
local frame = 0
local baseValue = 0

local function hex(v) return string.format("0x%08X", v) end

function tt(index)
    slot = index or 0
    local addr = SLOT_BASE + slot * SLOT_STEP
    baseValue = emu:read32(addr)
    last = baseValue
    events = {}
    active = true
    frame = 0
    console:log(string.format("track_time: 追踪槽位 %d (%s)，起始位置 %s",
        slot, hex(addr), hex(baseValue)))
end

local function step()
    frame = frame + 1
    if not active then return end
    local addr = SLOT_BASE + slot * SLOT_STEP
    local value = emu:read32(addr)
    if value ~= last then
        if #events < MAX_KEEP then
            events[#events + 1] = string.format("%d:%s", frame, hex(value))
        end
        last = value
    end
end

function tr()
    active = false
    console:log(string.format("==== 槽位 %d：%d 次变化（起始 %s）====", slot, #events, hex(baseValue)))
    local line = "   "
    for i, e in ipairs(events) do
        line = line .. e .. "  "
        if i % 5 == 0 then
            console:log(line)
            line = "   "
        end
    end
    if line ~= "   " then console:log(line) end
end

console:log("track_time 已加载。播放音乐时敲 tt(0)，20 秒后 tr()。")
callbacks:add("frame", step)
