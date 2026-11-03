-- mGBA Lua: 诊断脚本 v2 —— 找所有 VM、dump 上下文对象
-- 目标: 找出 ctx + 0x58 到底是什么，以及是否有多份 VM

local VT      = 0x080E6C64
local OFF_VT  = 0x34C
local OFF_CTX = 0x350
local OFF_SCN = 0x354

local frames = 0
local lastCtx = -1
local lastDump = ""

local function findAllVM()
    local list = {}
    for base = 0x02000000, 0x0203F000, 4 do
        if emu:read32(base + OFF_VT) == VT then table.insert(list, base) end
    end
    return list
end

local function hexdump(addr, len)
    local lines = {}
    for row = 0, len - 1, 16 do
        local parts = {}
        for col = 0, 15, 2 do
            table.insert(parts, string.format("%04X", emu:read16(addr + row + col)))
        end
        table.insert(lines, string.format("  +%03X: %s", row, table.concat(parts, " ")))
    end
    return table.concat(lines, "\n")
end

local function tick()
    frames = frames + 1
    if frames % 60 ~= 0 then return end

    local vms = findAllVM()
    if #vms == 0 then
        if lastDump ~= "none" then console:log("没有找到 VM"); lastDump = "none" end
        return
    end

    local vm = vms[1]
    local ctx = emu:read32(vm + OFF_CTX)
    if ctx == 0 or ctx < 0x02000000 or ctx >= 0x02040000 then return end

    local dump = hexdump(ctx, 0x80)
    if ctx ~= lastCtx or dump ~= lastDump then
        lastCtx = ctx
        lastDump = dump
        console:log(string.format("=== VM 数=%d  vm=0x%08X  ctx=0x%08X ===", #vms, vm, ctx))
        for i, v in ipairs(vms) do
            console:log(string.format("   VM[%d]=0x%08X  ctx=0x%08X", i, v, emu:read32(v + OFF_CTX)))
        end
        console:log(dump)
    end
end

callbacks:add("frame", tick)
console:log("v2 启动：每 60 帧 dump 一次 ctx 前 0x80 字节")