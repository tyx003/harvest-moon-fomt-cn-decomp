-- mGBA Lua v3: 验证 0x0200207C 到底是不是脚本 VM
-- 脚本 VM 的特征:
--   +0x08 = pc   (应该 < CODE 大小，比如几千)
--   +0x10 = 字符串个数
--   +0x14 = 字符串偏移表指针
--   +0x18 = 字符串数据指针
--   +0x1B4 = 栈指针 sp
--   +0x34C = vtable 0x080E6C64
--   +0x350 = ?
--   +0x354 = 场景对象

local VT = 0x080E6C64
local frames = 0
local last = ""

local function rd(addr) return emu:read32(addr) end
local function u16(addr) return emu:read16(addr) end

local function tick()
    frames = frames + 1
    if frames % 60 ~= 0 then return end

    local vm = nil
    for base = 0x02000000, 0x0203F000, 4 do
        if rd(base + 0x34C) == VT then vm = base; break end
    end
    if not vm then
        if last ~= "none" then console:log("没找到 VM"); last = "none" end
        return
    end

    local s = string.format(
        "VM=0x%08X | pc=0x%X len=0x%X | strCnt=%d | strOff=0x%08X | strData=0x%08X | sp=%d | [350]=0x%08X | [354]=0x%08X | [358]=0x%08X",
        vm, rd(vm+0x08), rd(vm+0x0C), rd(vm+0x10), rd(vm+0x14), rd(vm+0x18), rd(vm+0x1B4),
        rd(vm+0x350), rd(vm+0x354), rd(vm+0x358))

    if s ~= last then
        last = s
        console:log(s)
        -- 顺便 dump 脚本指针附近的几个字段
        console:log(string.format("    +00:%08X +04:%08X +08:%08X +0C:%08X", rd(vm), rd(vm+4), rd(vm+8), rd(vm+0xC)))
        console:log(string.format("    +10:%08X +14:%08X +18:%08X +1C:%08X", rd(vm+0x10), rd(vm+0x14), rd(vm+0x18), rd(vm+0x1C)))
        console:log(string.format("    +340:%08X +344:%08X +348:%08X +34C:%08X", rd(vm+0x340), rd(vm+0x344), rd(vm+0x348), rd(vm+0x34C)))
        console:log(string.format("    +350:%08X +354:%08X +358:%08X +35C:%08X", rd(vm+0x350), rd(vm+0x354), rd(vm+0x358), rd(vm+0x35C)))
    end
end

callbacks:add("frame", tick)
console:log("v3 启动：验证 VM 结构")