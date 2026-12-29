#!/usr/bin/env python3
"""Build the Chinese Harvest Moon GBA ROM without a POSIX shell.

Usage:
    python build.py                 # build and compare (default)
    python build.py compare         # same
    python build.py build           # build only
    python build.py clean           # remove build artifacts
    python build.py check           # verify interpreter, toolchains and ROM
    python build.py warnings        # scan compiler warnings into build/warnings.json
    python build.py warnings --check  # fail on warnings not in warnings_allowlist.json

Every compiler, header tree and support file that affects bytes is pinned under
the repository's ``toolchain/`` directory and checked against SHA256SUMS before
compilation.  The Arm GNU toolchain is an external, version/hash-checked input.
"""

from __future__ import annotations

import argparse
import concurrent.futures
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
from collections import Counter
from dataclasses import dataclass, field
from pathlib import Path


ROOT = Path(__file__).resolve().parent
REPO = ROOT.parents[1]
TOOLCHAIN = REPO / "toolchain"
BUILD = ROOT / "build"
WARNING_ALLOWLIST = ROOT / "warnings_allowlist.json"
ROM = ROOT / "rom" / "HMCN_original.gba"
ROM_SHA1 = "12671948b0aafa155237973fc709fc21348c07c7"
ARM_LOCK = TOOLCHAIN / "arm-gnu.lock.json"
TC_REL = "../../toolchain"
EXE = ".exe" if os.name == "nt" else ""

CC1 = str(TOOLCHAIN / "bin" / f"agbcc{EXE}")
OLD_CC1 = str(TOOLCHAIN / "bin" / f"old_agbcc{EXE}")
CC1PLUS = str(TOOLCHAIN / "bin" / f"agbcp{EXE}")
TC_AGBCC = str(TOOLCHAIN / "tc_longcall" / "bin" / f"agbcc{EXE}")
TC_AGBCP = str(TOOLCHAIN / "tc_longcall" / "bin" / f"agbcp{EXE}")

CFLAGS = ["-g", "-mthumb-interwork", "-Wimplicit", "-Wparentheses", "-Werror", "-O2", "-fhex-asm"]
CXXFLAGS = ["-quiet", "-fno-exceptions", "-fno-rtti", "-fvtable-thunks"] + CFLAGS
CFLAGS_NOWERROR = [f for f in CFLAGS if f != "-Werror"]
CXXFLAGS_LENIENT = [f for f in CXXFLAGS if f != "-Werror"] + ["-fpermissive"]
INCFLAGS = [
    "-I",
    f"{TC_REL}/include",
    "-I",
    f"{TC_REL}/libagbc++",
    "-I",
    f"{TC_REL}/libsix/include",
    "-I",
    "../../include",
]
CPPFLAGS = INCFLAGS + [
    "-iquote",
    "../..",
    "-iquote",
    "../../include",
    "-Wno-trigraphs",
    "-fno-exceptions",
]
ASFLAGS = INCFLAGS + ["-I", "../..", "-I", "../../include", "-mcpu=arm7tdmi"]
ASSET_ASFLAGS = ["-mcpu=arm7tdmi", "-I", "../..", "-I", TC_REL]

ARM: dict[str, Path] = {}


class BuildError(RuntimeError):
    pass


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def run_capture(args: list[str | Path]) -> subprocess.CompletedProcess[bytes]:
    return subprocess.run(
        [str(a) for a in args],
        cwd=ROOT,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )


def check_python() -> None:
    if sys.version_info < (3, 12):
        raise BuildError("Python 3.12 or newer is required")
    print(f"Python {sys.version.split()[0]} OK")


def verify_toolchain() -> None:
    manifest = TOOLCHAIN / "SHA256SUMS"
    if not manifest.is_file():
        raise BuildError(f"missing {manifest}")
    count = 0
    for lineno, raw in enumerate(manifest.read_text(encoding="utf-8").splitlines(), 1):
        if not raw.strip():
            continue
        parts = raw.split(None, 1)
        if len(parts) != 2:
            raise BuildError(f"{manifest}:{lineno}: malformed line")
        expected, rel = parts[0].strip(), parts[1].strip()
        path = TOOLCHAIN / rel
        if not path.is_file():
            raise BuildError(f"missing toolchain file: {rel}")
        actual = sha256_file(path)
        if actual.lower() != expected.lower():
            raise BuildError(
                f"toolchain hash mismatch: {rel}\n"
                f"  expected: {expected}\n"
                f"  actual:   {actual}"
            )
        count += 1
    print(f"Toolchain manifest OK ({count} files)")


def find_arm_tool(name: str) -> Path:
    exts = (".exe", "") if os.name == "nt" else ("",)
    base = os.environ.get("ARM_GNU_BIN")
    if base:
        for ext in exts:
            candidate = Path(base) / f"{name}{ext}"
            if candidate.is_file():
                return candidate
        raise BuildError(f"ARM_GNU_BIN does not contain {name}{EXE}")
    found = shutil.which(name)
    if found:
        return Path(found)
    raise BuildError(
        f"{name}{EXE} not found on PATH; install Arm GNU Toolchain 15.2.Rel1 "
        "or set ARM_GNU_BIN to its bin directory"
    )


def verify_arm() -> None:
    lock = json.loads(ARM_LOCK.read_text(encoding="utf-8"))
    expected_version = lock["version"]
    for key in ("as", "ld", "objcopy", "cpp"):
        path = find_arm_tool(f"arm-none-eabi-{key}")
        proc = run_capture([path, "--version"])
        output = (proc.stdout + proc.stderr).decode("utf-8", "replace")
        if proc.returncode != 0 or expected_version not in output:
            raise BuildError(
                f"{path} is not the pinned arm-none-eabi toolchain\n"
                f"  expected version: {expected_version}\n"
                f"  output: {output.strip()[:500]}"
            )
        expected_hash = lock["tools"][f"arm-none-eabi-{key}"]
        actual_hash = sha256_file(path)
        if actual_hash.lower() != expected_hash.lower():
            raise BuildError(
                f"ARM tool hash mismatch: {path}\n"
                f"  expected: {expected_hash}\n"
                f"  actual:   {actual_hash}"
            )
        ARM[key] = path

    proc = run_capture([ARM["cpp"], "-print-prog-name=cc1"])
    text = proc.stdout.decode("utf-8", "replace").strip()
    if not text:
        text = proc.stderr.decode("utf-8", "replace").strip()
    if proc.returncode != 0 or not text:
        raise BuildError("arm-none-eabi-cpp could not locate cc1")
    cc1 = Path(text.splitlines()[0].strip())
    if not cc1.is_absolute():
        candidate = ROOT / cc1
        if candidate.is_file():
            cc1 = candidate
    if not cc1.is_file():
        raise BuildError(f"cc1 not found: {cc1}")
    expected_cc1 = lock["tools"]["cc1"]
    actual_cc1 = sha256_file(cc1)
    if actual_cc1.lower() != expected_cc1.lower():
        raise BuildError(
            f"cc1 hash mismatch: {cc1}\n"
            f"  expected: {expected_cc1}\n"
            f"  actual:   {actual_cc1}"
        )
    ARM["cc1"] = cc1
    print(f"ARM GNU toolchain OK ({expected_version})")


