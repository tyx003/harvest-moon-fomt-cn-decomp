-- note_trace.lua -- 让引擎"告诉我们"音符和时刻
--
-- 每个槽位保存轨道的当前播放位置。每帧检查：
--   如果位置变了，并且新位置上的字节 < 0x80（音符起始），
--   就读出 key / velocity / duration 并以 (帧号, 槽位, key, vel, dur) 记录。
--
-- 这样得到的是**引擎实际执行的音符时间轴**，不用再猜操作码语义。
--
-- 用法：
--   Tools -> Scripting -> Load script -> note_trace.lua
--   音乐播放时敲：  nt()
--   等 20 秒
--   敲：            ntrep()
--   把输出整段发回

local SLOTS = { 0x02000130, 0x02000180, 0x020001D0, 0x02000220, 0x02000270,
                0x020002C0, 0x02000310, 0x02000360 }
local MAX_EVENTS = 1500

local last = {}
local events = {}
local active = false
local frame = 0

local function hex(v) return string.format("0x%08X", v) end

function nt()
    last = {}
    events = {}
    active = true
    frame = 0
    for i, addr in ipairs(SLOTS) do
        last[i] = emu:read32(addr)
    end
    console:log("note_trace: 开始记录音符时间轴")
end

local function step()
    frame = frame + 1
    if not active then return end
    for i, addr in ipairs(SLOTS) do
        local pos = emu:read32(addr)
        if pos ~= last[i] and pos >= 0x08000000 and pos < 0x08800000 then
            local b0 = emu:read8(pos)
            if b0 < 0x80 then
                local vel = emu:read8(pos + 1)
                local dur = emu:read8(pos + 2)
                if vel < 0x80 and #events < MAX_EVENTS then
                    events[#events + 1] = string.format("%d,%d,%d,%d,%d",
                        frame, i, b0, vel, dur)
                end
            end
            last[i] = pos
        end
    end
end

function ntrep()
    active = false
    console:log(string.format("==== %d 个音符事件（frame,slot,key,vel,dur）====", #events))
    for _, e in ipairs(events) do
        console:log(e)
    end
end

console:log("note_trace 已加载。播放音乐时敲 nt()，20 秒后 ntrep()。")
callbacks:add("frame", step)
