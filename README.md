# HMcn — Harvest Moon: Friends of Mineral Town (Chinese Version) Matching Rebuild

**English** | [简体中文](README.zh-cn.md)

Compile C/C++ source code with agbcc and combine it with raw byte segments to produce a ROM image whose **SHA1 matches the retail ROM exactly**.

Target version: Tieba 2013 Perfect Chinese Fan Translation (by 矿石镇有爱小组)
SHA1: `12671948b0aafa155237973fc709fc21348c07c7`
This release is based on the Japanese (JP) version; its code region is highly similar to the Japanese version.

Reference: [StanHash/fomt](https://github.com/StanHash/fomt) and the full US decompilation project
**[harvest-moon-fomt-decomp](https://github.com/Cyphco/harvest-moon-fomt-decomp)** (3,839/3,839 functions matched).

DeepSeek migrated and applied code fixes; defects may remain.

## Building and Verification

The repository contains source code, pinned toolchain inputs, and a Python build driver; the original ROM must be provided separately.

| Requirement | Location |
|---|---|
| Python 3.12+ | `PATH` |
| Arm GNU Toolchain 15.2.Rel1 (`arm-none-eabi-as/ld/objcopy/cpp` and `cc1`) | `PATH` or `ARM_GNU_BIN` |
| agbcc / old_agbcc / agbcp and headers/support tree | `toolchain/` (verified against `SHA256SUMS` at build startup) |
| **Original Chinese ROM** | `recon/fomt_cn/rom/HMCN_original.gba` (must be supplied separately; not included in the repository) |

```bash
cd recon/fomt_cn
python build.py check      # verify Python, toolchain inputs, and ROM
python build.py compare    # full build and compare; expected output: hmcn.gba: OK
python build.py clean      # remove build artifacts
python build.py warnings   # read-only compiler warning scan; writes build/warnings.json
python build.py warnings --check  # CI: non-zero exit for unlisted warnings
```

The ROM is a **build input**, not just a comparison sample: the 2,296 `.incbin` directives under `assets/` (about 7.45 MB, 88.8% of the whole ROM) take their bytes from it; a SHA1 mismatch aborts before compilation starts.

> Note: If you compare against a build different from this project, only do normalized code-region comparison when that build is also based on the Japanese (JP) version; the code region may be close, but there is no guarantee that a match can be achieved with minor source/fill tweaks.

## TODO

1. 8 source files still use inline asm to bind specific registers
2. Port the project to the remaining Chinese versions

## Extraction Tools

Two extraction tool collections live under [`tools/ExtractTools/`](tools/ExtractTools/) and [`tools/ExtractVoice/`](tools/ExtractVoice/). They read the original Chinese ROM, do not modify the ROM, and are not used by `build.py`.

- Run commands from the repository root and pass the ROM explicitly:
  `--rom recon/fomt_cn/rom/HMCN_original.gba` (or set `HMCN_ROM`).
- Use `--out <dir>` to choose the output directory; defaults are relative to the current directory.
- Most tools need only Python 3.8+. `numpy` is required by `extract_maps.py`,
  `extract_sprites.py`, `hmcn_music.py`, and `m4a_emu.py`; `m4a_emu.py` also
  requires `unicorn`. Install missing packages with
  `python -m pip install numpy unicorn`.
- Some optional glyph/name mapping tables are not included in this repository.
  Without them, structural data still exports, but Chinese text and names may
  fall back to `?` or numeric IDs.

| Tool | Purpose / output |
|---|---|
| `ExtractTools/extract_items.py` | Tool, food, article, and product tables with names/descriptions → `items.json`, `items.txt` |
| `ExtractTools/extract_scripts.py` | Event-script RIFF containers, disassembly, and text → `manifest.json`, `all.txt`; `--json` adds `scripts.json`, `--raw` adds raw containers |
| `ExtractTools/extract_actors.py` | Actor names and script usage statistics → `actors.json`, `actors.txt`, `actors.csv` (requires `extract_scripts.py`) |
| `ExtractTools/extract_maps.py` | Map table, decompressed tiles/palettes/layers, and PNG previews → `maps.json`, `mapNN*.png`; options `--maps`, `--layers`, `--raw` |
| `ExtractTools/extract_pieces.py` | Map piece table `gPieceTable` → `pieces.json`, `pieces.txt` |
| `ExtractTools/extract_schedules.py` | Actor schedules → `schedules.json`, `schedules.txt` |
| `ExtractTools/extract_sprites.py` | Portraits, items, characters, and widgets → `manifest.json`, `viewer.html`, frame PNGs, and animation JSON; options `--banks`, `--no-viewer` |
| `ExtractVoice/extract_samples.py` | DirectSound samples, CGB waveforms, previews, and manifest → `samples/*.wav`, `waves/*.bin`, `waves/*.wav`, `samples_manifest.csv` |
| `ExtractVoice/hmcn_music.py` | Standalone M4A song renderer → `songNNN.wav`; options `--list`, `--extract`, `--seconds`, `--out` |
| `ExtractVoice/m4a_emu.py` | Unicorn-based emulation of the original M4A engine → 13379 Hz, 16-bit stereo WAV; options `--list`, `--song N --out FILE`, `--extract RANGE`, `--resume`, `--trim`, `--manifest`, `--jobs N` |

```bash
# Install missing dependencies if needed:
python -m pip install numpy unicorn

# Data extraction
python tools/ExtractTools/extract_items.py --rom recon/fomt_cn/rom/HMCN_original.gba --out out/items
python tools/ExtractTools/extract_scripts.py --rom recon/fomt_cn/rom/HMCN_original.gba --out out/scripts --ids 1-10 --raw
python tools/ExtractTools/extract_maps.py --rom recon/fomt_cn/rom/HMCN_original.gba --out out/maps --maps 0-65 --layers --raw
python tools/ExtractTools/extract_sprites.py --rom recon/fomt_cn/rom/HMCN_original.gba --out out/sprites --banks 0-2

# Audio extraction
python tools/ExtractVoice/extract_samples.py --rom recon/fomt_cn/rom/HMCN_original.gba --out out/voice
python tools/ExtractVoice/hmcn_music.py --rom recon/fomt_cn/rom/HMCN_original.gba --extract 1-210 --out out/music
python tools/ExtractVoice/m4a_emu.py --rom recon/fomt_cn/rom/HMCN_original.gba --extract 1-210 --out out/songs --jobs 4
```

---

## Appendix

<details>
<summary><b>Code Region Function Table</b></summary>

| Address range (half-open) | Category | Representative functions/modules | Function count |
|---|---|---|---:|
| `0x08000000–0x0800018C` | ROM header, ARM startup/initialization | Startup code; no function symbols before AgbMain | 0 |
| `0x0800018C–0x08000914` | Core runtime | AgbMain, C++ operator new/delete, pure virtual, SRAM proxy, interrupts, AScene/SceneMain | 42 |
| `0x08000914–0x080037A8` | Intro scene (IntroScene) | Construction, loading, presentation state machine, per-frame rendering, scene interfaces | 11 |
| `0x080037A8–0x08007130` | Nameplates, new-game file, dialogue text | Dialogue text construction, nameplate registration/construction, name entry, new-game file, text formatting | 52 |
| `0x08007130–0x08009A50` | Basic hardware, resource, input, and sound services | Handle/Pool, Tile/Palette slots, DMA and memory copying, input buttons, sound effects/BGM, VBlank, scene frames, task and event queues | 187 |
| `0x08009A50–0x0800FF6C` | Farms, fields, buildings, storage, item stacks, rucksacks | Farm, FarmHouse, Barn, Coop, FieldPlot, ShippingBin, ToolChest, Fridge, Shelf, RecordPlayer, FoodStack, ToolStack, ArticleStack, RucksackItem, Rucksack | 424 |
| `0x0800FF6C–0x0801002C` | Item model supplement (more_items) | Rucksack item model initialization, copying, and helper functions | 8 |
| `0x0801002C–0x08010328` | GameScene scene object | Scene object creation, destruction, state, and getters | 11 |
| `0x08010328–0x0801F85C` | Game script commands and farm field/map handling | Script_SetActorPosition, Script_PlayBGM, Script_Talk\*, BlitIndexedBitmap32, DecodePlotChange, ApplyFieldPlotChange, RepairNearestFence, SweepFarmPlotCells | 296 |
| `0x0801F85C–0x08031E70` | AEntity and character entity basics | AEntity constructor/destructor, position, map, bounding box, virtual functions; character movement and attribute helpers | 318 |
| `0x08031E70–0x08034A80` | AActorEntity class | Constructor, position, animation and facing, Sprite refresh; UnkActorEntity | 88 |
| `0x08034A80–0x08034CEC` | ANpcEntity class | ANpcEntity constructor/destructor | 8 |
| `0x08034CEC–0x0803A52C` | Entity AI and character updates | AnimalAI_Idle, AnimalAI_Approach, UpdateActorEntity, WanderStep, InitRandomScatterGroup | 220 |
| `0x0803A52C–0x0803D698` | Entity helpers and map command objects | TilemapClearCommand, etc. | 84 |
| `0x0803D698–0x0803EB08` | Character state machine (state_all) | 32 character state functions | 32 |
| `0x0803EB08–0x0803F578` | Script engine VM | AScriptEngine/ScriptEngine: Load, LoadById, Opcode, Operand32/16/8, NextInstruction, GetString, Push | 20 |
| `0x0803F578–0x08050C24` | Script commands, glyph/number drawing, Window API | Script_GetAnimal, DrawGlyphToTilemap, Fill4bppTiles, WriteNumberTiles, WritePaddedDecimalString, Window_Api\* | 90 |
| `0x08050C24–0x0809AB10` | UI, text, menus, rucksack screens (including some minigames and scene helpers) | Window, TextViewer, StartMenu, SelectionScreen, MessageList, RucksackMenu, CookingRecipeScreen, TilePool | 621 |
| `0x0809AB10–0x0809E23C` | Animal and NPC classes | Actor, Animal, Pet, Livestock, BarnAnimal, Dog, Horse, Chicken, Cow, Sheep, Npc, Bachelorette, HarvestSprite | 219 |
| `0x0809E23C–0x080D0D2C` | Maps, field events, minigames, item panels | NpcDayUpdate, HarvestSpriteAddTaskExp, gathering, fishing, map headers, collision, MinigameScene\*, RunMinigameScene, InitItemListPanel, DrawToolListPanel, SetupMessageWindowGfx | 579 |
| `0x080D0D2C–0x080D30C4` | M4A audio engine, math, and utilities | SoundMain, MPlay\*, m4a\*, ply_\*, ArcTan2 | 114 |
| `0x080D30C4–0x080D3378` | Register-indirect call thunks | call_via_r0..r15 | 22 |
| `0x080D3378–0x080E4E0C` | C++ runtime, general libraries, containers, resources, AI helpers | memcpy, StringLength, RB-tree, heap allocation, ConstructSpriteResourceSet, UploadSortedSpriteRecords, FollowNearTargetAI | 482 |
| `0x080E4E0C–0x080E7A40` | vtable / read-only data (non-code) | __vt_\*, vtable_unk_\*, ResourceCache, etc. | 0 |

</details>

<details>
<summary><b>Main Data Region Tables</b></summary>

| Address | Content | Verification |
|---|---|---|
| `0x080E7A50` | C++ runtime string `"bad_alloc"` | Located in segment `0x080E7A40–0x080E8A6C`, a mixed C++ runtime vtable + strings region |
| `0x080E8AC0` | Runtime English error strings: Broken Tool `0x080E8AC0`, No Explanation `0x080E8ACC`, Broken Food `0x080E8ADC`, Broken Article `0x080E8AE8`, Broken Shipment `0x080E8AF8` | Exact starts; `sToolName00` follows immediately at `0x080E8B08` |
| `0x080E8B08–0x080E9EEC` | `sToolName00…` tool name/description strings (162 entries) | Ends at `0x080E9EEC` |
| `0x080E9EEC` | `gToolInfo`, 81 × 12 B |  |
| `0x080EA2B8–0x080ED3D8` | `sFoodName000` food name/description strings (including descriptions) | Ends at `0x080ED3D8` |
| `0x080ED3D8` | `gFoodInfo`, 171 × 16 B | Confirmed |
| `0x080EDE88–0x080EF738` | `sArticleName000` article strings | Ends at `0x080EF738` |
| `0x080EF738` | `gArticleInfo`, 95 × 12 B | Confirmed |
| `0x080EFBAC` | `gProductInfo`, 103 × 4 B (`{u16, u8 id, u8}`) |  |
| `0x080F8230` | Script pointer table, 1329 entries | `gUnk_080F89D4`; `Load(gUnk_080F89D4[id])` in `script_engine.cc`; ends at `0x080F96F4` |
| `0x08105A24` | Map table, 66 × 0x28 | Ends at `0x08106474`; followed by `gPieceTable` |
| `0x08106474` | `gPieceTable`, 82 × 0x18 |  |
| `0x0813ABCC` | `gMPlayJumpTableTemplate`, 36 × ptr |  |
| `0x0813AC5C` | `gScaleTable`, 180 B | Ends at `0x0813AD10`; address difference is 180 B |
| `0x0813AD10` | `gFreqTable`, 12 × u32 |  |
| `0x0813AD40` | `gPcmSamplesPerVBlankTable`, 12 × u16: `96, 132, 176, 224, 264, 304, 352, 448, 528, 608, 672, 704` |  |
| `0x0813AD58` | `gCgbScaleTable`, 0x84 B |  |
| `0x0813ADDC` | `gCgbFreqTable`, 12 × u16 |  |
| `0x0813ADF4` | `gNoiseTable`, 60 B |  |
| `0x0813AE30` | `gCgb3Vol`, 16 B |  |
| `0x0813AE40` | `gClockTable`, 52 B (first 49 entries valid) |  |
| `0x0813AE74` | `gXcmdTable`, 12 × ptr |  |
| `0x0813AEA4` | Voice table A, 128 × 12 B | Used by 37 of 144 songs |
| `0x0813B4A4` | Voice table B, 128 × 12 B | Used by 107 of 144 songs; tail overlaps the drum table |
| `0x0813B8F4` | voice 10 drum-set ToneData table (kind 0x80), 43 × 12 B | Keys 0–42 are used; occupies 36 entries at the end of B, followed by 7 more entries |
| `0x0813BAF8` | CGB waveform table, 32 × 16 B | All 8 referenced by table A are here |
| `0x0813BCF8` | `gMusicPlayerTable`, 5 × 12 B | Each entry has `num_tracks=8` |
| `0x0813BD34` | `gSongTable`, 211 × 8 B | Ends at `0x0813C3CC`; 144 entries have tracks; 67 point to the dummy Song |
| `0x0813C3CC` | dummy Song | `track_count=0` |
| `0x0813C3D0` | WaveData header (16 B) + 8-bit PCM mixed area (not pure PCM; the CGB waveform table is at `0x0813BAF8`) | voice A #0: freq=8929 Hz, loop_start=14222, size=35886, looped; up to `0x0829E678`, total `0x1622A8` B |
| `0x0829E678–0x082AD1F0` | Song data area (Song header + track bytecode, about 60 KB) | `0x0829E678` is the Song header of Song 1, not the song index table |

> Music region notes: `SongEnt` is `{u32 song; u16 ms; u16 me;}`; `ms` selects the MusicPlayer
> (0–4; BGM uses 0 and sound effects use 3); `me` is not read by the engine code. In
> `gSongTable`, the entries with tracks are 1–37, 101–193, and 197–210; the entries pointing
> to the dummy Song are 0, 38–100, and 194–196 (67 entries). Voice tables A/B are each 128×12 B;
> among 144 songs, 37 use A and 107 use B. The tail of B, starting at `0x0813B8F4`, is occupied
> by the voice 10 drum table for 36 entries, followed by 7 more entries.

> `0x08300000` lies inside the symbol-less `.cn_fill_079b` block (`0x080F9708–0x084E0CE0`,
> about 3.9 MB), not in a separate table; the bytes look like 4bpp tiles (`0xCC…` nibble fill),
> there are no symbols in the decompilation, and it cannot be confirmed to be "compressed" data.

</details>
