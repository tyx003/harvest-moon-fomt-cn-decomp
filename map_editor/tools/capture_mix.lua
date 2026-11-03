-- capture_mix.lua -- 尝试把混音缓冲导出成文件（需要 mGBA 的 Lua 支持 io）
--
-- 用法：
--   Tools -> Scripting -> Load script -> capture_mix.lua
--   音乐播放时敲：  capture()      -- 开始
--   等 10 秒
--   敲：            stopcap()      -- 结束
--
-- 它每帧把 EWRAM 里 0x02001C00 起的混音缓冲（0x350 字节）追加写入
-- D:\Gba\mixdump.raw。之后我可以用 Python 把它重排成 WAV。
--
-- 如果控制台报 "io 不可用"，说明 mGBA 的 Lua 没开文件库，
-- 那就改用 mGBA 自带的录制功能（Tools -> Record A/V）。

local BUFFER = 0x02001C00
local LENGTH = 0x350
local PATH = "D:\\Gba\\mixdump.raw"
local file = nil
local frames = 0
local frame = 0

local function hex(v) return string.format("0x%08X", v) end

function capture()
    local ok, handle = pcall(io.open, PATH, "wb")
    if not ok or handle == nil then
        console:log("io 不可用，改录制 A/V 吧")
        return
    end
    file = handle
    frame = 0
    console:log("capture_mix: 开始写 " .. PATH)
end

function stopcap()
    if file then
        file:close()
        file = nil
        console:log(string.format("capture_mix: 结束，共 %d 帧", frames))
    end
end

local function step()
    frame = frame + 1
    if file == nil then return end
    local chunk = {}
    for i = 0, LENGTH - 1 do
        chunk[#chunk + 1] = string.char(emu:read8(BUFFER + i))
    end
    file:write(table.concat(chunk))
    frames = frames + 1
end

console:log("capture_mix 已加载。播放音乐时敲 capture()，10 秒后 stopcap()。")
callbacks:add("frame", step)