def check_rom() -> None:
    if not ROM.is_file():
        raise BuildError(f"missing ROM input: {ROM}")
    actual = hashlib.sha1(ROM.read_bytes()).hexdigest()
    if actual != ROM_SHA1:
        raise BuildError(
            f"ROM SHA1 mismatch: {ROM}\n"
            f"  expected: {ROM_SHA1}\n"
            f"  actual:   {actual}"
        )
    print(f"ROM OK: {ROM.relative_to(ROOT)}")


def check_environment() -> None:
    check_python()
    verify_toolchain()
    verify_arm()
    check_rom()


@dataclass
class Target:
    obj: str
    source: str
    repo_source: str
    kind: str
    compiler: str | None = None
    cflags: list[str] = field(default_factory=list)
    cppflags: list[str] = field(default_factory=list)
    asflags: list[str] = field(default_factory=list)
    generated_s: str | None = None
    assemble_s: str | None = None
    extra_deps: list[str] = field(default_factory=list)
    pins: bool = False


SECTION_RE = re.compile(
    r'^\s*(\.[A-Za-z0-9_.]+)\s+0x([0-9A-Fa-f]+)(?:\s+\([^)]*\))?\s*:\s*\{\s*(.*?)\s*\}\s*$'
)
OBJECT_RE = re.compile(r"(\S+\.o)\([^)]+\)")
PROGBITS_RE = re.compile(rb'^\t\.section ([A-Za-z0-9_.]+),"ax",%progbits\r?$', re.M)

OLD_AGBCC = {
    "src/343M4ASoundEngine/m4a.c",
    "src/005TilePaletteManager/TilePaletteManager_PaletteHandleSet_Construct.c",
    "src/098RecordBackedActor/RecordBackedActor_GetBounds.c",
    "src/071Entity/f_08020034.c",
    "src/072SavedActor/f_08021390.c",
    "src/075ChickenActor/f_080228CC.c",
}
EXPLICIT_F_SOURCES = {
    "src/305SpriteTileAllocation/SpriteTileAllocation_DrawIfAllocated.c",
    "src/306MapRenderer/f_080A5834.c",
    "src/294CalendarScene/CalendarScene_DrawFrame.c",
    "src/131FieldSpriteFrameSet/FieldSpriteFrameSet_DrawFrame.c",
    "src/132FieldSpriteScatterGroup/FieldSpriteScatterGroup_DrawAlternatingHalf.c",
    "src/132FieldSpriteScatterGroup/FieldSpriteScatterGroup_QueueFrameUploads.cc",
    "src/060FieldPaletteCache/FieldPaletteCache_SetPaletteSlotColors.c",
    "src/055FieldSceneRuntime/FieldSceneRuntime_Draw.cc",
    "src/308SceneEffectSprites/SceneEffectSprites_AdvanceLifetimes.c",
    "src/449FieldPauseMenuGraphics/f_080E03D8.c",
    "src/077SheepActor/f_08023FB8.c",
}
C_EXTRA_FLAGS = {
    "src/305SpriteTileAllocation/SpriteTileAllocation_DrawIfAllocated.c": ["-mlong-calls"],
    "src/306MapRenderer/f_080A5834.c": ["-mlong-calls"],
    "src/131FieldSpriteFrameSet/FieldSpriteFrameSet_DrawFrame.c": ["-mlong-calls"],
    "src/308SceneEffectSprites/SceneEffectSprites_AdvanceLifetimes.c": ["-fno-strength-reduce"],
    "src/449FieldPauseMenuGraphics/f_080E03D8.c": ["-O1"],
    "src/077SheepActor/f_08023FB8.c": ["-O1"],
}
TC_LONGCALL_SOURCES = {"src/132FieldSpriteScatterGroup/FieldSpriteScatterGroup_DrawAlternatingHalf.c", "src/060FieldPaletteCache/FieldPaletteCache_SetPaletteSlotColors.c"}
FILL041_SOURCES = {"src/132FieldSpriteScatterGroup/FieldSpriteScatterGroup_QueueFrameUploads.cc", "src/055FieldSceneRuntime/FieldSceneRuntime_Draw.cc"}
SPECIAL_SOURCES = (
    OLD_AGBCC
    | EXPLICIT_F_SOURCES
    | set(C_EXTRA_FLAGS)
    | TC_LONGCALL_SOURCES
    | FILL041_SOURCES
    | {
        "src/141NpcState/state_all.cc",
    }
)


def parse_lds_objects() -> dict[str, int]:
    text = (ROOT / "fomt_cn.lds").read_text(encoding="utf-8")
    objects: dict[str, int] = {}
    for line in text.splitlines():
        m = SECTION_RE.match(line)
        if not m:
            continue
        address = int(m.group(2), 16)
        for om in OBJECT_RE.finditer(m.group(3)):
            obj = om.group(1)
            if obj.startswith("*/"):
                obj = obj[2:]
            obj = "build/" + obj
            objects[obj] = min(objects.get(obj, 1 << 60), address)
    return objects


def source_for_object(obj: str) -> tuple[str, str]:
    stem = Path(obj).stem
    if obj.startswith("build/asm/"):
        repo_rel = f"asm/{stem}.s"
        if not (REPO / repo_rel).is_file():
            raise BuildError(f"missing source for {obj}: {repo_rel}")
        return repo_rel, f"../../{repo_rel}"
    if obj.startswith("build/src/"):
        candidates = []
        source_stem = obj.removeprefix("build/").removesuffix(".o")
        candidates.extend(
            f"{source_stem}{ext}"
            for ext in (".c", ".cc", ".cpp", ".s")
            if (REPO / f"{source_stem}{ext}").is_file()
        )
        if len(candidates) != 1:
            raise BuildError(f"expected exactly one source for {obj}, got {candidates}")
        repo_rel = candidates[0]
        return repo_rel, f"../../{repo_rel}"
    raise BuildError(f"cannot map object to source: {obj}")


