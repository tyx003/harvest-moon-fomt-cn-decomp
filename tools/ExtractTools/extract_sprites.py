#!/usr/bin/env python3
"""extract_sprites.py -- 从 HMCN（牧场物语：矿石镇的伙伴们 中文版）ROM 提取立绘与精灵动画。

精灵容器格式（GBA OAM/tile 风格，反编译里已确认，见 decomp/include/hmcn/sprite.h
和 map_editor/src/sprite.cpp）：

  一个 bank 是一段连续的 7 个计数 + 各自紧跟的池：
      counts[0] anims         动画表    每项 4 字节  {u16 length, u16 start}
      counts[1] frames        帧表      每项 16 字节 {4 组 u16 len,start}
      counts[2] oam           OAM 表    每项 8 字节
      counts[3] tiles         图块池    每项 32 字节
      counts[4] palettes      调色板    每项 32 字节（16 色 RGB555）
      counts[5] affines       仿射表    每项 8 字节
      counts[6] instructions  指令池    每项 4 字节  {u16 frame, u16 time}
  counts[i] 的字节宽度依次为 4,16,8,32,32,8,4；池紧跟在对应计数之后。

  animation = instructions[ start : start+length ]，每项给帧号和时长。
  frame     = 4 个子区间：oam / tiles / palettes / affines 的 (start, len)。
  OAM 每项 3 个 u16（attr0/attr1/attr2），是 GBA 的 OBJ 属性：
      attr0: bits0-7 Y，bits10-11 隐藏=2，bits14-15 形状
      attr1: bits0-8 X，bit12 水平翻转，bit13 垂直翻转，bits14-15 大小
      attr2: bits0-9 tile 索引基址，bits12-15 调色板槽
  帧里实际只用到 oam/tiles/palettes（与 C++ 渲染器一致；affine 不参与）。

已知的 3 个大 bank：
  立绘   0x082B3AE0  184 动画 / 184 帧 / 1037 OAM / 11586 图块 / 52 调色板
  物品   0x083ED9FC  493 / 500 / 101 / 1624 / 342
  角色   0x08311B84  2551 / 3009 / 4795 / 24398 / 162
另外还检测出 52 个小“小组件”bank（--sprites 里的 3..54）。

用法：
  python extract_sprites.py                         # 自动找 HMCN.gba → ./sprites
  python extract_sprites.py HMCN.gba sprites
  python extract_sprites.py --rom HMCN.gba --out sprites --banks 0-2
  python extract_sprites.py --rom HMCN.gba --out sprites --banks 2-2 --no-viewer

输出（<out>/）：
  manifest.json                 bank 列表（名字/类别/地址/计数/目录）
  viewer.html                   简单的动画预览页面（用浏览器打开）
  <bank>/frames/frameNNN.png    每一帧渲染好的 PNG（RGBA）
  <bank>/animations.json        每个动画的帧序列 [[frame, time], ...]（time 单位 1/60 s）
  <bank> 的目录名：portraits / items / characters / widgets/widgetNN

依赖：numpy；PNG 由内置小写出器生成（zlib），不需要 PIL。
"""

from __future__ import annotations

import argparse
import json
import os
import re
import struct
import sys
import zlib

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))

# ── ROM 地址与格式常量 ──────────────────────────────────────────────────
ROM_BASE = 0x08000000

# 三个大 bank（地址来自 decomp/include/hmcn/sprite.h）
BIG_BANKS = (
    ("portraits", "立绘", 0x082B3AE0),
    ("items", "物品", 0x083ED9FC),
    ("characters", "角色", 0x08311B84),
)

# 每个池的单项字节数、合理性上限（与 sprite.cpp 一致）
POOL_SIZES = (4, 16, 8, 32, 32, 8, 4)
POOL_LIMITS = (5000, 8000, 20000, 60000, 4000, 100, 20000)

# OBJ 形状/大小 → 像素尺寸（shape 0=方, 1=横, 2=竖）
SIZE_W = ((8, 16, 32, 64), (16, 32, 32, 64), (8, 8, 16, 32))
SIZE_H = ((8, 16, 32, 64), (8, 8, 16, 32), (16, 32, 32, 64))

