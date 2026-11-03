-- scan_mem.lua (v2) -- 在 EWRAM + IWRAM 里找"会自己前进"的 ROM 指针
--
-- v1 的 bug：每轮只把地址访问一次，没有第二次比较的机会 -> 永远测不到变化。
-- v2 改成连续多轮扫描，同一地址在第 2 轮起才能和上一轮的值比较。
--
-- 用法：
--   Tools -> Scripting -> Load script -> scan_mem.lua
--   音乐播放时敲： start()
--   等 30~40 秒（脚本自己跑多轮）
--   敲：          report()
--
-- 输出判读：
--   步进 +1..+0x40   -> 轨道指针（音序数据在走）
--   步进 +0x100 以上 -> 采样指针

local REGIONS = {
    { name = "EWRAM", base = 0x02000000, size = 0x40000 },
    { name = "IWRAM", base = 0x03000000, size = 0x8000 },
}
local CHUNK = 0x1000     -- 每帧扫 4 KB
local PASSES = 12        -- 目标轮数

local cursor = 0
local region = 1
local prev = {}
local changes = {}
local passes = 0
local running = false

local function hex(v) return string.format("0x%08X", v) end
local function isRom(v) return v >= 0x08000000 and v < 0x08800000 end

function start()
    cursor = 0
    region = 1
    prev = {}
    changes = {}
    passes = 0
    running = true
    console:log("scan_mem: 开始（每帧 4 KB，目标 " .. PASSES .. " 轮）")
end

local function advance_region()
    if region < #REGIONS then
        region = region + 1
        cursor = 0
        return
    end
    region = 1
    cursor = 0
    passes = passes + 1
    if passes >= PASSES then
        running = false
        console:log(string.format("scan_mem: 完成 %d 轮扫描，敲 report() 看结果", passes))
    end
end

local function step()
    if not running then return end
    local reg = REGIONS[region]
    local base = reg.base + cursor
    for off = 0, CHUNK - 4, 4 do
        local addr = base + off
        local v = emu:read32(addr)
        local old = prev[addr]
        prev[addr] = v
        if old ~= nil and old ~= v and isRom(v) and isRom(old) then
            local delta = v - old
            if delta > 0 and delta < 0x2000 then
                local rec = changes[addr]
                if rec == nil then
                    changes[addr] = { old = old, new = v, count = 1, pass = passes }
                    console:log(string.format("[f%d] %s %s -> %s (+0x%X)",
                        emu:currentFrame(), hex(addr), hex(old), hex(v), delta))
                else
                    rec.new = v
                    rec.count = rec.count + 1
                end
            end
        end
    end
    cursor = cursor + CHUNK
    if cursor + CHUNK > reg.size then advance_region() end
end

function report()
    local n = 0
    for _ in pairs(changes) do n = n + 1 end
    console:log(string.format("==== %d 个地址发生过前进（扫了 %d 轮）====", n, passes))
    for addr, rec in pairs(changes) do
        console:log(string.format("  %s  %s -> %s  (%d 次)",
            hex(addr), hex(rec.old), hex(rec.new), rec.count))
    end
end

console:log("scan_mem v2 已加载。音乐播放时敲 start()，约 40 秒后敲 report()。")
callbacks:add("frame", step)