def make_source_target(obj: str, repo_source: str, command_source: str) -> Target:
    if repo_source.endswith(".s"):
        return Target(
            obj=obj,
            source=command_source,
            repo_source=repo_source,
            kind="asm",
            asflags=ASFLAGS,
        )

    is_cpp = repo_source.endswith((".cc", ".cpp"))
    is_f = repo_source.startswith("src/106RoamingNpcActor/") or Path(repo_source).name.startswith("f_") or repo_source.startswith(("src/003DiaryMenu/", "src/004EntryName/", "src/005TilePaletteManager/", "src/006SceneContext/", "src/007SoundManager/", "src/008DmaTransfer/", "src/009InputManager/", "src/010ScreenFade/", "src/011TaskListGuard/", "src/012DisplayBuffer/", "src/013OamBuffer/", "src/014IntrusiveTaskList/", "src/034GameState/", "src/035GameOptions/", "src/036FarmHouseDecorationSelection/", "src/037SaveData/", "src/038AnimalNameText/", "src/039SceneController/", "src/040opcommands/", "src/046AdvancedScriptCommands/", "src/047GameplayScriptCommands/", "src/048StateScriptCommands/", "src/049NpcAndWorldScriptCommands/", 
        "src/050InteractionAudioAndData/",
        "src/051NpcInteractionCommands/",
        "src/052PlayerAndUiScriptCommands/",
        "src/053WorldMapHelpers/",
        "src/054FieldSceneLifecycle/",
        "src/055FieldSceneRuntime/",
        "src/056FieldMapTransition/",
        "src/057RandomMapHelpers/",
        "src/058ClockAndDaylight/",
        "src/059FieldObjectAndCollision/",
        "src/061FieldCellMapping/",
        "src/062FarmAndMineFieldActions/",
        "src/063FieldSceneServices/",
        "src/064MapOverlaysAndRecordPlayer/",
        "src/065FarmFieldRecovery/",
        "src/066FieldClockAdvance/",
        "src/067FieldObjectPresentation/",
        "src/068ShippingMilestones/",
        "src/069FieldSceneAccessors/",
        "src/071Entity/",
        "src/072SavedActor/",
        "src/073SavedActorVariant/",
        "src/074SavedActorVariantSprite/",
        "src/075ChickenActor/",
        "src/076CowActor/",
        "src/077SheepActor/",
        "src/078ActorBoundsBuilders/",
        "src/079InventoryItemRank/",
        "src/080SavedActorVtable5A98/",
        "src/081ActorStateSetup/",
        "src/082ActorCollisionProbes/",
        "src/083ActorToolSlot/",
        "src/085InventoryRankSelection/",
        "src/101FarmTaskTarget/",
        "src/102HarvestSpriteActor/",
        "src/103HarvestSpriteController/",
        "src/104NpcScheduleQuery/",
        "src/105NpcEntity/NPCEntity_Slot",
        "src/106RoamingNpcActorBase/",
        "src/107SouthTownRoamingNpc1/",
        "src/108SouthTownRoamingNpc2/",
        "src/109YodelRanchHouseRoamingNpc/",
        "src/110InnSecondFloorRoamingNpc/",
        "src/111MovingActorConstruction/",
        "src/112WorldPropEntities/",
        "src/120AnimalBehaviorQueries/",
        "src/121AnimalBehaviorVtable690C/",
        "src/122AnimalBehaviorVtable68FC/",
        "src/123AnimalBehaviorVtable68EC/",
        "src/124AnimalBehaviorVtable68DC/",
        "src/125AnimalBehaviorVtable68CC/",
        "src/126ActorEntityVtable691C/",
        "src/127AnimatedFieldActor/AnimatedFieldActor_Construct.cc",
        "src/127AnimatedFieldActor/AnimatedFieldActor_Destroy.cc",
        "src/127AnimatedFieldActor/AnimatedFieldActor_DrawWithShadow.c",
        "src/127AnimatedFieldActor/AnimatedFieldActor_StepWander.c",
        "src/127AnimatedFieldActor/AnimatedFieldActor_LookupPhaseOffset.cc",
        "src/127AnimatedFieldActor/AnimatedFieldActor_LookupQuarterShiftedPhaseOffset.cc",
        "src/127AnimatedFieldActor/AnimatedFieldActor_PlaySongOnAvailablePlayer.cc",
        "src/128AmbientActorSpawn/",
        "src/129FieldActorFactoryAndAnimation/",
        "src/130MapResourceIndex/",
        "src/131FieldSpriteFrameSet/",
        "src/132FieldSpriteScatterGroup/",
        "src/133DialogueNameResolver/",
        "src/134ScriptSceneFactory/",
        "src/135AnimatedTilemapWindow/",
        "src/136TilemapClearCommand/",
        "src/137FieldPauseMenu/",
        "src/138FieldHud/",
        "src/139NpcScheduleDates/",
        "src/140NpcSchedulePositions/",
        "src/143ScriptGameState/",
        "src/144GlyphTileRaster/",
        "src/145TileGraphicsPrimitives/",
        "src/146TilemapTaskVtable6C98/",
        "src/147OamAttributePacking/",
        "src/148DecimalDisplay/",
        "src/149DecimalTilesTaskVtable6C88/",
        "src/150DecimalTilesTaskVtable6C78/",
        "src/151TilemapTaskExecuteAdapters/",
        "src/152MaskedTileCopyTask/",
        "src/153DialogueGlyphBuffer/",
        "src/154DialogueInputVtable6CD8/",
        "src/155DialogueFrameTilemapTask/",
        "src/156DialogueWindowImpl/",
        "src/157Window/Window_Construct.c",
        "src/157Window/Window_Destroy.c",
        "src/157Window/Window_GetImplField08.c",
        "src/157Window/Window_ShowTextDefault.c",
        "src/157Window/Window_ShowTextWithMode.c",
        "src/157Window/Window_ShowTextWithRate.c",
        "src/157Window/Window_ForwardTextWithRate.c",
        "src/157Window/Window_GetActiveField158.c",
        "src/157Window/Window_RenderChoiceStrings.c",
        "src/157Window/Window_ShowChoiceDialog.c",
        "src/157Window/Window_ClearFlags.c",
        "src/157Window/Window_SetFlags.c",
        "src/158DialogueFrameTilemapConstruction/DialogueFrameTilemapConstruction_Construct.c",
        "src/159DialogueInputConstruction/DialogueInputConstruction_HasNonzeroKeyByte.c",
        "src/159DialogueInputConstruction/DialogueInputConstruction_Construct.c",
        "src/160DialogueGlyphBufferResources/DialogueGlyphBufferResources_GetFlag1A.c",
        "src/160DialogueGlyphBufferResources/DialogueGlyphBufferResources_SetCursor.c",
        "src/160DialogueGlyphBufferResources/DialogueGlyphBufferResources_AppendRowSprites.c",
        "src/160DialogueGlyphBufferResources/DialogueGlyphBufferResources_UploadDirtyTiles.c",
        "src/160DialogueGlyphBufferResources/DialogueGlyphBufferResources_Construct.c",
        "src/160DialogueGlyphBufferResources/DialogueGlyphBufferResources_ResolveRowIndex.c",
        "src/160DialogueGlyphBufferResources/DialogueGlyphBufferResources_GetRow.c",
        "src/160DialogueGlyphBufferResources/DialogueGlyphBufferResources_GetRowAlias.c",
        "src/161MaskedTileCopyConstruction/MaskedTileCopyConstruction_Construct.c",
        "src/162TilemapFrameDrawing/",
        "src/163ScrollableRecordScene/",
        "src/164ScrollableRecordSceneOwner/",
        "src/165RandomizedRecordTable/",
        "src/166IndexedRecordAccess/",
        "src/167FishingMinigameScene/",
        "src/168FishingMinigameSceneOwner/",
        "src/169RaceRecordSet/",
        "src/170RaceMinigameScene/",
        "src/171RaceMinigameSceneOwner/",
        "src/172RecordsScreen/",
        "src/173RecordsScreenOwner/",
        "src/174SpriteResourceArchive/",
        "src/175SpriteAnimationPlayback/",
        "src/176SpriteOamRendering/",
        "src/177IntroDialogueScene/",
        "src/178IntroDialogueSceneOwner/",
        "src/179PauseMenu/",
        "src/180MenuPageVtable6EA8/",
        "src/181MenuPageVtable6E98/",
        "src/182AnimalListPresentation/",
        "src/183MenuPageVtable6E88/",
        "src/184MenuPageVtable6E78/",
        "src/185MenuPageVtable6E68/",
        "src/186MenuPageVtable6E58/",
        "src/187MenuPageVtable6E48/",
        "src/188MenuPageVtable6E38/",
        "src/189PauseMenuPageSelection/",
        "src/190PauseMenuOwner/",
        "src/191SceneVtable6ED8/",
        "src/192SceneVtable6ED8Owner/",
        "src/193BirthdaySelectionScene/",
        "src/194BirthdaySelectionSceneOwner/",
        "src/195FarmMapActor/",
        "src/196FarmMapViewer/",
        "src/197MenuSceneVtable6F6C/",
        "src/198MenuPageVtable6F5C/",
        "src/199MenuPageVtable6F4C/",
        "src/200MenuPageVtable6F3C/",
        "src/201MenuPageVtable6F2C/",
        "src/202MenuPageIconQueue/",
        "src/203MenuScenePageNavigation/",
        "src/204MenuSceneOwnerVtable6F7C/",
        "src/205MenuIconQueueAdapters/",
        "src/206ResourceCache/",
        "src/207TilePool/",
        "src/208ScrollingBackgroundRows/",
        "src/209BackgroundTransferCommand/",
        "src/210ScrollableMenuScene/",
        "src/211ScrollableMenuPage/",
        "src/212ScrollingMessageScene/",
        "src/213ScrollingMessageSceneOwner/",
        "src/214RegionMapPresentation/",
        "src/215RegionMapViewer/",
        "src/216TextSelectionScene/",
        "src/217TextSelectionSceneOwner/",
        "src/218PoultryShopScene/",
        "src/219PoultryShopSceneOwner/",
        "src/220ShopSceneVtable7044/",
        "src/221ShopSceneOwnerVtable7060/",
        "src/222ShopSceneVtable7038/",
        "src/223ShopSceneOwnerVtable7050/",
        "src/224ShopSceneVtable7070/",
        "src/225ShopSceneOwnerVtable707C/",
        "src/226ShopSceneVtable708C/",
        "src/227ShopSceneOwnerVtable7098/",
        "src/228ShopSceneVtable70A8/",
        "src/229ShopSceneOwnerVtable70B4/",
        "src/230ShopSceneVtable70C4/",
        "src/231ShopSceneOwnerVtable70D0/",
        "src/232ArticleShopScene/",
        "src/233ArticleShopSceneOwner/",
        "src/234ShopSceneVtable70FC/",
        "src/235ShopSceneOwnerVtable7108/",
        "src/236BlacksmithOrderScene/",
        "src/237BlacksmithOrderSceneOwner/",
        "src/238ShopSceneVtable7144/",
        "src/239ShopSceneOwnerVtable7150/",
        "src/240LivestockShopScene/",
        "src/241LivestockShopSceneOwner/",
        "src/242InventorySceneVtable717C/",
        "src/243InventorySceneOwnerVtable7188/",
        "src/244InventorySceneVtable7198/",
        "src/245InventorySceneOwnerVtable71A4/",
        "src/246InventorySceneVtable71B4/",
        "src/247InventorySceneOwnerVtable71C0/",
        "src/248InventorySceneVtable71D0/",
        "src/249InventorySceneOwnerVtable71DC/",
        "src/250InventorySceneVtable71EC/",
        "src/251InventorySceneOwnerVtable71F8/",
        "src/252GiftWrappingInventoryScene/",
        "src/253GiftWrappingInventorySceneOwner/",
        "src/254SetupDialogueScene/",
        "src/255SetupDialogueSceneOwner/",
        "src/256SetupDialogueCallbacks/",
        "src/257SetupStateMachineVtable755C/SetupStateMachineVtable755C_Construct.c",
        "src/257SetupStateMachineVtable755C/SetupStateMachineVtable755C_Destroy.c",
        "src/257SetupStateMachineVtable755C/SetupStateMachineVtable755C_Configure.c",
        "src/257SetupStateMachineVtable755C/SetupStateMachineVtable755C_Update.c",
        "src/257SetupStateMachineVtable755C/SetupStateMachineVtable755C_DispatchStateCallback.c",
        "src/258SetupStateMachineVtable7458/SetupStateMachineVtable7458_Construct.c",
        "src/258SetupStateMachineVtable7458/SetupStateMachineVtable7458_Destroy.c",
        "src/258SetupStateMachineVtable7458/SetupStateMachineVtable7458_Configure.c",
        "src/258SetupStateMachineVtable7458/SetupStateMachineVtable7458_Update.c",
        "src/258SetupStateMachineVtable7458/SetupStateMachineVtable7458_DispatchStateCallback.c",
        "src/260SetupNameRecord/SetupNameRecord_Construct.c",
        "src/260SetupNameRecord/SetupNameRecord_Destroy.c",
        "src/260SetupNameRecord/SetupNameRecord_LoadNames.c",
        "src/260SetupNameRecord/SetupNameRecord_EncodeName.c",
        "src/260SetupNameRecord/SetupNameRecord_DecodeName.c",
        "src/261GroupedRenderRecordFlush/GroupedRenderRecordFlush_Flush.c",
        "src/262CookingScene/",
        "src/263CookingSceneOwner/",
        "src/264CookingRecipeMatcher/",
        "src/265CookingRecipeRecords/",
        "src/266FarmMoneyHistory/",
        "src/277ActorStateRecord/ActorStateRecord_Reset.c",
        "src/278ToolGradeRecord/ToolGradeRecord_Construct.c",
        "src/278ToolGradeRecord/ToolGradeRecord_IsTrackedTool.c",
        "src/278ToolGradeRecord/ToolGradeRecord_GetToolIndex.c",
        "src/278ToolGradeRecord/ToolGradeRecord_GetFirstGroupValue.c",
        "src/278ToolGradeRecord/ToolGradeRecord_GetSecondGroupValue.c",
        "src/279IndexedVariantFlags/IndexedVariantFlags_ClearAll.c",
        "src/279IndexedVariantFlags/IndexedVariantFlags_IsClear.c",
        "src/279IndexedVariantFlags/IndexedVariantFlags_SelectVariantDescriptor.c",
        "src/279IndexedVariantFlags/IndexedVariantFlags_Set.c",
        "src/279IndexedVariantFlags/IndexedVariantFlags_Clear.c",
        "src/280PackedSelectionState/PackedSelectionState_ClearEntries.c",
        "src/280PackedSelectionState/PackedSelectionState_HasEntries.c",
        "src/280PackedSelectionState/PackedSelectionState_InsertUniqueEntry.c",
        "src/280PackedSelectionState/PackedSelectionState_RemoveEntry.c",
        "src/280PackedSelectionState/PackedSelectionState_IsSelectedValue.c",
        "src/280PackedSelectionState/PackedSelectionState_SetSelectedValue.c",
        "src/280PackedSelectionState/PackedSelectionState_ClearSelectedValue.c",
        "src/280PackedSelectionState/PackedSelectionState_Construct.c",
        "src/281FishCatchRecords/FishCatchRecords_Construct.c",
        "src/281FishCatchRecords/FishCatchRecords_RecordCatch.c",
        "src/281FishCatchRecords/FishCatchRecords_HasAllMainEntries.c",
        "src/281FishCatchRecords/FishCatchRecords_GetMainEntryTotal.c",
        "src/281FishCatchRecords/FishCatchRecords_GetCount.c",
        "src/281FishCatchRecords/FishCatchRecords_GetBestValue.c",
        "src/282FieldGrid/FieldGrid_Construct.c",
        "src/282FieldGrid/FieldGrid_GenerateLayout.c",
        "src/282FieldGrid/FieldGrid_ScatterWithSpacing.c",
        "src/282FieldGrid/FieldGrid_ScatterDaily.c",
        "src/282FieldGrid/FieldGrid_GetWidth.c",
        "src/282FieldGrid/FieldGrid_GetHeight.c",
        "src/282FieldGrid/FieldGrid_GetCellKind.c",
        "src/282FieldGrid/FieldGrid_CountCellKinds.c",
        "src/286HarvestSpriteTaskRecords/HarvestSpriteTaskRecords_BuildDefaultSpriteLocation.c",
        "src/286HarvestSpriteTaskRecords/HarvestSpriteTaskRecords_MatchEntry.c",
        "src/286HarvestSpriteTaskRecords/HarvestSpriteTaskRecords_ContainsEntry.c",
        "src/286HarvestSpriteTaskRecords/HarvestSpriteTaskRecords_SetEntry.c",
        "src/286HarvestSpriteTaskRecords/HarvestSpriteTaskRecords_ClearEntry.c",
        "src/287NamedNpcRecord/",
        "src/288NpcEB7/",
        "src/289NpcECC/",
        "src/290NpcEEB/",
        "src/291Residents9/",
        "src/292ResidentLocationPresets/",
        "src/293ForageState/",
        "src/294CalendarScene/",
        "src/295CalendarSceneOwner/",
        "src/296HarvestSpriteMinigameLaunchers/",
        "src/297HarvestSpriteMinigameOwnerVtable76B8/",
        "src/298HarvestSpriteMinigameOwnerVtable76C8/",
        "src/299HarvestSpriteMinigameOwnerVtable76D8/",
        "src/300SceneContinuationVtable76E8/",
        "src/301NamingSceneContinuation/",
        "src/302FishingResolution/",
        "src/303TimedValueTable/",
        "src/305SpriteTileAllocation/",
        "src/306MapRenderer/",
        "src/307SaveBackedMapRenderer/",
        "src/308SceneEffectSprites/",
        "src/309TerrainMovementQueries/",
        "src/310SceneActorResourceBank/",
        "src/311FieldPresentationScene/",
        "src/312ProgressDateTable/",
        "src/313DialoguePortraitFrames/",
        "src/314DialogueTextPlayback/",
        "src/315FiveSlotMinigameScene/",
        "src/316FiveSlotMinigameSceneOwner/",
        "src/317MinigameShortTextRecord/",
        "src/318TwoActorMinigameScene/",
        "src/319TwoActorMinigameSceneOwner/",
        "src/320MinigameSceneVtable7968/",
        "src/321MinigameSceneOwnerVtable7974/",
        "src/322HarvestSpriteWateringScene/",
        "src/323HarvestSpriteWateringSceneOwner/",
        "src/324ShopQuantityScene/",
        "src/325ShopItemFrameRecord/",
        "src/326ShopTilemapCommandQueue/",
        "src/327InventoryPanelVtable79EC/",
        "src/328InventoryPanelVtable79DC/",
        "src/329InventorySceneBase/",
        "src/330InventoryCursor/",
        "src/331InventorySceneVtable7A0C/",
        "src/332InventoryDetailPanel/",
        "src/333InventorySourceCursor/",
        "src/334InventoryItemText/",
        "src/335PlotGridMapRenderer/",
        "src/336RuntimeHeap/",
        "src/337JoyBusLink/",
        "src/338PackedFourByteRecord/",
        "src/341InterruptHandlerTable/",
        "src/345WaitStateMemoryTransfer/",
        "src/348RuntimeAllocationRetry/",
        "src/349StartupSceneFactories/",
        "src/350IntroSceneTeardown/",
        "src/351AbstractObjectVtable/",
        "src/142ScriptEngine/ScriptEngine_DispatchGameCall.cc",
    )) and repo_source not in {
        "src/050InteractionAudioAndData/SceneAudio_FadeOutBackgroundMusic.c",
        "src/050InteractionAudioAndData/SceneAudio_IsBackgroundMusicActive.c",
        "src/050InteractionAudioAndData/SceneAudio_StartWorldBackgroundMusic.c",
        "src/056FieldMapTransition/FieldMapTransition_ChangeMap.cc",
        "src/062FarmAndMineFieldActions/MineFieldActions_DigMineSoil.c",
        "src/063FieldSceneServices/SceneAudio_GetWorldBgmSequence.c",
        "src/063FieldSceneServices/SceneAudio_RefreshWorldBackgroundMusic.c",
        "src/064MapOverlaysAndRecordPlayer/SceneAudio_RemoveRecordPlayerAlbum.c",
        "src/064MapOverlaysAndRecordPlayer/SceneAudio_SetRecordPlayerAlbum.c",
        "src/067FieldObjectPresentation/SceneWindowsAndObjectCache_RebuildMapZeroSeasonalWindows.c",
    }
    if is_cpp:
        compiler = CC1PLUS
        cflags = CXXFLAGS_LENIENT if is_f else CXXFLAGS
        kind = "cpp"
    else:
        compiler = CC1
        cflags = CFLAGS_NOWERROR if is_f else CFLAGS
        kind = "c"

    if repo_source in OLD_AGBCC:
        compiler = OLD_CC1

    stem = Path(repo_source).stem
    if repo_source in EXPLICIT_F_SOURCES:
        generated_s = f"build/src/{stem}.s"
    else:
        general_stem = stem[2:] if stem.startswith("f_") else stem
        generated_s = f"build/src/{general_stem}.s"

    target = Target(
        obj=obj,
        source=command_source,
        repo_source=repo_source,
        kind=kind,
        compiler=compiler,
        cflags=list(cflags),
        cppflags=list(CPPFLAGS),
        generated_s=generated_s,
        assemble_s=generated_s,
    )

    if repo_source in C_EXTRA_FLAGS:
        target.cflags += C_EXTRA_FLAGS[repo_source]

    if repo_source.startswith("src/112WorldPropEntities/") and is_cpp:
        # Isolate the reference ABI and its per-function IWRAM long calls.
        target.compiler = TC_AGBCP
        target.cppflags = ["-nostdinc", "-I", "../../include/fomt_compat",
                           "-DVERSION_US", "-DREGION_US", "-DUS"] + CPPFLAGS

    if repo_source in TC_LONGCALL_SOURCES:
        target.compiler = TC_AGBCC
        target.cflags = list(CFLAGS_NOWERROR)
        target.cppflags = [
            "-I",
            f"{TC_REL}/tc_longcall/include",
            "-I",
            f"{TC_REL}/libagbc++",
            "-I",
            f"{TC_REL}/libsix/include",
            "-iquote",
            "../..",
            "-iquote",
            "../../include",
            "-Wno-trigraphs",
            "-fno-exceptions",
        ]

    if repo_source in FILL041_SOURCES:
        target.compiler = CC1PLUS
        target.cflags = list(CXXFLAGS_LENIENT)
        target.cppflags = [
            "-I",
            f"{TC_REL}/stlport_4_1b4/stlport",
            "-I",
            f"{TC_REL}/stlport_4_1b4/cpp-include",
            "-I",
            f"{TC_REL}/stlport_4_1b4/include",
        ] + CPPFLAGS

    if repo_source == "src/141NpcState/state_all.cc":
        target.cflags = list(CXXFLAGS_LENIENT)

    if repo_source == "src/294CalendarScene/CalendarScene_DrawFrame.c":
        target.pins = True
        target.extra_deps.append("../../analysis/apply_pins.py")

    return target


