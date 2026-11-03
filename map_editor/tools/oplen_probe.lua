-- oplen_probe.lua -- 采集"位置 -> 下一个位置"的样本，用来反推每个操作码的字节数
--
-- 原理：轨道指针每消费一个事件就前进 N 字节。把相邻两次观测到的位置相减，
-- 就得到这期间消费的字节数。因为 Lua 每帧只能采样一次，快速轨道一次可能
-- 跨越多个事件；但大量样本里"出现次数最多的差值"就是单事件的真实长度。
--
-- 用法：
--   Tools -> Scripting -> Load script -> oplen_probe.lua
--   音乐播放时敲：  op()
--   等 20 秒
--   敲：            oprep()
--   把输出发回
--
-- 输出格式：
--   slot  pos        delta
--   0     0x82A4B1D  3
-- 我会拿 pos 去 ROM 里查那个字节，再统计每个操作码的常见 delta。

local SLOTS = { 0x02000130, 0x02000180, 0x020001D0, 0x02000220, 0x02000270,
                0x020002C0, 0x02000310, 0x02000360 }
local MAX_KEEP = 90

local last = {}
local samples = {}
local active = false

local function hex(v) return string.format("0x%08X", v) end

function op()
    last = {}
    samples = {}
    active = true
    for i, addr in ipairs(SLOTS) do
        last[i] = emu:read32(addr)
        samples[i] = {}
    end
    console:log("oplen_probe: 开始采集")
end

local function step()
    if not active then return end
    for i, addr in ipairs(SLOTS) do
        local v = emu:read32(addr)
        local prev = last[i]
        if v ~= prev and prev ~= nil then
            local delta = v - prev
            -- 只记录"向前小步"（1..8 字节）；跳转/循环不计
            if delta > 0 and delta <= 8 and #samples[i] < MAX_KEEP then
                samples[i][#samples[i] + 1] = string.format("%s %d", hex(prev), delta)
            end
            last[i] = v
        end
    end
end

function oprep()
    active = false
    for i, list in ipairs(samples) do
        if #list > 0 then
            console:log(string.format("==== slot %d (%d 样本) ====", i, #list))
            for k, s in ipairs(list) do
                console:log("  " .. s)
            end
        end
    end
end

console:log("oplen_probe 已加载。播放音乐时敲 op()，20 秒后 oprep()。")
callbacks:add("frame", step)