# 小组件名字表（签名 → 名字）所在文件（可能不存在）
SPRITE_NAMES_FILE = os.path.join(HERE, "..", "src", "data_sprite_names.inc")


def find_rom(arg):
    """确定 ROM 路径：--rom > $HMCN_ROM > ./HMCN.gba > 脚本上两级。"""
    if arg:
        return arg
    for cand in (os.environ.get("HMCN_ROM"),
                 os.path.join(os.getcwd(), "HMCN.gba"),
                 os.path.abspath(os.path.join(HERE, "..", "..", "HMCN.gba"))):
        if cand and os.path.isfile(cand):
            return cand
    return "HMCN.gba"


def parse_range(text):
    """解析 "0-54" / "0,2,5-9" 这种范围写法。"""
    out = []
    for part in text.split(","):
        part = part.strip()
        if not part:
            continue
        if "-" in part:
            a, b = part.split("-", 1)
            out.extend(range(int(a), int(b) + 1))
        else:
            out.append(int(part))
    return out


# ═══════════════════════════════════════════════════════════════════════
# PNG 写出（RGBA，zlib；不依赖 PIL）
# ═══════════════════════════════════════════════════════════════════════
def write_png(path, rgba):
    """把 (H, W, 4) uint8 数组写成 RGBA PNG。"""
    rgba = np.ascontiguousarray(rgba, dtype=np.uint8)
    height, width = rgba.shape[:2]
    raw = bytearray()
    row_bytes = width * 4
    flat = rgba.reshape(height, row_bytes)
    for y in range(height):
        raw.append(0)                          # 每行过滤器 = 0
        raw.extend(flat[y].tobytes())

    def chunk(tag, data):
        return (struct.pack(">I", len(data)) + tag + data
                + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF))

    with open(path, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n")
        f.write(chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0)))
        f.write(chunk(b"IDAT", zlib.compress(bytes(raw), 6)))
        f.write(chunk(b"IEND", b""))


# ═══════════════════════════════════════════════════════════════════════
# 精灵容器解析
# ═══════════════════════════════════════════════════════════════════════
def _u16(rom, off):
    return struct.unpack_from("<H", rom, off)[0]


def _u32(rom, off):
    return struct.unpack_from("<I", rom, off)[0]


def parse_sprite_def(rom, address):
    """解析一个精灵容器头部；失败返回 None。与 sprite.cpp parseSpriteDef 相同。"""
    if address < ROM_BASE or address + 28 > ROM_BASE + len(rom):
        return None
    off = address - ROM_BASE
    counts = []
    pools = []
    for i in range(7):
        count = _u32(rom, off)
        counts.append(count)
        if count > POOL_LIMITS[i]:
            return None
        off += 4
        pools.append(ROM_BASE + off)
        off += count * POOL_SIZES[i]
        if off > len(rom):
            return None
    return {"address": address, "counts": counts, "pools": pools,
            "end": ROM_BASE + off}