def make_targets() -> list[Target]:
    objects = parse_lds_objects()
    targets: list[Target] = []
    for obj in sorted(objects, key=lambda name: (objects[name], name)):
        repo_source, command_source = source_for_object(obj)
        targets.append(make_source_target(obj, repo_source, command_source))

    assets = sorted((ROOT / "assets").glob("*.s"), key=lambda path: path.name)
    for path in assets:
        name = path.stem
        targets.append(
            Target(
                obj=f"build/{name}.o",
                source=f"assets/{path.name}",
                repo_source=f"assets/{path.name}",
                kind="asset",
                asflags=ASSET_ASFLAGS,
            )
        )

    target_objs = [t.obj for t in targets]
    if len(set(target_objs)) != len(target_objs):
        raise BuildError("duplicate object paths in build plan")
    used_special = {t.repo_source for t in targets} & SPECIAL_SOURCES
    missing = SPECIAL_SOURCES - used_special
    if missing:
        raise BuildError(f"special source(s) not linked by fomt_cn.lds: {sorted(missing)}")
    return targets


def object_is_current(target: Target, force: bool) -> bool:
    if force:
        return False
    obj = ROOT / target.obj
    if not obj.is_file():
        return False
    # GCC and GAS emit one make rule, with relative paths and no -MP stubs.
    # Missing metadata (including an interrupted build) is always a cache miss.
    try:
        rule = obj.with_suffix('.d').read_text(encoding='utf-8').replace('\\\n', ' ')
    except (OSError, UnicodeError):
        return False
    name, _, body = rule.partition(':')
    if name != target.obj or not body.strip() or '\\' in body or '\n' in body.strip():
        return False
    deps = [Path(__file__), ARM_LOCK, TOOLCHAIN / 'SHA256SUMS', ROOT / target.source]
    deps.extend(ROOT / dep for dep in target.extra_deps)
    deps.extend(ROOT / dep for dep in body.split())
    obj_mtime = obj.stat().st_mtime_ns
    for dep in deps:
        try:
            if dep.stat().st_mtime_ns > obj_mtime:
                return False
        except OSError:
            return False
    return True


