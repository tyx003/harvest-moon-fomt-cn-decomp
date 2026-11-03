-- FOMT CN 角色瓦片抓取 v3 (mGBA Lua, Lua 5.1 兼容)
-- 不依赖固定 tile 号；每帧扫描 OAM 里所有调色板 0 的条目，
-- 遇到没见过的 tile 就把它 32 字节打出来。

local OBJ_VRAM = 0x06010000
local OAM      = 0x07000000
local MAP_OBJ  = 0x02005CF8

local function fl(x) return math.floor(x) end
local function hex8(v) return string.format("%02x", v) end

-- 已见过的 tile（键 = tile 号 + 内容哈希）
local seenTile = {}
local seenOam  = {}
local scanTick = 0
local tileCount = 0

local function tileHash(t)
    local h = 0
    local base = OBJ_VRAM + t * 32
    for i = 0, 31 do
        h = (h * 33 + emu:read8(base + i)) % 2147483647
    end
    return h
end

local function dumpTile(t)
    local parts = {}
    local base = OBJ_VRAM + t * 32
    for i = 0, 31 do
        parts[#parts+1] = hex8(emu:read8(base + i))
    end
    return table.concat(parts)
end

local function oamScan()
    local entries = {}
    local oamSig = {}
    for e = 0, 127 do
        local b = OAM + e * 8
        local a0 = emu:read16(b)
        local a1 = emu:read16(b + 2)
        local a2 = emu:read16(b + 4)
        local mode = fl(a0 / 1024) % 4
        local pal  = fl(a2 / 4096) % 16
        if mode ~= 2 and pal == 0 then
            local tile = a2 % 1024
            local shape = fl(a0 / 16384) % 4
            local size  = fl(a1 / 16384) % 4
            local x = a1 % 512
            local y = a0 % 256
            entries[#entries+1] = { e = e, tile = tile, shape = shape, size = size, x = x, y = y }
            oamSig[#oamSig+1] = string.format("%d:%d:%d%d", e, tile, shape, size)
        end
    end
    local sig = table.concat(oamSig, ",")
    if not seenOam[sig] then
        seenOam[sig] = true
        local x = fl(emu:read32(MAP_OBJ + 8) / 65536)
        local y = fl(emu:read32(MAP_OBJ + 12) / 65536)
        local desc = {}
        for _, en in ipairs(entries) do
            desc[#desc+1] = string.format("%d@(%d,%d)t%d", en.e, en.x, en.y, en.tile)
        end
        console:log(string.format("###OAM pos=(%d,%d) [%s]", x, y, table.concat(desc, " ")))
    end
    return entries
end

local function tick()
    scanTick = scanTick + 1
    if scanTick % 3 ~= 0 then return end
    local entries = oamScan()
    -- 收集本帧引用到的 tile（含多 tile 片段）
    local want = {}
    for _, en in ipairs(entries) do
        local w, h = 8, 8
        local shape, size = en.shape, en.size
        if shape == 0 then
            if size == 0 then w, h = 8, 8 elseif size == 1 then w, h = 16, 16 elseif size == 2 then w, h = 32, 32 else w, h = 64, 64 end
        elseif shape == 1 then
            if size == 0 then w, h = 16, 8 elseif size == 1 then w, h = 32, 8 elseif size == 2 then w, h = 32, 16 else w, h = 64, 32 end
        else
            if size == 0 then w, h = 8, 16 elseif size == 1 then w, h = 8, 32 elseif size == 2 then w, h = 16, 32 else w, h = 32, 64 end
        end
        local n = (w / 8) * (h / 8)
        for k = 0, n - 1 do want[en.tile + k] = true end
    end
    for t = 0, 1023 do
        if want[t] then
            local h = tileHash(t)
            local key = t .. ":" .. h
            if not seenTile[key] then
                seenTile[key] = true
                tileCount = tileCount + 1
                console:log(string.format("###TILE %d t=%d h=%d", tileCount, t, h))
                console:log("###TD " .. dumpTile(t))
            end
        end
    end
end

callbacks:add("frame", tick)
console:log("=== 瓦片抓取 v3 启动 ===")
console:log("走动 / 转向，新瓦片会以 ###TILE / ###TD 输出")
