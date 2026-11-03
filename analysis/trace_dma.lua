-- FOMT CN 角色帧地址抓取 v5 (mGBA Lua, Lua 5.1)
-- 修正：转存条目按 4 字节扫描，不假设对齐

local QUEUE_START = 0x02038000
local QUEUE_END   = 0x0203D000
local FRAME_WORDS = 112      -- 0x70 个字 = 448 字节

local seen = {}
local total = 0
local scanTick = 0

local function fl(x) return math.floor(x) end

local function scan()
    local a = QUEUE_START
    while a < QUEUE_END do
        local src = emu:read32(a)
        local dst = emu:read32(a + 4)
        local ctl = emu:read32(a + 8)
        if dst >= 0x06010000 and dst < 0x06020000 then
            local words = ctl % 65536
            if words == FRAME_WORDS and src >= 0x08000000 and src < 0x08800000 then
                local key = string.format("%08x", src)
                if not seen[key] then
                    seen[key] = true
                    total = total + 1
                    console:log(string.format("###F %d  src=0x%08X  dst=0x%08X  tile=%d",
                        total, src, dst, fl((dst - 0x06010000) / 32)))
                end
            end
        end
        a = a + 4
    end
end

local function tick()
    scanTick = scanTick + 1
    if scanTick % 3 == 0 then scan() end
end

callbacks:add("frame", tick)
console:log("=== 帧地址抓取 v5 启动 (4字节扫描) ===")
console:log("请先关掉 v3 那个脚本")
console:log("走动 / 转向，每个新帧打印 ###F src=... dst=... tile=...")
