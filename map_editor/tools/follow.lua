-- follow.lua -- 顺着 0x02001F10 的指针往下跟，找出真正在变的轨道指针
--
-- 用法：
--   1. mGBA -> Tools -> Scripting -> Load script -> follow.lua
--   2. 当前 BGM 播着的时候敲：  tracks()
--   3. 换一首 BGM，再敲一次：  tracks()
--   4. 把两次输出发回
--
-- 输出格式：
--   [slot] 0x02001F60 -> 内部的 ROM 指针
-- 只要两次输出里的 ROM 指针不同，就说明那是"当前歌曲的轨道数据"。

local BASE = 0x02001F10
local SLOTS = 16

local function hex(v) return string.format("0x%08X", v) end

local function isRom(v) return v >= 0x08000000 and v < 0x08800000 end
local function isRam(v) return v >= 0x02000000 and v < 0x02040000 end

-- 打印一个结构里出现的 ROM 指针
local function scan_struct(addr, length, indent)
    local found = 0
    for off = 0, length - 4, 4 do
        local v = emu:read32(addr + off)
        if isRom(v) then
            console:log(string.format("%s+0x%02X: %s", indent, off, hex(v)))
            found = found + 1
        end
    end
    return found
end

function tracks()
    console:log("==== tracks() @" .. hex(BASE) .. " ====")
    for i = 0, SLOTS - 1 do
        local slot = BASE + i * 4
        local v = emu:read32(slot)
        if isRam(v) and v ~= 0 then
            local inner = {}
            for off = 0, 0x40 - 4, 4 do
                local w = emu:read32(v + off)
                if isRom(w) then inner[#inner + 1] = string.format("+0x%02X=%s", off, hex(w)) end
            end
            if #inner > 0 then
                console:log(string.format("[slot %2d] %s = %s   -> %s", i, hex(slot), hex(v),
                    table.concat(inner, " ")))
            end
        elseif isRom(v) then
            console:log(string.format("[slot %2d] %s = %s   (直接是 ROM 指针)", i, hex(slot), hex(v)))
        end
    end
    -- 再深一层：对 0x02001F20 这个结构做展开
    console:log("---- 深入 0x02001F20 ----")
    for off = 0, 0x40 - 4, 4 do
        local w = emu:read32(0x02001F20 + off)
        if isRam(w) then
            console:log(string.format("  [0x02001F20+0x%02X] -> %s", off, hex(w)))
            scan_struct(w, 0x40, "      ")
        end
    end
end

console:log("follow 已加载；BGM 播放时敲 tracks()，换曲后再敲一次。")
