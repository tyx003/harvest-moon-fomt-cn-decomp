-- sound_dump.lua -- 把声音引擎状态结构（gSoundInfo）整块倒出来
--
-- 用法：mGBA -> Tools -> Scripting -> Load script -> 选本文件
-- 进游戏、音乐正在播的时候，在控制台敲：
--     dumpinfo()
--
-- 输出：0x02001C30 起 0x400 字节的十六进制 + 每个潜在指针
-- 目的：看清 SoundChannel 数组的布局，找到 track / voicegroup / currentPointer 字段，
--       进而定位歌曲表（song table）和音序数据（track data），最终导出 MIDI。
--
-- 如果还想看某一段（比如把引擎状态全扫一遍），可以敲：
--     dumpat(0x02002000, 0x200)

local BASE = 0x02001C30

local function hex(v)
    return string.format("%08X", v)
end

local function dump_range(base, length)
    console:log(string.format("---- dump 0x%08X .. 0x%08X ----", base, base + length - 1))
    for off = 0, length - 1, 16 do
        local line = string.format("%08X  ", base + off)
        for i = 0, 15 do
            line = line .. string.format("%02X ", emu:read8(base + off + i))
        end
        line = line .. " | "
        for i = 0, 12, 4 do
            local v = emu:read32(base + off + i)
            if v >= 0x08000000 and v < 0x08800000 then
                line = line .. string.format("%08X ", v)
            else
                line = line .. "........ "
            end
        end
        console:log(line)
    end
end

function dumpinfo()
    dump_range(BASE, 0x400)
end

function dumpat(addr, length)
    dump_range(addr, length or 0x100)
end

console:log("sound_dump 已加载。音乐播放时敲 dumpinfo() 即可。")
console:log("把输出整段发回，我来解析 SoundChannel 布局。")
