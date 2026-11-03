-- scan_ewram.lua -- 扫描整个 EWRAM，找出"会自己前进"的 ROM 指针
--
-- 原理：音乐播放时，每条轨道的 currentPointer 会不断往后走（指向音序数据），
--       采样指针也会走。它们是 EWRAM 里唯一"值是 ROM 地址且在变化"的 32 位量。
--
-- 用法：
--   Tools -> Scripting -> Load script -> scan_ewram.lua
--   音乐播放时敲：  start()
--   等 10 秒（脚本会自动跑完一轮 EWRAM 扫描并持续报告）
--   敲：            report()
--   把输出发回。
--
-- 输出示例：
--   [f120] 0x02001D64  0x0813BB38 -> 0x0813BCD8   (+0x1A0)
--   [f121] 0x02001E24  0x080E4F4C -> 0x080E4F52   (+0x6)
--
-- 步进很小的（+1..+0x40）就是轨道指针；步进大的多半是采样指针。

local START = 0x02000000
local END   = 0x02040000
local CHUNK = 0x1000          -- 每帧扫 4 KB
local CHANGES = {}            -- addr -> {old, new, count}

local cursor = 0
local prev = {}
local running = false
local pass = 0

local function hex(v) return string.format("0x%08X", v) end
local function isRom(v) return v >= 0x08000000 and v < 0x08800000 end

function start()
    cursor = 0
    prev = {}
    running = true
    pass = pass + 1
    console:log(string.format("scan_ewram: 开始第 %d 轮扫描", pass))
end

local function step()
    if not running then return end
    if cursor >= END - START then
        running = false
        console:log(string.format("scan_ewram: 第 %d 轮扫描完成，敲 report() 看结果", pass))
        return
    end
    local base = START + cursor
    for off = 0, CHUNK - 4, 4 do
        local addr = base + off
        local v = emu:read32(addr)
        local old = prev[addr]
        prev[addr] = v
        if old ~= nil and old ~= v and isRom(v) and isRom(old) then
            local delta = v - old
            if delta > 0 and delta < 0x2000 then
                local rec = CHANGES[addr]
                if rec == nil then
                    CHANGES[addr] = { old = old, new = v, count = 1 }
                    console:log(string.format("[f%d] %s  %s -> %s  (+0x%X)",
                        emu:currentFrame(), hex(addr), hex(old), hex(v), delta))
                else
                    rec.new = v
                    rec.count = rec.count + 1
                end
            end
        end
    end
    cursor = cursor + CHUNK
end

function report()
    local n = 0
    for _ in pairs(CHANGES) do n = n + 1 end
    console:log(string.format("==== 共 %d 个地址发生过前进 ====", n))
    for addr, rec in pairs(CHANGES) do
        console:log(string.format("  %s  %s -> %s  (%d 次)",
            hex(addr), hex(rec.old), hex(rec.new), rec.count))
    end
end

console:log("scan_ewram 已加载。音乐播放时敲 start()，10 秒后敲 report()。")
callbacks:add("frame", step)
