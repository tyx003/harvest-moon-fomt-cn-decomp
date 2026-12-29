# HMcn · Harvest Moon: Friends of Mineral Town

**English** · [简体中文](README.zh-cn.md)

HMcn is a matching decompilation of the **2013 Perfect Chinese fan translation** of *Harvest Moon: Friends of Mineral Town* for Game Boy Advance. The translation by 矿石镇有爱小组 is based on the Japanese release.

The build compiles C and C++ with the agbcc toolchain, assembles the remaining code and data, and links the pieces at their original addresses. **A build passes only if every byte matches the input ROM.**

[Status](#status) · [Build](#build) · [Verification](#verification) · [Repository layout](#layout) · [Extraction tools](#tools) · [ROM reference](#reference)

<a id="status"></a>

## Matching status

**`make compare` passes for the target ROM.** The current build includes 3,092 C/C++ translation units. None uses fixed-register variables, empty `asm` constraints or a naked assembly function body.

- [Rucksack upgrades](src/rucksack.cc) and [NPC schedule updates](src/f_08034C94.c) now compile from C++ and C, respectively.
- The [intro scene constructor](src/intro_scene_08000914.cc) now produces the original literal pool layout without a post-processing step.

The only inline instruction in the C/C++ sources is the GBA BIOS call `swi 0x2A` in [m4a.c](src/343M4ASoundEngine/m4a.c). GCC symbol labels do not emit instructions. The build still uses standalone assembly and data from the original ROM.

The main code region `[0x08000000, 0x080E4E0C)` no longer uses ROM slices or binary replacements for function bodies. The [field](src/field.cc) and [livestock birth](src/barn.cc) routines compile from C++. [Division and remainder](src/340RuntimeDivision/runtime_div.s), [decompression and random number generation](src/342RuntimeUnpackAndRandom/runtime_unpack.s) use Thumb assembly source.

Two qualifications matter: [apply_pins.py](analysis/apply_pins.py) writes two Thumb NOPs (4 bytes) at `0x080A2F0A` to reproduce a call removed by the translation. The unpacker also branches outside the main code region to `0x0827A730`, where the input ROM still supplies the translation-specific code.

## Target ROM

| Property | Value |
| --- | --- |
| Release | 贴吧 2013 完美汉化版 · 矿石镇有爱小组 |
| Size | 8 MiB (8,388,608 bytes) |
| SHA-1 | `12671948b0aafa155237973fc709fc21348c07c7` |
| Input | `recon/fomt_cn/rom/HMCN_original.gba` |
| Output | `recon/fomt_cn/hmcn.gba` |

> **You must supply the target ROM.** It is not included in this repository. The build checks its SHA-1 before compiling. The Japanese and US releases and other Chinese translations are not interchangeable with this image.

The ROM supplies data as well as the reference for comparison. The 2,135 `.incbin` directives in [assets](recon/fomt_cn/assets/) read 7,393,740 bytes (88.1% of the image). This figure measures bytes read from the ROM, not the percentage of functions left to decompile.

<a id="build"></a>

## Build on Windows

| Requirement | Setup |
| --- | --- |
| Python 3.12 or newer | Make `python` available on `PATH`. The build uses only the standard library. |
| Arm GNU Toolchain 15.2.Rel1 (`arm-none-eabi`) | Install separately. Add its `bin` directory to `PATH` or set `ARM_GNU_BIN` to that directory. The exact binaries must match the [lock file](toolchain/arm-gnu.lock.json). |
| `agbcc`, `old_agbcc`, `agbcp` and support files | Included in [toolchain](toolchain/README.md). The build verifies them against [SHA256SUMS](toolchain/SHA256SUMS). |

Place your ROM at the input path above. From the **repository root**, run:

```powershell
cd recon/fomt_cn
python build.py check
python build.py compare
```

`check` verifies the environment and input without compiling. `compare` builds the image and compares it byte for byte. The last line of a successful run is:

```text
hmcn.gba: OK
```

<a id="verification"></a>

## Verification and troubleshooting

Run these commands from `recon/fomt_cn/`. GNU Make is optional: `make compare` calls `python build.py compare`.

| Command | Purpose |
| --- | --- |
| `python build.py compare` | Rebuild changed targets, relink and compare. Dependency files track included headers and assembly inputs. |
| `python build.py compare --force` | Recompile every target before comparison. Use this to rule out stale objects. |
| `python build.py build` | Build without the final byte comparison. This alone does not establish a match. |
| `python build.py warnings` | Scan C/C++ diagnostics and write `build/warnings.json`. |
| `python build.py warnings --check` | Also fail on warnings outside the [allowlist](recon/fomt_cn/warnings_allowlist.json). |
| `python -B -m unittest -v test_matching` | Check build failures, dependency tracking and script boundaries. ROM-specific tests are skipped if the input is absent. |
| `python build.py clean` | Remove generated build artifacts, leaving the input ROM in place. |

**If comparison fails**, note the first differing file offset. Add `0x08000000` to get the GBA ROM address, then locate the corresponding section in `hmcn.map` or the [linker script](recon/fomt_cn/fomt_cn.lds).

**When editing matching code**, preserve register assignments, stack layout and instruction order until a replacement passes `compare`. Some source expressions exist specifically to reproduce the original machine code. Keep intentional gameplay changes separate from matching changes.

### Roadmap

- Identify additional translation-specific routines and data tables outside the main code region.
- Investigate other Chinese translations based on the Japanese release. Each requires its own reference ROM and verification.

<a id="layout"></a>

## Repository layout

| Path | Contents |
| --- | --- |
| [src/](src/) | C and C++ implementations, including address-named functions |
| [include/](include/) | Shared types, class declarations and hardware definitions |
| [asm/](asm/) | Assembly routines and runtime helpers |
| [analysis/](analysis/) | Object patching tool for the Chinese release |
| [recon/fomt_cn/](recon/fomt_cn/) | Build driver, linker script and ROM-backed data sections |
| [toolchain/](toolchain/) | Pinned compiler front ends, headers and verification manifests |

<a id="tools"></a>

## Extraction tools

[ExtractTools](tools/ExtractTools/) reads game data and [ExtractVoice](tools/ExtractVoice/) handles audio. Both are optional, read the ROM without modifying it and run independently of the build.

Run the examples from the **repository root**, not the build directory. Use `--out` to choose the destination and `--help` for tool-specific options. Missing optional glyph or name tables may cause text to appear as `?` or numeric IDs.

Most tools also accept the `HMCN_ROM` environment variable. The examples pass `--rom` explicitly so you can see which image each command reads.

### Examples

The script exporter needs only Python. To export the first ten scripts with their raw containers:

```powershell
$rom = "recon/fomt_cn/rom/HMCN_original.gba"
python tools/ExtractTools/extract_scripts.py --rom $rom --out out/scripts --ids 1-10 --raw
```

Map and sprite export and both music renderers require `numpy`. The Unicorn-based renderer also requires `unicorn`. In the same PowerShell session:

```powershell
python -m pip install numpy unicorn
python tools/ExtractTools/extract_maps.py --rom $rom --out out/maps --maps 0-65 --layers
python tools/ExtractVoice/m4a_emu.py --rom $rom --extract 1-210 --out out/songs --jobs 4
```

### Tool index

| Tool | Purpose and output |
| --- | --- |
| [extract_items.py](tools/ExtractTools/extract_items.py) | Tool, food, article, and product tables with names/descriptions → `items.json`, `items.txt` |
| [extract_scripts.py](tools/ExtractTools/extract_scripts.py) | Event-script RIFF containers, disassembly, and text → `manifest.json`, `all.txt`; `--json` adds `scripts.json`, `--raw` adds raw containers |
| [extract_actors.py](tools/ExtractTools/extract_actors.py) | Actor names and script usage statistics → `actors.json`, `actors.txt`, `actors.csv` (requires `extract_scripts.py`) |
| [extract_maps.py](tools/ExtractTools/extract_maps.py) | Map table, decompressed tiles/palettes/layers, and PNG previews → `maps.json`, `mapNN*.png`; options `--maps`, `--layers`, `--raw` |
| [extract_pieces.py](tools/ExtractTools/extract_pieces.py) | Map piece table `gPieceTable` → `pieces.json`, `pieces.txt` |
| [extract_schedules.py](tools/ExtractTools/extract_schedules.py) | Actor schedules → `schedules.json`, `schedules.txt` |
| [extract_sprites.py](tools/ExtractTools/extract_sprites.py) | Portraits, items, characters, and widgets → `manifest.json`, `viewer.html`, frame PNGs, and animation JSON; options `--banks`, `--no-viewer` |
| [extract_samples.py](tools/ExtractVoice/extract_samples.py) | DirectSound samples, CGB waveforms, previews, and manifest → `samples/*.wav`, `waves/*.bin`, `waves/*.wav`, `samples_manifest.csv` |
| [hmcn_music.py](tools/ExtractVoice/hmcn_music.py) | Standalone M4A song renderer → `songNNN.wav`; options `--list`, `--extract`, `--seconds`, `--out` |
| [m4a_emu.py](tools/ExtractVoice/m4a_emu.py) | Unicorn-based emulation of the original M4A engine → 13,379 Hz, 16-bit stereo WAV; options `--list`, `--song N --out FILE`, `--extract RANGE`, `--resume`, `--trim`, `--manifest`, `--jobs N` |

## Related projects

- [StanHash/fomt](https://github.com/StanHash/fomt) — a reference for the original game’s code and structure.
- [Cyphco/harvest-moon-fomt-decomp](https://github.com/Cyphco/harvest-moon-fomt-decomp) — matching decompilation of the US release, used for function-level comparisons.

Some source adaptations were assisted by DeepSeek. Matching bytes do not establish that every inferred name, type or comment is correct.

<a id="reference"></a>

## ROM reference

Addresses below refer to the target Chinese ROM in GBA address space. Ranges include the start and exclude the end. Some symbol names retain addresses from other releases; use the address column for this build.

<details>
<summary><b>Code regions and function counts</b></summary>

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
| `0x080E4E0C–0x080E7A40` | vtable / read-only data (non-code) | __vt_\*, vtable_unk_\*, ResourceCache (C++); function slots use real Thumb symbols | 0 |

</details>

<details>
<summary><b>Data tables and audio layout</b></summary>

| Address | Content | Verification |
|---|---|---|
| `0x080E7A50` | C++ runtime string `"bad_alloc"` | Located in segment `0x080E7A40–0x080E8A6C`, a mixed C++ runtime vtable + strings region |
| `0x080E8AC0` | Runtime English error strings: Broken Tool `0x080E8AC0`, No Explanation `0x080E8ACC`, Broken Food `0x080E8ADC`, Broken Article `0x080E8AE8`, Broken Shipment `0x080E8AF8` | Exact starts; `sToolName00` follows immediately at `0x080E8B08` |
| `0x080E8B08–0x080E9EEC` | `sToolName00…` tool name/description strings (162 entries) | Ends at `0x080E9EEC` |
| `0x080E9EEC` | `gToolInfo`, 81 × 12 B |  |
| `0x080EA2B8–0x080ED3D8` | `sFoodName000` food name/description strings (including descriptions) | Ends at `0x080ED3D8` |
| `0x080ED3D8` | `gFoodInfo`, 171 × 16 B | Verified |
| `0x080EDE88–0x080EF738` | `sArticleName000` article strings | Ends at `0x080EF738` |
| `0x080EF738` | `gArticleInfo`, 95 × 12 B | Verified |
| `0x080EFBAC` | `gProductInfo`, 103 × 4 B (`{u16, u8 id, u8}`) |  |
| `0x080F0D74` | Idle animation weights, 4 × 4 B | `gIdleAnimations` in [cn_animation.c](src/cn_animation.c); section `.cn_idle` |
| `0x080F0F22` | Coordinate pairs, 4 × 4 B | `gCoordinateTable` in [cn_animation.c](src/cn_animation.c); section `.cn_coords`; alias `gUnk_080F0F22` |
| `0x080F12DC–0x080F3834` | Ten NPC schedule blocks: 75 schedules, 374 events, 141 routes (119 `TimedKey`, 22 `RouteStep`) | Typed data in [cn_schedules.c](src/cn_schedules.c), sections `.cn_sched_0`–`.cn_sched_9`; each block ends with `bad_alloc`; selector functions link by relocation |
| `0x080F8230` | Script pointer table, 1329 entries | `gScriptTable`; `Load(gScriptTable[id])` in [script_engine.cc](src/142ScriptEngine/script_engine.cc); ends at `0x080F96F4` |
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