def align_sections(path: Path) -> None:
    data = path.read_bytes()
    names = [m.decode("ascii") for m in PROGBITS_RE.findall(data)]
    extra = bytearray()
    for name in names:
        extra += b'\t.section "' + name.encode("ascii") + b'"\n'
        extra += b"\t.align 2, 0\n"
    extra += b"\t.text\n\t.align 2, 0\n"
    path.write_bytes(data + bytes(extra))


def run_script(name: str, args: list[str]) -> None:
    script = REPO / "analysis" / name
    if not script.is_file():
        raise BuildError(f"missing analysis script: {script}")
    proc = run_capture([sys.executable, script, *args])
    if proc.returncode != 0:
        output = (proc.stdout + proc.stderr).decode("utf-8", "replace")
        raise BuildError(f"{name} failed for {args}:\n{output[-4000:]}")


def assemble(target: Target, source_s: str, depfile: Path | None = None) -> None:
    obj_path = ROOT / target.obj
    obj_path.parent.mkdir(parents=True, exist_ok=True)
    flags = ["--MD", str(depfile)] if depfile else []
    proc = run_capture([ARM["as"], *target.asflags, *flags, source_s, "-o", target.obj])
    if proc.returncode != 0:
        output = (proc.stdout + proc.stderr).decode("utf-8", "replace")
        raise BuildError(f"assembler failed for {target.obj}:\n{output[-4000:]}")


