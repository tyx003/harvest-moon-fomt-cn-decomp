-- track_watch.lua -- 找出"正在前进"的轨道指针
--
-- 思路：音乐播放时，每条轨道的 currentPointer 会一格一格往前挪。
-- 这个脚本每帧扫描 0x02001C00..0x02002400（2 KB，声音引擎状态区），
-- 把"值发生了变化"的 32 位量全部打印出来。
--
-- 用法：
--   Tools -> Scripting -> Load script -> track_watch.lua
--   音乐播放时敲：  watch()
--   等 5~10 秒
--   敲：            report()
--
-- 判读：
--   指向 0x0829D000-0x082B0000 的、且每次只变几字节的 -> 轨道指针（音序数据）
--   指向 0x0813B000-0x0829C000 的、变化较大的      -> 采样指针

local BASE = 0x02001C00
local LEN  = 0x800

local prev = {}
local changes = {}
local running = false
local frame = 0

local function hex(v) return string.format("0x%08X", v) end

local scanBase = BASE
local scanLen = LEN

function watch()
    scanBase = BASE
    scanLen = LEN
    prev = {}
    changes = {}
    running = true
    console:log(string.format("track_watch: 开始监视 %s..%s", hex(scanBase), hex(scanBase + scanLen)))
end

function watchat(base, len)
    scanBase = base
    scanLen = len or 0x400
    prev = {}
    changes = {}
    running = true
    console:log(string.format("track_watch: 开始监视 %s..%s", hex(scanBase), hex(scanBase + scanLen)))
end

local function step()
    frame = frame + 1
    if not running then return end
    for off = 0, scanLen - 4, 4 do
        local addr = scanBase + off
        local v = emu:read32(addr)
        local old = prev[addr]
        prev[addr] = v
        if old ~= nil and old ~= v then
            local rec = changes[addr]
            if rec == nil then
                changes[addr] = { first = old, last = v, count = 1 }
                console:log(string.format("[f%d] %s  %s -> %s", frame, hex(addr), hex(old), hex(v)))
            else
                rec.last = v
                rec.count = rec.count + 1
            end
        end
    end
end

function report()
    local n = 0
    for _ in pairs(changes) do n = n + 1 end
    console:log(string.format("==== %d 个地址在变化 ====", n))
    for addr, rec in pairs(changes) do
        local kind = ""
        if rec.last >= 0x08290000 and rec.last < 0x082B0000 then
            kind = "   <== 音序数据区"
        elseif rec.last >= 0x08100000 and rec.last < 0x08290000 then
            kind = "   <== 采样/数据区"
        end
        console:log(string.format("  %s  %s -> %s  (%d 次)%s",
            hex(addr), hex(rec.first), hex(rec.last), rec.count, kind))
    end
end

function dumpat(addr, length)
    length = length or 0x100
    console:log(string.format("---- dump 0x%08X ----", addr))
    for off = 0, length - 1, 16 do
        local line = string.format("%08X  ", addr + off)
        for i = 0, 15 do
            line = line .. string.format("%02X ", emu:read8(addr + off + i))
        end
        console:log(line)
    end
end

console:log("track_watch 已加载。播放音乐时敲 watch()，几秒后 report()。")
console:log("还可以：watchat(0x02000100, 0x200)  或  dumpat(0x02000180, 0x100)")
callbacks:add("frame", step)
