-- FOMT CN 切图追踪 v2 (mGBA Lua)
-- Tools -> Scripting -> 打开本文件
-- 检测到地图变化时，会把之前的 24 帧状态一起打印出来

local MAP_VAR = 0x02005CFC
local MAP_OBJ = 0x02005CF8
local VM      = 0x0200207C
local VM_CODE = VM + 0x04
local VM_PC   = VM + 0x08
local VM_STK  = VM + 0x24
local VM_SP   = VM + 0x1B4

local frame = 0
local lastMap = -1
local ring = {}
local RINGN = 24

local function rd(a) return emu:read32(a) end

local function snap()
    local map  = rd(MAP_VAR)
    local prev = rd(MAP_OBJ + 0)
    local x    = rd(MAP_OBJ + 8)  >> 16
    local y    = rd(MAP_OBJ + 12) >> 16
    local code = rd(VM_CODE)
    local pc   = rd(VM_PC)
    local sp   = rd(VM_SP)
    local s = {}
    for i = 0, 3 do
        local idx = sp - 1 - i
        if idx >= 0 and idx < 100 then s[i+1] = rd(VM_STK + idx*4) else s[i+1] = -1 end
    end
    return map, string.format("f=%-6d map=%-3d prev=%-3d pos=(%d,%d) vm=0x%08X pc=%-6d sp=%-3d top=[%d,%d,%d,%d]",
        frame, map, prev, x, y, code, pc, sp, s[1], s[2], s[3], s[4])
end

local function push(line)
    ring[#ring+1] = line
    if #ring > RINGN then table.remove(ring, 1) end
end

local function tick()
    frame = frame + 1
    local ok, map, line = pcall(snap)
    if not ok then return end
    if map ~= lastMap then
        console:log("")
        console:log("########## MAP CHANGE " .. lastMap .. " -> " .. map .. " ##########")
        for _, l in ipairs(ring) do console:log("  " .. l) end
        console:log("  >>> " .. line)
        lastMap = map
        ring = {}
    else
        push(line)
    end
end

callbacks:add("frame", tick)
console:log("=== warp tracer v2 started ===")
console:log("走一次出口，地图变化时会把前 24 帧一起打印")
