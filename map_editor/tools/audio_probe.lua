-- audio_probe.lua -- 在 mGBA 里找出声音引擎到底从哪里读采样
--
-- 用法：mGBA -> Tools -> Scripting -> Load script -> 选本文件
-- 然后进游戏、让音乐播一会儿，观察 Scripting 控制台的输出。
--
-- 如果 "frame" 回调没有自动触发，可以在控制台里手动敲：
--     scan()      -- 扫一次 SoundInfo
--     magic()     -- 在 IWRAM 里找 "shms" 魔数
--     dump()      -- 打印目前收集到的所有指针
--
-- 判读：
--   看到 0x0817xxxx / 0x0826xxxx  -> 那两块确实是音频，指针就是证据
--   只有 0x02xxxxxx（EWRAM）      -> 采样被预载进内存，要抓载入时机
--   一个都没有                    -> 音乐是 PSG 合成，那两块不是音频

local SOUND_INFO = 0x02001C30   -- 声音引擎状态（由 0x080D1EA6 的字面量得到）
local SCAN_LEN   = 0x800        -- 扫描 2 KB
local EVERY      = 10           -- 每 10 帧扫一次

local frame = 0
local lastDma1S, lastDma1D, lastDma2S = -1, -1, -1
local seen = {}
local order = {}

local function hex(v)
    return string.format("0x%08X", v)
end

local function report(tag, addr, v)
    local page = v - (v % 0x10000)
    local note = ""
    if v >= 0x08100000 and v < 0x08300000 then
        note = "   <== 候选音频区"
    elseif v >= 0x08400000 and v < 0x084C0000 then
        note = "   <== 高熵压缩区"
    end
    console:log(string.format("[f%d] %s @%s = %s (page %s)%s",
        frame, tag, hex(addr), hex(v), hex(page), note))
    seen[v] = tag
    order[#order + 1] = v
end

function scan()
    local found = 0
    for off = 0, SCAN_LEN - 1, 4 do
        local addr = SOUND_INFO + off
        local v = emu:read32(addr)
        if v >= 0x08000000 and v < 0x08800000 and not seen[v] then
            report("SoundInfo", addr, v)
            found = found + 1
        end
    end
    if found == 0 then
        console:log(string.format("[f%d] scan: 没有新的 ROM 指针", frame))
    end
end

function magic()
    local found = false
    for addr = 0x03007000, 0x03008000 - 4, 4 do
        if emu:read32(addr) == 0x68736D53 then
            console:log(string.format("[f%d] 'shms' 魔数在 %s", frame, hex(addr)))
            found = true
        end
    end
    if not found then
        console:log(string.format("[f%d] IWRAM 0x03007000-0x03008000 没找到 'shms'", frame))
    end
end

function dump()
    console:log(string.format("== 已收集 %d 个 ROM 指针 ==", #order))
    for i = 1, #order do
        local v = order[i]
        console:log(string.format("   %s  (%s)", hex(v), seen[v] or "?"))
    end
end


-- ---------------------------------------------------------------------------
-- 变化检测：采样在播放时，通道里的 currentPointer 每帧都在变。
-- 扫描窗口里"值变了并且落在 ROM 区"的地址，极可能就是活跃的采样指针。
-- ---------------------------------------------------------------------------
local lastVals = {}

function track()
    local hits = 0
    for off = 0, SCAN_LEN - 1, 4 do
        local addr = SOUND_INFO + off
        local v = emu:read32(addr)
        local prev = lastVals[addr]
        lastVals[addr] = v
        if prev ~= nil and prev ~= v then
            if v >= 0x08000000 and v < 0x08800000 then
                console:log(string.format("[f%d] 变化 %s: %s -> %s", frame, hex(addr), hex(prev), hex(v)))
                hits = hits + 1
            end
            if hits >= 8 then
                console:log(string.format("[f%d] （本帧变化太多，先省略）", frame))
                return
            end
        end
    end
end

local function onFrame()
    frame = frame + 1

    local dma1S = emu:read32(0x040000BC)
    local dma1D = emu:read32(0x040000C0)
    local dma2S = emu:read32(0x040000C8)
    if dma1S ~= lastDma1S or dma1D ~= lastDma1D then
        console:log(string.format("[f%d] DMA1 SAD=%s DAD=%s", frame, hex(dma1S), hex(dma1D)))
        lastDma1S, lastDma1D = dma1S, dma1D
    end
    if dma2S ~= lastDma2S then
        console:log(string.format("[f%d] DMA2 SAD=%s", frame, hex(dma2S)))
        lastDma2S = dma2S
    end

    if frame == 5 then
        magic()
    end
    if frame % EVERY == 0 then
        scan()
    end
    track()
end

console:log("audio_probe 已加载；SoundInfo = " .. hex(SOUND_INFO))
console:log("进游戏让音乐播一会儿；需要时可手动调用 scan() / magic() / dump()")
callbacks:add("frame", onFrame)
