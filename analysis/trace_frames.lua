-- FOMT CN 角色行走帧追踪 (mGBA Lua, 兼容 Lua 5.1)
-- Tools -> Scripting -> 打开本文件
-- 换方向 / 走动时，每出现一个新帧就打印一次
-- 最后把窗口内容复制出来

local OBJ_VRAM   = 0x06010000      -- OBJ tile 基址
local TILE_START = 128             -- 角色图形被 DMA 到的起始 tile
local TILE_COUNT = 14              -- 每帧 14 个 tile
local FRAME_SIZE = TILE_COUNT * 32 -- 448 字节
local BASE       = OBJ_VRAM + TILE_START * 32

local MAP_OBJ    = 0x02005CF8      -- 地图对象（+8 x, +C y）
local OAM        = 0x07000000

local function floor(x) return math.floor(x) end

local function hashFrame()
    local h = 0
    for i = 0, FRAME_SIZE - 1 do
        local b = emu:read8(BASE + i)
        h = (h * 33 + b) % 2147483647
    end
    return h
end

local function hex32(a)
    return string.format("%08x", emu:read32(a))
end

local function oamInfo()
    local out = {}
    for e = 0, 127 do
        local base = OAM + e * 8
        local a0 = emu:read16(base)
        local a1 = emu:read16(base + 2)
        local a2 = emu:read16(base + 4)
        local pal = floor(a2 / 4096) % 16
        if pal == 0 then
            local tile = a2 % 1024
            local shape = floor(a0 / 16384) % 4
            local size = floor(a1 / 16384) % 4
            out[#out+1] = string.format("%d/t%d/s%d%d", e, tile, shape, size)
        end
    end
    return table.concat(out, " ")
end

local lastHash = -1
local seen = {}
local frameNo = 0
local total = 0

local function tick()
    frameNo = frameNo + 1
    local h = hashFrame()
    if h ~= lastHash then
        lastHash = h
        if not seen[h] then
            seen[h] = true
            total = total + 1
            local x = floor(emu:read32(MAP_OBJ + 8) / 65536)
            local y = floor(emu:read32(MAP_OBJ + 12) / 65536)
            local parts = {}
            for i = 0, FRAME_SIZE - 1, 4 do
                parts[#parts+1] = hex32(BASE + i)
            end
            console:log(string.format("###FRAME %d  hash=%d  pos=(%d,%d)  oam=[%s]",
                total, h, x, y, oamInfo()))
            console:log("###DATA " .. table.concat(parts, ""))
        end
    end
end

callbacks:add("frame", tick)
console:log("=== 行走帧追踪已启动 ===")
console:log("请走动 / 转向，每个新帧会打印 ###FRAME 和 ###DATA")
console:log("完成后把整个窗口内容复制给我")