def preprocess(target: Target, depfile: Path | None = None) -> subprocess.CompletedProcess[bytes]:
    flags = ["-MD", "-MF", str(depfile), "-MT", target.obj] if depfile else []
    cpp = run_capture([ARM["cpp"], *target.cppflags, *flags, target.source])
    if cpp.returncode:
        detail = cpp.stderr.decode('utf-8', 'replace')[-4000:]
        raise BuildError(f"preprocessor failed for {target.source} (exit {cpp.returncode}):\n{detail}")
    return cpp


def compile_target(target: Target) -> str:
    # Publish the dependency rule only after assembly and any object patches succeed.
    dep = (ROOT / target.obj).with_suffix('.d')
    dep.unlink(missing_ok=True)
    tmp = dep.with_suffix('.d.tmp')
    tmp.parent.mkdir(parents=True, exist_ok=True)
    tmp.unlink(missing_ok=True)
    message = _compile_target(target, tmp)
    tmp.replace(dep)
    return message


def _compile_target(target: Target, depfile: Path) -> str:
    if target.kind in ("asset", "asm"):
        assemble(target, target.source, depfile)
        return f"AS {target.source}"

    assert target.generated_s is not None
    assert target.assemble_s is not None
    assert target.compiler is not None
    (ROOT / target.generated_s).parent.mkdir(parents=True, exist_ok=True)

    cpp = preprocess(target, depfile)
    compile_proc = subprocess.run(
        [target.compiler, *target.cflags, "-o", target.generated_s],
        cwd=ROOT,
        input=cpp.stdout,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )
    if compile_proc.returncode != 0:
        output = (
            cpp.stderr
            + compile_proc.stdout
            + compile_proc.stderr
        ).decode("utf-8", "replace")
        raise BuildError(
            f"compiler failed for {target.source} -> {target.obj}:\n{output[-4000:]}"
        )

    align_sections(ROOT / target.generated_s)

    assemble(target, target.assemble_s)
    if target.pins:
        run_script("apply_pins.py", [target.source, target.obj])

    return f"{'CP' if target.kind == 'cpp' else 'CC'} {target.source}"


def build_objects(targets: list[Target], jobs: int, force: bool) -> None:
    pending = [t for t in targets if not object_is_current(t, force)]
    print(f"Objects: {len(targets)} total, {len(pending)} to build, {len(targets) - len(pending)} up to date")
    if not pending:
        return
    errors: list[Exception] = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as executor:
        futures = {executor.submit(compile_target, t): t for t in pending}
        for future in concurrent.futures.as_completed(futures):
            try:
                message = future.result()
            except Exception as exc:
                errors.append(exc)
                for other in futures:
                    other.cancel()
                break
            print(message)
    if errors:
        raise errors[0]


DIAGNOSTIC_RE = re.compile(
    r"^(?P<file>.+?):(?P<line>\d+):(?:(?P<column>\d+):)?\s*"
    r"(?P<level>warning|error):\s*(?P<message>.*)$"
)
FUNCTION_CONTEXT_RE = re.compile(
    r"^(?P<file>.+?):\s+In (?:static )?(?:member )?function\s+"
    r"[`'\x22](?P<function>[^`'\x22]+)[`'\x22]:$"
)


def _diagnostic_path(raw: str) -> str:
    path = Path(raw)
    try:
        if not path.is_absolute():
            path = (ROOT / path).resolve()
        return path.relative_to(REPO).as_posix()
    except (OSError, ValueError):
        return raw.replace("\\", "/")


