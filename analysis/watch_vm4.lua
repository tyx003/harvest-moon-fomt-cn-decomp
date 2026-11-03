-- mGBA Lua v4: 读正确的字段 ctx + 0x2158
-- ctx = [VM+0x350]  (实测 0x020025D8)
-- 目标字段 = u16[ctx + 0x214C + 0x0C] = u16[ctx + 0x2158]

local VT       = 0x080E6C64
local OFF_CTX  = 0x350
local FIELD    = 0x2158      -- 修正后的偏移

local frames = 0
local last = nil

local function tick()
    frames = frames + 1
    if frames % 30 ~= 0 then return end

    local vm = nil
    for base = 0x02000000, 0x0203F000, 4 do
        if emu:read32(base + 0x34C) == VT then vm = base; break end
    end
    if not vm then return end

    local ctx = emu:read32(vm + OFF_CTX)
    if ctx == 0 or ctx < 0x02000000 or ctx >= 0x02040000 then return end

    local val = emu:read16(ctx + FIELD)
    local pc  = emu:read32(vm + 0x08)
    local len = emu:read32(vm + 0x0C)
    local sc  = emu:read32(vm + 0x04)

    if val ~= last then
        last = val
        console:log(string.format("ctx=0x%08X  field[+0x2158]=%d (0x%04X)  |  脚本=0x%08X pc=0x%X/%d",
            ctx, val, val, sc, pc, len))
    end
end

callbacks:add("frame", tick)
console:log("v4 启动：监视 ctx+0x2158 (修正偏移)")
console:log("进商店、按A触发竹筐对话，观察这个值")