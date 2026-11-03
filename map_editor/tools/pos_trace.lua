-- pos_trace.lua -- 记录所有槽位的"位置变化 + 新位置的字节"
--
-- 上一版只记录"落在音符上"的位置，漏掉了其它轨道（它们的音符可能被同帧消费掉）。
-- 这一版把所有位置变化都记下来，格式：frame,slot,byte,delta
--   byte  = 新位置上的字节（<0x80 表示音符起始）
--   delta = 相对上一次记录的前进字节数
--
-- 用法：
--   Tools -> Scripting -> Load script -> pos_trace.lua
--   音乐播放时敲：  pt()
--   等 10 秒
--   敲：            ptrep()
--   把输出发回

local SLOTS = { 0x02000130, 0x02000180, 0x020001D0, 0x02000220, 0x02000270,
                0x020002C0, 0x02000310, 0x02000360 }
local MAX_EVENTS = 1600

local last = {}
local events = {}
local active = false
local frame = 0

function pt()
    last = {}
    events = {}
    active = true
    frame = 0
    for i, addr in ipairs(SLOTS) do
        last[i] = emu:read32(addr)
    end
    console:log("pos_trace: 开始记录位置变化")
end

local function step()
    frame = frame + 1
    if not active then return end
    for i, addr in ipairs(SLOTS) do
        local pos = emu:read32(addr)
        local prev = last[i]
        if pos ~= prev and pos >= 0x08000000 and pos < 0x08800000 then
            local delta = pos - prev
            if delta > 0 and delta < 0x100 then
                local b = emu:read8(pos)
                if #events < MAX_EVENTS then
                    events[#events + 1] = string.format("%d,%d,%d,%d", frame, i - 1, b, delta)
                end
            end
            last[i] = pos
        end
    end
end

function ptrep()
    active = false
    console:log(string.format("==== %d 条记录（frame,slot,byte,delta）====", #events))
    local line = ""
    for i, e in ipairs(events) do
        line = line .. e .. "  "
        if i % 6 == 0 then
            console:log(line)
            line = ""
        end
    end
    if line ~= "" then console:log(line) end
end

console:log("pos_trace 已加载。播放音乐时敲 pt()，10 秒后 ptrep()。")
callbacks:add("frame", step)