def _extract_callee(message: str) -> tuple[str | None, int | None]:
    patterns: tuple[tuple[str, str | None], ...] = (
        (r"implicit declaration of function\s+[`'\x22]([^`'\x22]+)[`'\x22]", "callee"),
        (r"conflicting types for built-in function\s+[`'\x22]([^`'\x22]+)[`'\x22]", "callee"),
        (r"passing arg (\d+) of\s+[`'\x22]([^`'\x22]+)[`'\x22]", "argument"),
        (r"incompatible type for argument (\d+) of\s+[`'\x22]([^`'\x22]+)[`'\x22]", "argument"),
        (r"too (?:few|many) arguments to function\s+[`'\x22]([^`'\x22]+)[`'\x22]", "callee"),
        (r"call to function\s+[`'\x22]([^`'\x22]+)[`'\x22]", "callee"),
    )
    for pattern, kind in patterns:
        match = re.search(pattern, message)
        if not match:
            continue
        if kind == "argument":
            return match.group(2), int(match.group(1))
        return match.group(1), None
    return None, None


def _classify_warning(message: str, target_kind: str) -> str:
    if "implicit declaration of function" in message:
        return "implicit_declaration"
    if "conflicting types for built-in function" in message:
        return "builtin_conflict"
    if "always_inline attribute ignored" in message or "attribute directive ignored" in message:
        return "not_prototype"
    if "right shift count >= width" in message:
        return "not_prototype"
    if "type defaults to" in message or "defaults to 'int'" in message:
        return "not_prototype"
    if "makes integer from pointer" in message or "makes pointer from integer" in message:
        return "pointer_integer"
    if "discards qualifiers" in message:
        return "cpp_permissive" if target_kind == "cpp" else "qualifier"
    if "invalid conversion" in message and "void" in message:
        return "cpp_permissive"
    if "conversion from" in message and "void" in message:
        return "cpp_permissive"
    if (
        "passing arg" in message
        or "too few arguments" in message
        or "too many arguments" in message
        or "incompatible type for argument" in message
    ):
        return "prototype"
    return "other"


def _warning_type(message: str, callee: str | None) -> str:
    if callee:
        quoted = r"[`'\x22]" + re.escape(callee) + r"[`'\x22]"
        return re.sub(quoted, "<callee>", message)
    return message


def _parse_compiler_diagnostics(
    text: str, target: Target
) -> tuple[list[dict[str, object]], list[dict[str, object]]]:
    warnings: list[dict[str, object]] = []
    errors: list[dict[str, object]] = []
    function: str | None = None
    for raw_line in text.splitlines():
        line = raw_line.rstrip("\r")
        if line.endswith(": At global scope:") or line.endswith(": At top level:"):
            function = None
            continue
        context = FUNCTION_CONTEXT_RE.match(line)
        if context:
            function = context.group("function")
            continue
        match = DIAGNOSTIC_RE.match(line)
        if not match:
            continue
        level = match.group("level")
        message = match.group("message").strip()
        callee, argument = _extract_callee(message)
        entry: dict[str, object] = {
            "file": _diagnostic_path(match.group("file")),
            "line": int(match.group("line")),
            "column": int(match.group("column")) if match.group("column") else None,
            "warning_type": _warning_type(message, callee),
            "message": message,
            "category": _classify_warning(message, target.kind),
            "callee": callee,
            "function": function,
            "argument": argument,
            "target": target.repo_source,
        }
        if level == "warning":
            warnings.append(entry)
        elif level == "error":
            errors.append(entry)
    return warnings, errors


def _scan_warning_target(
    index: int, target: Target, tmpdir: str
) -> tuple[int, list[dict[str, object]], list[dict[str, object]], int]:
    output = Path(tmpdir) / f"{index:04d}_{Path(target.obj).stem}.s"
    assert target.compiler is not None
    cpp = preprocess(target)
    compile_proc = subprocess.run(
        [target.compiler, *target.cflags, "-o", str(output)],
        cwd=ROOT,
        input=cpp.stdout,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )
    diagnostics = (
        cpp.stderr + compile_proc.stderr + compile_proc.stdout
    ).decode("utf-8", "replace")
    warnings, errors = _parse_compiler_diagnostics(diagnostics, target)
    return index, warnings, errors, compile_proc.returncode


def _warning_allowlist_key(entry: dict[str, object]) -> tuple[str, str, int, str, str]:
    return (
        str(entry["target"]),
        str(entry["file"]),
        int(entry["line"]),
        str(entry["warning_type"]),
        str(entry["callee"] or ""),
    )


def _display_path(path: Path) -> str:
    try:
        return str(path.relative_to(ROOT))
    except ValueError:
        return str(path)


def _load_warning_allowlist() -> list[dict[str, object]]:
    path = WARNING_ALLOWLIST
    if not path.exists():
        raise BuildError(f"missing warning allowlist: {_display_path(path)}")
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        raise BuildError(f"cannot read {_display_path(path)}: {exc}") from exc
    if not isinstance(data, dict) or not isinstance(data.get("entries"), list):
        raise BuildError(f"{_display_path(path)} must contain an entries list")
    entries: list[dict[str, object]] = []
    required = (
        "target",
        "file",
        "line",
        "warning_type",
        "callee",
        "reason",
        "source_comment",
    )
    for index, entry in enumerate(data["entries"]):
        if not isinstance(entry, dict):
            raise BuildError(f"{_display_path(path)} entry {index} is not an object")
        missing = [key for key in required if key not in entry]
        if missing:
            raise BuildError(
                f"{_display_path(path)} entry {index} missing: {', '.join(missing)}"
            )
        if not str(entry["reason"]).strip():
            raise BuildError(f"{_display_path(path)} entry {index} has an empty reason")
        if not str(entry["source_comment"]).startswith("/* ABI:"):
            raise BuildError(
                f"{_display_path(path)} entry {index} source_comment must start with /* ABI:"
            )
        entries.append(entry)
    return entries


def _check_warning_allowlist(warnings: list[dict[str, object]]) -> int:
    entries = _load_warning_allowlist()
    allowed: Counter[tuple[str, str, int, str, str]] = Counter()
    for entry in entries:
        count = int(entry.get("count", 1))
        if count < 1:
            raise BuildError("warning allowlist count must be positive")
        allowed[_warning_allowlist_key(entry)] += count
    current = Counter(_warning_allowlist_key(warning) for warning in warnings)
    extra_counts = current - allowed
    stale_counts = allowed - current
    extra_rows: list[dict[str, object]] = []
    if extra_counts:
        for warning in warnings:
            key = _warning_allowlist_key(warning)
            if extra_counts.get(key, 0) > 0:
                extra_rows.append(warning)
                extra_counts[key] -= 1
    if extra_rows:
        print(
            f"error: {len(extra_rows)} warning(s) not covered by "
            f"{_display_path(WARNING_ALLOWLIST)}:",
            file=sys.stderr,
        )
        for warning in extra_rows:
            target = str(warning.get("target") or "")
            callee = warning.get("callee")
            suffix = f" in {callee}" if callee else ""
            print(
                f"  {target}:{warning['file']}:{warning['line']}: "
                f"{warning['warning_type']}{suffix}",
                file=sys.stderr,
            )
    if stale_counts:
        print(f"note: {sum(stale_counts.values())} allowlisted warning(s) no longer occur")
    if extra_rows:
        return 1
    print(f"Warning allowlist check: OK ({len(warnings)} current warnings allowed)")
    return 0


