-- fifo_trace.lua -- 记录三个 FIFO 声道的"当前播放位置"，反推音符起始时间
--
-- 实测：直接声音（FIFO）声道结构在 EWRAM：
--   0x02000CF4 / 0x02000D34 / 0x02000D74   三个声道（间隔 0x40）
--     +0x00 = 采样起始指针
--     +0x04 = 当前播放位置指针（随播放前进）
--
-- 每当 +0x04 跳回 +0x00（或一个更小的值），就是"新音符开始"。
-- 记录这些时刻，就能得到真实的音符时间轴，用来校准我们的解析。
--
-- 用法：
--   Tools -> Scripting -> Load script -> fifo_trace.lua
--   音乐播放时敲：  ftrace()
--   等 15 秒
--   敲：            freport()
--   把输出发回

local CHANNELS = { 0x02000CF4, 0x02000D34, 0x02000D74 }
local MAX_EVENTS = 120

local state = {}
local active = false
local frame = 0

local function hex(v) return string.format("0x%08X", v) end

function ftrace()
    state = {}
    active = true
    frame = 0
    for i, base in ipairs(CHANNELS) do
        state[i] = {
            base = emu:read32(base),
            pos = emu:read32(base + 4),
            events = {},
            count = 0,
        }
    end
    console:log("fifo_trace: 开始记录三个 FIFO 声道")
    for i, s in ipairs(state) do
        console:log(string.format("  声道 %d: start=%s pos=%s", i, hex(s.base), hex(s.pos)))
    end
end

local function step()
    frame = frame + 1
    if not active then return end
    for i, base in ipairs(CHANNELS) do
        local s = state[i]
        local pos = emu:read32(base + 4)
        local start = emu:read32(base)
        if pos ~= s.pos then
            -- 播放位置回退 = 新音符（采样重新开始）
            if pos < s.pos and start ~= 0 then
                s.count = s.count + 1
                if #s.events < MAX_EVENTS then
                    s.events[#s.events + 1] = string.format("f%d:%s", frame, hex(pos))
                end
            end
            s.pos = pos
            s.base = start
        end
    end
end

function freport()
    active = false
    for i, s in ipairs(state) do
        console:log(string.format("==== 声道 %d：%d 次重启 ====", i, s.count))
        local line = "   "
        for k, e in ipairs(s.events) do
            line = line .. e .. "  "
            if k % 6 == 0 then
                console:log(line)
                line = "   "
            end
        end
        if line ~= "   " then console:log(line) end
    end
end

console:log("fifo_trace 已加载。播放音乐时敲 ftrace()，15 秒后 freport()。")
callbacks:add("frame", step)