def sprite_def_plausible(rom, spr):
    """粗略校验（与 sprite.cpp spriteDefPlausible 相同）。"""
    c = spr["counts"]
    if c[0] == 0 or c[1] == 0 or c[2] == 0 or c[3] == 0:
        return False
    if spr["end"] > ROM_BASE + len(rom):
        return False
    # 抽查若干动画：start+length 不能越出指令池
    step = max(1, c[0] // 16)
    for i in range(0, c[0], step):
        off = spr["pools"][0] - ROM_BASE + i * 4
        length, start = _u16(rom, off), _u16(rom, off + 2)
        if start + length > c[6]:
            return False
    # 抽查若干帧：四个子区间不能越出各自的池
    step = max(1, c[1] // 32)
    for i in range(0, c[1], step):
        off = spr["pools"][1] - ROM_BASE + i * 16
        vals = struct.unpack_from("<8H", rom, off)
        if vals[1] + vals[0] > c[2]:
            return False
        if vals[3] + vals[2] > c[3]:
            return False
        if vals[5] + vals[4] > c[4]:
            return False
    return True


def load_sprite_names():
    """读 src/data_sprite_names.inc 里的 (anims,frames,oam,tiles,pals)->name。"""
    names = {}
    try:
        text = open(SPRITE_NAMES_FILE, encoding="utf-8").read()
    except OSError:
        return names
    for m in re.finditer(
            r"\{(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\d+),\s*\"([^\"]*)\"",
            text):
        sig = tuple(int(m.group(i)) for i in range(1, 6))
        names[sig] = m.group(6)
    return names


def detect_sprite_banks(rom):
    """找出全部精灵 bank：3 个大 bank + 所有可信的小组件。

    与 sprite.cpp detectSpriteBanks 相同的顺序（大 bank 先，然后按地址扫描
    小组件；已被接受的定义内部不再重复检测）。
    """
    names = load_sprite_names()
    banks = []
    for key, title, address in BIG_BANKS:
        spr = parse_sprite_def(rom, address)
        if spr and sprite_def_plausible(rom, spr):
            banks.append({"def": spr, "category": key, "name": title})

    # 小组件扫描：covered_until 初始为 0（与 sprite.cpp 相同——大 bank 也是扫描中
    # 遇到后才跳过其内部，而不是先按它们的范围跳过）。
    covered_until = 0

    # 用 numpy 先筛出“第一个计数合理”的候选地址，避免逐个 offset 试解析
    words = np.frombuffer(rom, dtype="<u4")
    candidates = np.flatnonzero((words >= 1) & (words <= POOL_LIMITS[0]))
    big_addresses = {addr for _key, _title, addr in BIG_BANKS}
    for idx in candidates:
        address = ROM_BASE + int(idx) * 4
        if address < covered_until:
            continue
        if address + 64 >= ROM_BASE + len(rom):
            break
        spr = parse_sprite_def(rom, address)
        if not spr or not sprite_def_plausible(rom, spr):
            continue
        covered_until = spr["end"]
        if address in big_addresses:
            continue
        sig = tuple(spr["counts"][:5])
        name = names.get(sig)
        banks.append({"def": spr, "category": "widgets",
                      "name": name or "sprite @0x%08X" % address})
    return banks


def read_frame_info(rom, spr, frame_index):
    """返回第 frame_index 帧的 4 组 (start,len) 与 affines。"""
    if not (0 <= frame_index < spr["counts"][1]):
        return None
    off = spr["pools"][1] - ROM_BASE + frame_index * 16
    vals = struct.unpack_from("<8H", rom, off)
    return {"oam": (vals[1], vals[0]), "tile": (vals[3], vals[2]),
            "col": (vals[5], vals[4]), "aff": (vals[7], vals[6])}


def read_animation(rom, spr, anim_index):
    """返回一个动画的 [(frame, time), ...]；越界/非法返回 None。"""
    if not (0 <= anim_index < spr["counts"][0]):
        return None
    off = spr["pools"][0] - ROM_BASE + anim_index * 4
    length, start = _u16(rom, off), _u16(rom, off + 2)
    if start + length > spr["counts"][6]:
        return None
    out = []
    for i in range(length):
        e = spr["pools"][6] - ROM_BASE + (start + i) * 4
        out.append([_u16(rom, e), _u16(rom, e + 2)])
    return out


def tile_nibbles(rom, spr):
    """tiles 池 → (ntiles, 8, 8) 的 0..15 像素索引数组。"""
    count = spr["counts"][3]
    off = spr["pools"][3] - ROM_BASE
    raw = np.frombuffer(rom, dtype=np.uint8, count=count * 32, offset=off)
    raw = raw.reshape(count, 8, 4)
    nib = np.zeros((count, 8, 8), dtype=np.uint8)
    nib[:, :, 0::2] = raw & 0xF                 # 低 nibble 在左
    nib[:, :, 1::2] = raw >> 4
    return nib


def palette_table(rom, spr):
    """palettes 池 → (npals, 16, 3) RGB888（5bit→8bit 为 (v<<3)|(v>>2)）。"""
    count = spr["counts"][4]
    off = spr["pools"][4] - ROM_BASE
    raw = np.frombuffer(rom, dtype="<u2", count=count * 16, offset=off)
    raw = raw.reshape(count, 16)
    r = raw & 0x1F
    g = (raw >> 5) & 0x1F
    b = (raw >> 10) & 0x1F
    rgb = np.stack([(r << 3) | (r >> 2), (g << 3) | (g >> 2),
                    (b << 3) | (b >> 2)], -1)
    return rgb.astype(np.uint8)


def render_frame(rom, spr, nib, pals, frame_index):
    """把一帧渲染成 (rgba, x, y) —— 原点坐标是 ABGR 的包围盒左上角。

    与 sprite.cpp renderInternal 逐行对应：OAM 隐藏/形状过滤、4 个方向翻转、
    每块 8×8 tile 的 4bpp 解码、nibble==0 透明、调色板槽 c。
    """
    info = read_frame_info(rom, spr, frame_index)
    if info is None:
        return None
    oam_start, oam_len = info["oam"]
    tile_start = info["tile"][0]
    col_start = info["col"][0]
    pieces = []
    for i in range(oam_len):
        off = spr["pools"][2] - ROM_BASE + (oam_start + i) * 8
        if off + 8 > len(rom):
            break
        attr0, attr1, attr2 = struct.unpack_from("<HHH", rom, off)
        if ((attr0 >> 10) & 3) == 2:            # 隐藏
            continue
        shape = (attr0 >> 14) & 3
        size = (attr1 >> 14) & 3
        if shape > 2:
            continue
        piece = {
            "w": SIZE_W[shape][size], "h": SIZE_H[shape][size],
            "x": (attr1 & 0x1FF) - (512 if (attr1 & 0x1FF) >= 256 else 0),
            "y": (attr0 & 0xFF) - (256 if (attr0 & 0xFF) >= 128 else 0),
            "tile": tile_start + (attr2 & 0x3FF),
            "palette": col_start + ((attr2 >> 12) & 0xF),
            "flip_h": (attr1 >> 12) & 1, "flip_v": (attr1 >> 13) & 1,
        }
        pieces.append(piece)
    if not pieces:
        return None
    x0 = min(p["x"] for p in pieces)
    y0 = min(p["y"] for p in pieces)
    x1 = max(p["x"] + p["w"] for p in pieces)
    y1 = max(p["y"] + p["h"] for p in pieces)
    width, height = x1 - x0, y1 - y0
    if width <= 0 or height <= 0 or width > 4096 or height > 4096:
        return None
    canvas = np.zeros((height, width, 4), dtype=np.uint8)

    ntiles = nib.shape[0]
    for piece in pieces:
        if piece["palette"] >= len(pals):
            continue
        pal = pals[piece["palette"]]
        tw = (piece["w"] + 7) // 8
        th = (piece["h"] + 7) // 8
        # 把这条 OAM 覆盖的 tile 拼成 (th*8, tw*8) 的像素索引图
        reg = np.zeros((th * 8, tw * 8), dtype=np.uint8)
        for ty in range(th):
            for tx in range(tw):
                # GBA 的翻转是整块 OBJ 镜像：tile 网格也镜像，不只是 tile 内像素
                sx = (tw - 1 - tx) if piece["flip_h"] else tx
                sy = (th - 1 - ty) if piece["flip_v"] else ty
                idx = piece["tile"] + sy * tw + sx
                if idx >= ntiles:
                    continue
                t = nib[idx]
                if piece["flip_h"]:
                    t = t[:, ::-1]
                if piece["flip_v"]:
                    t = t[::-1, :]
                reg[ty * 8:(ty + 1) * 8, tx * 8:(tx + 1) * 8] = t
        dx = piece["x"] - x0
        dy = piece["y"] - y0
        cx0, cy0 = max(0, dx), max(0, dy)
        cx1, cy1 = min(width, dx + tw * 8), min(height, dy + th * 8)
        if cx1 <= cx0 or cy1 <= cy0:
            continue
        sub = reg[cy0 - dy:cy1 - dy, cx0 - dx:cx1 - dx]
        mask = sub != 0
        region = canvas[cy0:cy1, cx0:cx1]
        region[mask, :3] = pal[sub][mask]
        region[mask, 3] = 255
    return canvas, x0, y0


def frame_bounds(rom, spr, frame_index):
    """只算包围盒（不渲染），供统计用。"""
    info = read_frame_info(rom, spr, frame_index)
    if info is None:
        return None
    xs = ys = None
    for i in range(info["oam"][1]):
        off = spr["pools"][2] - ROM_BASE + (info["oam"][0] + i) * 8
        if off + 8 > len(rom):
            break
        attr0, attr1 = struct.unpack_from("<HH", rom, off)
        if ((attr0 >> 10) & 3) == 2:
            continue
        shape = (attr0 >> 14) & 3
        size = (attr1 >> 14) & 3
        if shape > 2:
            continue
        px = (attr1 & 0x1FF) - (512 if (attr1 & 0x1FF) >= 256 else 0)
        py = (attr0 & 0xFF) - (256 if (attr0 & 0xFF) >= 128 else 0)
        w, h = SIZE_W[shape][size], SIZE_H[shape][size]
        xs = [px, px + w] if xs is None else [min(xs[0], px), max(xs[1], px + w)]
        ys = [py, py + h] if ys is None else [min(ys[0], py), max(ys[1], py + h)]
    if xs is None or ys is None or xs[1] <= xs[0] or ys[1] <= ys[0]:
        return None
    return xs[0], ys[0], xs[1], ys[1]


# ═══════════════════════════════════════════════════════════════════════
# 导出
# ═══════════════════════════════════════════════════════════════════════
VIEWER_HTML = r"""<!doctype html>
<meta charset="utf-8">
<title>HMCN 精灵动画预览</title>
<style>
body { font-family: sans-serif; margin: 16px; background:#222; color:#eee; }
select { margin: 0 8px 8px 0; }
#stage { background:#444; display:inline-block; padding:8px; }
#frame { image-rendering: pixelated; min-width: 64px; min-height: 64px; }
#info { margin-top: 8px; font-size: 12px; color:#bbb; }
</style>
<h3>HMCN 精灵动画</h3>
<div>
  bank <select id="bank"></select>
  anim <select id="anim"></select>
  <button id="play">播放/暂停</button>
</div>
<div id="stage"><img id="frame" alt=""></div>
<div id="info"></div>
<script>
let manifest = null, anims = [], cur = 0, playing = true, t0 = 0;
const bankSel = document.getElementById('bank');
const animSel = document.getElementById('anim');
const frameEl = document.getElementById('frame');
const infoEl = document.getElementById('info');
function show(i) {
  if (!anims.length) return;
  cur = ((i % anims.length) + anims.length) % anims.length;
  const anim = anims[cur];
  const bank = manifest.banks[+bankSel.value];
  if (!anim || !anim.frames.length) { infoEl.textContent = '这个动画没有帧'; return; }
  const f = anim.frames;
  let total = 0; for (const x of f) total += Math.max(x[1], 1);
  const clock = ((performance.now() - t0) / 1000 * 60) % total;
  let acc = 0, pick = f[0];
  for (const x of f) { acc += Math.max(x[1], 1); if (clock < acc) { pick = x; break; } }
  frameEl.src = bank.dir + '/frames/frame' + String(pick[0]).padStart(3, '0') + '.png';
  infoEl.textContent = 'anim ' + anim.index + '  frame ' + pick[0]
      + '  time ' + pick[1] + '/60 s  (' + anim.frames.length + ' 帧)';
}
function loadAnim() {
  if (!manifest) return;
  const bank = manifest.banks[+bankSel.value];
  fetch(bank.dir + '/animations.json').then(r => r.json()).then(a => {
    anims = a; animSel.innerHTML = '';
    for (const anim of a) {
      const o = document.createElement('option');
      o.value = anim.index; o.textContent = '#' + anim.index + ' (' + anim.frames.length + ')';
      animSel.appendChild(o);
    }
    t0 = performance.now(); show(0);
  });
}
function tick() { if (playing && anims.length) show(cur); requestAnimationFrame(tick); }
fetch('manifest.json').then(r => r.json()).then(m => {
  manifest = m;
  for (let i = 0; i < m.banks.length; i++) {
    const o = document.createElement('option');
    o.value = i; o.textContent = i + ' ' + m.banks[i].name;
    bankSel.appendChild(o);
  }
  bankSel.onchange = () => { animSel.value = 0; loadAnim(); };
  animSel.onchange = () => { t0 = performance.now(); show(parseInt(animSel.value, 10) || 0); };
  document.getElementById('play').onclick = () => { playing = !playing; };
  loadAnim(); tick();
});
</script>
"""


def export_bank(rom, bank, outdir):
    """把一个 bank 的每一帧写成 PNG，并写 animations.json。返回统计。"""
    spr = bank["def"]
    banks_dir = os.path.join(outdir, bank["dir"])
    frames_dir = os.path.join(banks_dir, "frames")
    os.makedirs(frames_dir, exist_ok=True)
    nib = tile_nibbles(rom, spr)
    pals = palette_table(rom, spr)
    nframes = spr["counts"][1]
    rendered = 0
    failed = []
    for fi in range(nframes):
        r = render_frame(rom, spr, nib, pals, fi)
        if r is None:
            failed.append(fi)
            continue
        rgba, _x, _y = r
        write_png(os.path.join(frames_dir, "frame%03d.png" % fi), rgba)
        rendered += 1
    anims = []
    for ai in range(spr["counts"][0]):
        frames = read_animation(rom, spr, ai)
        if frames is None:
            anims.append({"index": ai, "frames": [], "error": True})
        else:
            anims.append({"index": ai, "frames": frames})
    with open(os.path.join(banks_dir, "animations.json"), "w",
              encoding="utf-8") as f:
        json.dump(anims, f, separators=(",", ":"))
    return {"frames": nframes, "rendered": rendered, "failed": failed,
            "animations": len(anims)}


def main(argv=None):
    ap = argparse.ArgumentParser(
        description="从 HMCN ROM 提取立绘与精灵动画（帧 PNG + 动画表）。",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="示例：\n"
               "  python extract_sprites.py\n"
               "  python extract_sprites.py HMCN.gba sprites\n"
               "  python extract_sprites.py --rom HMCN.gba --out sprites --banks 0-2")
    ap.add_argument("rom_pos", nargs="?", help="HMCN.gba（同 --rom）")
    ap.add_argument("out_pos", nargs="?", help="输出目录（同 --out）")
    ap.add_argument("--rom", default=None, help="HMCN.gba 路径")
    ap.add_argument("--out", default="sprites", help="输出目录（默认 ./sprites）")
    ap.add_argument("--banks", default=None, help='只导出这些 bank，如 "0-2"')
    ap.add_argument("--no-viewer", action="store_true", help="不写 viewer.html")
    args = ap.parse_args(argv)

    rom_path = args.rom or args.rom_pos or find_rom(None)
    if not os.path.isfile(rom_path):
        ap.error("找不到 HMCN.gba，请用 --rom 指定")
    outdir = args.out_pos or args.out
    with open(rom_path, "rb") as f:
        rom = f.read()
    os.makedirs(outdir, exist_ok=True)

    banks = detect_sprite_banks(rom)
    wanted = parse_range(args.banks) if args.banks else list(range(len(banks)))
    manifest = []
    for bi, bank in enumerate(banks):
        spr = bank["def"]
        if bank["category"] == "widgets":
            d = "widgets/widget%02d" % bi
        else:
            d = bank["category"]
        bank["dir"] = d
        entry = {
            "id": bi, "category": bank["category"], "name": bank["name"],
            "address": "0x%08X" % spr["address"], "dir": d,
            "anims": spr["counts"][0], "frames": spr["counts"][1],
            "oam": spr["counts"][2], "tiles": spr["counts"][3],
            "palettes": spr["counts"][4],
        }
        if bi in wanted:
            try:
                stats = export_bank(rom, bank, outdir)
                entry.update({"rendered_frames": stats["rendered"],
                              "failed_frames": stats["failed"]})
                print("bank %2d %-14s %s: %d/%d frames, %d anims"
                      % (bi, bank["category"], bank["name"],
                         stats["rendered"], stats["frames"],
                         stats["animations"]))
            except Exception as exc:            # noqa: BLE001
                entry["error"] = "%s: %s" % (type(exc).__name__, exc)
                print("bank %2d: ERROR %s" % (bi, entry["error"]),
                      file=sys.stderr)
        manifest.append(entry)

    with open(os.path.join(outdir, "manifest.json"), "w", encoding="utf-8") as f:
        json.dump({"rom": os.path.basename(rom_path), "banks": manifest}, f,
                  ensure_ascii=False, indent=1)
    if not args.no_viewer:
        with open(os.path.join(outdir, "viewer.html"), "w",
                  encoding="utf-8") as f:
            f.write(VIEWER_HTML)
    print("exported %d banks -> %s" % (len(manifest), outdir))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