def scan_warnings(targets: list[Target], jobs: int, check: bool = False) -> int:
    source_targets = [t for t in targets if t.kind in ("c", "cpp")]
    print(f"Scanning {len(source_targets)} C/C++ targets for warnings...")
    warnings: list[dict[str, object]] = []
    errors: list[dict[str, object]] = []
    failed_targets: list[dict[str, object]] = []
    failures: list[int] = []

    with tempfile.TemporaryDirectory(prefix="fomt_cn_warnings_") as tmpdir:
        with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as executor:
            futures = {
                executor.submit(_scan_warning_target, index, target, tmpdir): index
                for index, target in enumerate(source_targets)
            }
            for future in concurrent.futures.as_completed(futures):
                index = futures[future]
                try:
                    _, target_warnings, target_errors, returncode = future.result()
                except Exception as exc:
                    raise BuildError(
                        f"warning scan failed for {source_targets[index].repo_source}: {exc}"
                    ) from exc
                warnings.extend(target_warnings)
                errors.extend(target_errors)
                if returncode != 0:
                    failed_targets.append(
                        {
                            "target": source_targets[index].repo_source,
                            "returncode": returncode,
                        }
                    )
                    failures.append(index)

    warnings.sort(key=lambda w: (str(w["file"]), int(w["line"]), str(w["callee"] or ""), str(w["message"])))
    errors.sort(key=lambda w: (str(w["file"]), int(w["line"]), str(w["message"])))
    failed_targets.sort(key=lambda w: str(w["target"]))
    failures.sort()

    by_callee: dict[str, list[dict[str, object]]] = {}
    by_function: dict[str, list[dict[str, object]]] = {}
    for warning in warnings:
        callee_key = str(warning["callee"] or "(no callee)")
        function_key = str(warning["function"] or "(no function)")
        by_callee.setdefault(callee_key, []).append(warning)
        by_function.setdefault(function_key, []).append(warning)

    category_counts = Counter(str(w["category"]) for w in warnings)
    warning_type_counts = Counter(str(w["warning_type"]) for w in warnings)
    callee_counts = Counter(str(w["callee"] or "(no callee)") for w in warnings)
    function_counts = Counter(str(w["function"] or "(no function)") for w in warnings)
    file_counts = Counter(str(w["file"]) for w in warnings)

    BUILD.mkdir(parents=True, exist_ok=True)
    output_path = BUILD / "warnings.json"
    data = {
        "summary": {
            "targets_scanned": len(source_targets),
            "warnings": len(warnings),
            "files": len(file_counts),
            "by_category": dict(sorted(category_counts.items())),
            "by_warning_type": dict(sorted(warning_type_counts.items())),
            "by_callee": dict(sorted(callee_counts.items())),
            "by_function": dict(sorted(function_counts.items())),
            "by_file": dict(sorted(file_counts.items())),
        },
        "warnings": warnings,
        "groups": {
            "by_callee": {key: by_callee[key] for key in sorted(by_callee)},
            "by_function": {key: by_function[key] for key in sorted(by_function)},
        },
        "compile_errors": errors,
        "failed_targets": failed_targets,
    }
    with output_path.open("w", encoding="utf-8", newline="\n") as fh:
        json.dump(data, fh, ensure_ascii=False, indent=2)
        fh.write("\n")

    print(f"Warnings: {len(warnings)} in {len(file_counts)} files")
    print("By category: " + ", ".join(f"{key}={value}" for key, value in sorted(category_counts.items())))
    print("Top callees:")
    for key, value in callee_counts.most_common(10):
        print(f"  {key}: {value}")
    print(f"Wrote {output_path.relative_to(ROOT)}")

    failed = bool(failures)
    if failures:
        names = ", ".join(source_targets[index].repo_source for index in failures)
        print(f"error: warning scan compile failed for: {names}", file=sys.stderr)
    if check and _check_warning_allowlist(warnings) != 0:
        failed = True
    return 1 if failed else 0


def link(targets: list[Target]) -> None:
    rsp = ROOT / "hmcn_objs.rsp"
    rsp.write_text("\n".join(t.obj for t in targets) + "\n", encoding="utf-8", newline="\n")
    for name in ("hmcn.elf", "hmcn.gba"):
        path = ROOT / name
        if path.exists():
            path.unlink()

    proc = run_capture(
        [
            ARM["ld"],
            "--allow-multiple-definition",
            "-T",
            "fomt_cn.lds",
            "-Map",
            "hmcn.map",
            "-o",
            "hmcn.elf",
            "@hmcn_objs.rsp",
        ]
    )
    if proc.returncode != 0:
        output = (proc.stdout + proc.stderr).decode("utf-8", "replace")
        raise BuildError(f"linker failed:\n{output[-4000:]}")
    if not (ROOT / "hmcn.elf").is_file():
        raise BuildError("linker did not produce hmcn.elf")

    proc = run_capture(
        [ARM["objcopy"], "-O", "binary", "hmcn.elf", "hmcn.gba"]
    )
    if proc.returncode != 0:
        output = (proc.stdout + proc.stderr).decode("utf-8", "replace")
        raise BuildError(f"objcopy failed:\n{output[-4000:]}")
    if not (ROOT / "hmcn.gba").is_file():
        raise BuildError("objcopy did not produce hmcn.gba")


def compare_rom() -> None:
    built = (ROOT / "hmcn.gba").read_bytes()
    expected = ROM.read_bytes()
    if built != expected:
        limit = min(len(built), len(expected))
        offset = next((i for i in range(limit) if built[i] != expected[i]), limit)
        raise BuildError(
            f"hmcn.gba does not match {ROM.name}: "
            f"length {len(built)} vs {len(expected)}, first difference at 0x{offset:X}"
        )
    print("hmcn.gba: OK")


def clean() -> None:
    targets = [
        BUILD,
        ROOT / "hmcn.elf",
        ROOT / "hmcn.gba",
        ROOT / "hmcn.map",
        ROOT / "hmcn_objs.rsp",
    ]
    for path in targets:
        if path.is_dir():
            shutil.rmtree(path)
        elif path.exists():
            path.unlink()
    print("clean: removed build outputs")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "command",
        nargs="?",
        choices=("build", "compare", "clean", "check", "warnings"),
        default="compare",
    )
    parser.add_argument("-j", "--jobs", type=int, default=None)
    parser.add_argument("--force", action="store_true")
    parser.add_argument(
        "--check",
        action="store_true",
        help="with warnings: fail if a warning is not covered by warnings_allowlist.json",
    )
    args = parser.parse_args()
    if args.check and args.command != "warnings":
        parser.error("--check is only supported with the warnings command")

    if args.command == "clean":
        clean()
        return 0

    try:
        check_environment()
        if args.command == "check":
            print("build environment OK")
            return 0
        jobs = args.jobs if args.jobs is not None else min(8, os.cpu_count() or 4)
        if jobs < 1:
            raise BuildError("--jobs must be at least 1")
        targets = make_targets()
        if args.command == "warnings":
            return scan_warnings(targets, jobs, check=args.check)
        build_objects(targets, jobs, args.force)
        link(targets)
        if args.command == "compare":
            compare_rom()
        return 0
    except BuildError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
