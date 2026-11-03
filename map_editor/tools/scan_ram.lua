-- scan_ram.lua -- 全 EWRAM + IWRAM 扫描：找出所有指向"采样/波形表"的指针
--
-- 上一版只扫了声音状态区（0x600 字节），没找到钢琴/风琴的采样指针。
-- 这一版把整个 256 KB EWRAM 和 32 KB IWRAM 都扫一遍，并给出完整清单：
--   哪些地址保存着 0x0813B000–0x0829C000 范围内的指针，具体指向哪里。
--
-- 用法：
--   Tools -> Scripting -> Load script -> scan_ram.lua
--   音乐播放时敲：  go()
--   等 5 秒（自动分帧扫完）
--   敲：            rep()
--   把输出发回

local EWRAM = { base = 0x02000000, size = 0x40000 }
local IWRAM = { base = 0x03000000, size = 0x8000 }
local CHUNK = 0x1000
local LO, HI = 0x0813B000, 0x0829C000

local hits = {}          -- addr -> value
local cursor = 0
local region = 1
local running = false
local done = false

local function hex(v) return string.format("0x%08X", v) end

local function bounds()
    if region == 1 then return EWRAM.base, EWRAM.size end
    return IWRAM.base, IWRAM.size
end

function go()
    hits = {}
    cursor = 0
    region = 1
    running = true
    done = false
    console:log("scan_ram: 开始扫描 EWRAM + IWRAM")
end

local function step()
    if not running then return end
    local base, size = bounds()
    local start = base + cursor
    for off = 0, CHUNK - 4, 4 do
        local addr = start + off
        local v = emu:read32(addr)
        if v >= LO and v < HI then
            hits[addr] = v
        end
    end
    cursor = cursor + CHUNK
    if cursor >= size then
        if region == 1 then
            region = 2
            cursor = 0
        else
            running = false
            done = true
            console:log("scan_ram: 扫描完成，敲 rep()")
        end
    end
end

function rep()
    local n = 0
    for _ in pairs(hits) do n = n + 1 end
    console:log(string.format("==== 命中 %d 个指针（范围 0x0813B000-0x0829C000）====", n))
    -- 按目标地址排序输出
    local list = {}
    for addr, v in pairs(hits) do list[#list + 1] = { addr = addr, value = v } end
    table.sort(list, function(a, b) return a.value < b.value end)
    for _, item in ipairs(list) do
        local zone = "采样"
        if item.value < 0x0813B800 then
            zone = "音色表/其它"
        elseif item.value < 0x0813BE00 then
            zone = "波形表"
        end
        console:log(string.format("  %s -> %s   %s", hex(item.addr), hex(item.value), zone))
    end
end

console:log("scan_ram 已加载。播放音乐时敲 go()，几秒后 rep()。")
callbacks:add("frame", step)
