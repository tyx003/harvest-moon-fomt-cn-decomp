-- mGBA Lua: 定位脚本 VM 并监视 [VM+0x350]+0x58 字段
-- 用法: 打开 mGBA，加载 HMCN.gba，Tools -> Scripting -> 粘贴运行
-- 然后走进竹筐商店事件，看控制台输出

local VT        = 0x080E6C64   -- VM 的 vtable (存在 VM+0x34C)
local OFF_VT    = 0x34C
local OFF_CTX   = 0x350        -- 事件上下文对象
local OFF_SCENE = 0x354        -- 场景对象
local FIELD     = 0x58         -- 要找的那个 u16 字段 (相对上下文对象)

local vm = nil
local lastVal = -1
local frames = 0

local function findVM()
    for base = 0x02000000, 0x0203F000, 4 do
        local v = emu:read32(base + OFF_VT)
        if v == VT then return base end
    end
    return nil
end

local function tick()
    frames = frames + 1
    if frames % 30 == 0 then
        vm = findVM()
        if vm then
            local ctx   = emu:read32(vm + OFF_CTX)
            local scene = emu:read32(vm + OFF_SCENE)
            if ctx ~= 0 and ctx >= 0x02000000 and ctx < 0x02040000 then
                local val = emu:read16(ctx + FIELD)
                if val ~= lastVal then
                    lastVal = val
                    console:log(string.format(
                        "[VM=0x%08X] ctx=0x%08X scene=0x%08X  field[+0x58]=%d (0x%04X)",
                        vm, ctx, scene, val, val))
                end
            end
        end
    end
end

callbacks:add("frame", tick)
console:log("VM 扫描已启动，每 30 帧扫一次 EWRAM")
console:log("走到竹筐商店触发事件，观察 field 值")