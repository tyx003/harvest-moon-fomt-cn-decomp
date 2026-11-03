-- sample_watch.lua -- 记录引擎"当前正在播放的采样指针"
--
-- 原理：每个声道结构里有一个字段保存当前采样地址（之前实测在 0x02001D64 附近）。
-- 音乐播放时这个值会随音符改变。把它记录下来，就能知道游戏实际用了哪些采样，
-- 从而校准我们的 voice → sample 映射。
--
-- 用法：
--   Tools -> Scripting -> Load script -> sample_watch.lua
--   播放音乐（建议把 PSG 关掉，只留 FIFO）
--   敲：  swatch()
--   等 10~20 秒
--   敲：  sreport()
--   把输出发回

local SCAN_BASE = 0x02001C00
local SCAN_LEN  = 0x600
local LO, HI = 0x080E0000, 0x08300000   -- 放宽：采样表 / 波形表 / 音色表

local seen = {}
local order = {}
local active = false
local frame = 0
local last = {}

local function hex(v) return string.format("0x%08X", v) end

function swatch()
    seen = {}
    order = {}
    last = {}
    active = true
    frame = 0
    console:log("sample_watch: 开始记录")
end

local function step()
    frame = frame + 1
    if not active then return end
    for addr = SCAN_BASE, SCAN_BASE + SCAN_LEN - 4, 4 do
        local v = emu:read32(addr)
        if v >= LO and v < HI then
            if last[addr] ~= v then
                last[addr] = v
                if not seen[v] then
                    seen[v] = { frame = frame, addr = addr }
                    order[#order + 1] = v
                end
            end
        end
    end
end

function sreport()
    active = false
    console:log(string.format("==== 共记录 %d 个不同的采样指针 ====", #order))
    for i, v in ipairs(order) do
        local rec = seen[v]
        console:log(string.format("  %s   首次出现 f%-5d 来自 %s", hex(v), rec.frame, hex(rec.addr)))
    end
end

console:log("sample_watch 已加载。播放音乐时敲 swatch()，10 秒后 sreport()。")
callbacks:add("frame", step)
