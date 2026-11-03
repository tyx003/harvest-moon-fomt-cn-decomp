#include "cli.hpp"
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <algorithm>
#include <map>
#include <set>
#include <fstream>
#include <string>
#include <vector>
#include "export.hpp"
#include "mapedit.hpp"
#include "pieces.hpp"
#include "maps.hpp"
#include "script.hpp"
#include "exits.hpp"
#include "readable.hpp"
#include "eventedit.hpp"
#include "schedule.hpp"
#include "sprite.hpp"
#include "popuri.hpp"
#include "render.hpp"
#include "rom.hpp"
#include "util.hpp"
namespace hm {
namespace {
const char* kBlockNames[6] = {"tiles", "palette", "palette2", "layer1", "layer2", "layer3"};
void printTable(const MapTable& table) {
    std::printf("source      : %s\n", table.source.c_str());
    if (table.getter) std::printf("getter      : 0x%08X\n", table.getter);
    std::printf("table base  : 0x%08X\n", table.base);
    std::printf("entries     : %zu\n", table.entries.size());
}
int commandLocate(const std::string& romPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    std::printf("rom    : %s\n", rom.fileName().c_str());
    std::printf("size   : %zu\n", rom.size());
    std::printf("sha1   : %s\n", rom.sha1().c_str());
    MapTable table = locateMapTable(rom);
    if (!table.found) {
        std::printf("locate : FAILED (%s)\n", table.error.c_str());
        return 1;
    }
    printTable(table);
    ScriptInfo scripts = locateScriptTable(rom);
    if (scripts.found) {
        std::printf("scripts: table 0x%08X, %d entries\n", scripts.table, scripts.count);
    } else {
        std::printf("scripts: %s\n", scripts.error.c_str());
    }
    return 0;
}
int commandDump(const std::string& romPath, const std::string& outPrefix) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    MapTable table = locateMapTable(rom);
    if (!table.found) {
        std::fprintf(stderr, "locate failed: %s\n", table.error.c_str());
        return 1;
    }
    std::string binPath = outPrefix + ".bin";
    std::string manifestPath = outPrefix + ".txt";
    FILE* bin = std::fopen(binPath.c_str(), "wb");
    FILE* manifest = std::fopen(manifestPath.c_str(), "w");
    if (!bin || !manifest) {
        std::fprintf(stderr, "cannot write output\n");
        return 1;
    }
    size_t totalBytes = 0;
    for (size_t i = 0; i < table.entries.size(); ++i) {
        MapBlocks blocks = decompressMap(rom, table.entries[i]);
        for (int k = 0; k < 6; ++k) {
            if (!blocks.ok[k]) continue;
            const std::vector<uint8_t>& data = blocks.block[k];
            std::fwrite(data.data(), 1, data.size(), bin);
            std::fprintf(manifest, "%zu %d %zu %s\n", i, k, data.size(),
                         sha1Hex(data.data(), data.size()).c_str());
            totalBytes += data.size();
        }
    }
    std::fclose(bin);
    std::fclose(manifest);
    std::printf("entries     : %zu\n", table.entries.size());
    std::printf("blocks bytes: %zu\n", totalBytes);
    std::printf("written     : %s / %s\n", binPath.c_str(), manifestPath.c_str());
    return 0;
}
int commandPng(const std::string& romPath, const std::string& outPath, int mapId, bool events,
               bool walkability, const std::string& palPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    MapTable table = locateMapTable(rom);
    if (!table.found || mapId < 0 || mapId >= static_cast<int>(table.entries.size())) {
        std::fprintf(stderr, "bad map id or table not found\n");
        return 1;
    }
    GlobalBank bank;
    std::string chosenPal = palPath;
    if (chosenPal.empty()) chosenPal = findPaletteNear(romPath);
    if (!chosenPal.empty()) {
        std::string palError;
        if (!loadMgbaPalette(chosenPal, bank, palError)) {
            std::fprintf(stderr, "palette: %s\n", palError.c_str());
        } else {
            std::printf("palette     : %s\n", chosenPal.c_str());
        }
    }
    const MapEntry& entry = table.entries[mapId];
    MapBlocks blocks = decompressMap(rom, entry);
    RenderOptions options;
    options.showEvents = events;
    options.showWalkability = walkability;
    MapImage image;
    if (!renderMap(rom, entry, blocks, bank, options, image, error)) {
        std::fprintf(stderr, "render failed: %s\n", error.c_str());
        return 1;
    }
    if (!writePng(outPath, image.rgba.data(), image.width, image.height, error)) {
        std::fprintf(stderr, "png failed: %s\n", error.c_str());
        return 1;
    }
    std::printf("map %d %dx%d -> %s (%dx%d px)\n", mapId, entry.width, entry.height,
                outPath.c_str(), image.width, image.height);
    return 0;
}
int commandJson(const std::string& romPath, const std::string& outPath, int mapId) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    MapTable table = locateMapTable(rom);
    if (!table.found || mapId < 0 || mapId >= static_cast<int>(table.entries.size())) {
        std::fprintf(stderr, "bad map id or table not found\n");
        return 1;
    }
    ScriptInfo scripts = locateScriptTable(rom);
    std::string json = buildMapJson(rom, table, mapId, std::string(), scripts);
    if (!writeFile(outPath, json.data(), json.size(), error)) {
        std::fprintf(stderr, "write failed: %s\n", error.c_str());
        return 1;
    }
    std::printf("map %d json -> %s (%zu bytes)\n", mapId, outPath.c_str(), json.size());
    return 0;
}
// Exit resolution self-check: prints every exit with its resolved targets and
// optionally writes the TSV.
int commandWarpTemplate(int loc, int x, int y, int facing) {
    if (loc < 0 || loc > 0xFFFF || x < 0 || x > 0xFFFF || y < 0 || y > 0xFFFF || facing < 0 ||
        facing > 255) {
        std::fprintf(stderr, "usage: --warp-template <loc> <x> <y> [facing]\n");
        return 1;
    }
    std::vector<uint8_t> code;
    auto push8 = [&code](uint8_t v) {
        code.push_back(0x23);
        code.push_back(v);
    };
    auto push16 = [&code](uint16_t v) {
        code.push_back(0x22);
        code.push_back(static_cast<uint8_t>(v & 0xFF));
        code.push_back(static_cast<uint8_t>(v >> 8));
    };
    auto call = [&code](uint32_t id) {
        code.push_back(0x21);
        code.push_back(static_cast<uint8_t>(id & 0xFF));
        code.push_back(static_cast<uint8_t>((id >> 8) & 0xFF));
        code.push_back(static_cast<uint8_t>((id >> 16) & 0xFF));
        code.push_back(static_cast<uint8_t>((id >> 24) & 0xFF));
    };
    if (loc <= 0xFF) {
        push8(static_cast<uint8_t>(loc));
    } else {
        push16(static_cast<uint16_t>(loc));
    }
    push16(static_cast<uint16_t>(x));
    push16(static_cast<uint16_t>(y));
    call(0x016);  // SET_MAP(loc, x, y)
    push8(0);     // player actor
    push16(static_cast<uint16_t>(x));
    push16(static_cast<uint16_t>(y));
    push8(static_cast<uint8_t>(facing));
    call(0x002);  // setActorPosition(0, x, y, facing)
    push8(2);
    push8(1);
    call(0x034);  // fadeIn(2, 1)
    code.push_back(0x20);  // end
    std::vector<uint8_t> blob;
    blob.push_back('R');
    blob.push_back('I');
    blob.push_back('F');
    blob.push_back('F');
    uint32_t riffSize = static_cast<uint32_t>(4 + 8 + 4 + code.size());
    blob.push_back(static_cast<uint8_t>(riffSize & 0xFF));
    blob.push_back(static_cast<uint8_t>((riffSize >> 8) & 0xFF));
    blob.push_back(static_cast<uint8_t>((riffSize >> 16) & 0xFF));
    blob.push_back(static_cast<uint8_t>((riffSize >> 24) & 0xFF));
    const char* tag = "SCR ";
    blob.insert(blob.end(), tag, tag + 4);
    const char* codeTag = "CODE";
    blob.insert(blob.end(), codeTag, codeTag + 4);
    uint32_t codeLen = static_cast<uint32_t>(code.size());
    blob.push_back(static_cast<uint8_t>(codeLen & 0xFF));
    blob.push_back(static_cast<uint8_t>((codeLen >> 8) & 0xFF));
    blob.push_back(static_cast<uint8_t>((codeLen >> 16) & 0xFF));
    blob.push_back(static_cast<uint8_t>((codeLen >> 24) & 0xFF));
    blob.insert(blob.end(), code.begin(), code.end());
    std::printf("// warp template: SET_MAP(%d, %d, %d) facing %d\n", loc, x, y, facing);
    std::printf("static const unsigned char kWarpScript[%zu] = {", blob.size());
    for (size_t i = 0; i < blob.size(); ++i) {
        if (i % 16 == 0) std::printf("\n    ");
        std::printf("0x%02X,", blob[i]);
    }
    std::printf("\n};\n\n");
    std::printf("bytecode %zu bytes, RIFF size field 0x%08X, total %zu bytes\n", code.size(),
                riffSize, blob.size());
    std::printf(
        "patch: terrainData[index] = exitId (high16 == 0, exitId > 2, exitId %% 4 == 0);\n"
        "       scriptTable[exitId / 4] = new script address (0x080F8230 + idx*4);\n"
        "       write the blob into free ROM space, then fix the pointer.\n");
    return 0;
}
int commandSprites(const std::string& romPath, const std::string& bankFilter) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    std::vector<SpriteBank> banks = detectSpriteBanks(rom);
    int counts[4] = {0, 0, 0, 0};
    for (const SpriteBank& bank : banks) counts[bank.category]++;
    std::printf("%s: %zu sprite banks (portraits %d, items %d, chars %d, widgets %d)\n",
                rom.fileName().c_str(), banks.size(), counts[kSpritePortraits], counts[kSpriteItems],
                counts[kSpriteCharacters], counts[kSpriteWidgets]);
    for (size_t i = 0; i < banks.size(); ++i) {
        const SpriteBank& bank = banks[i];
        if (!bankFilter.empty() && bank.name.find(bankFilter) == std::string::npos) continue;
        std::printf("  %-2zu %-16s 0x%08X anims %-5u frames %-5u oam %-5u tiles %-6u pals %-3u\n", i,
                    bank.name.c_str(), bank.def.address, bank.def.counts[0], bank.def.counts[1],
                    bank.def.counts[2], bank.def.counts[3], bank.def.counts[4]);
    }
    return 0;
}
int commandSizeCheck(const std::string& romPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed\n");
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    (void)maps;
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase db;
    db.load(rom, info);
    int checked = 0;
    int mismatched = 0;
    for (const Script& script : db.scripts()) {
        if (!script.ok) continue;
        ++checked;
        SaveReport report = validateBeforeSave(script);
        if (!report.ok || report.oldSize != report.newSize) {
            ++mismatched;
            if (mismatched <= 5) {
                std::printf("#%d old=%zu new=%zu %s\n", script.index, report.oldSize, report.newSize,
                            report.error.c_str());
            }
        }
    }
    std::printf("size check: %d scripts, %d mismatched\n", checked, mismatched);
    return mismatched == 0 ? 0 : 1;
}
int commandSaveGuardTest(const std::string& romPath, int index) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed\n");
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    (void)maps;
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase db;
    db.load(rom, info);
    const Script* original = db.at(index);
    if (!original) {
        std::fprintf(stderr, "script %d not found\n", index);
        return 1;
    }
    Script script = *original;
    SaveReport ok = validateBeforeSave(script);
    std::printf("clean script: ok=%d old=%zu new=%zu %s\n", ok.ok ? 1 : 0, ok.oldSize, ok.newSize,
                ok.error.c_str());
    // grow the bytecode by one byte: check 5 must reject it
    script.code.push_back(0x00);
    SaveReport grown = validateBeforeSave(script);
    std::printf("grown script: ok=%d old=%zu new=%zu %s\n", grown.ok ? 1 : 0, grown.oldSize,
                grown.newSize, grown.error.c_str());
    return grown.ok ? 1 : 0;
}
int commandTextEdit(const std::string& romPath, int index, int textIndex, const std::string& text,
                    const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed\n");
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    (void)maps;
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase db;
    db.load(rom, info);
    Script* script = db.mutableAt(index);
    if (!script || !script->ok) {
        std::fprintf(stderr, "script %d not found\n", index);
        return 1;
    }
    std::printf("before: %s\n",
                textIndex < static_cast<int>(script->texts.size())
                    ? script->texts[static_cast<size_t>(textIndex)].c_str()
                    : "<out of range>");
    if (!db.setTextContent(*script, textIndex, text, error)) {
        std::fprintf(stderr, "edit rejected: %s\n", error.c_str());
        return 1;
    }
    std::printf("after : %s\n", script->texts[static_cast<size_t>(textIndex)].c_str());
    if (!saveScriptToRom(rom, outPath, *script, error)) {
        std::fprintf(stderr, "save failed: %s\n", error.c_str());
        return 1;
    }
    std::printf("saved to %s\n", outPath.c_str());
    return 0;
}
int commandEditTest(const std::string& romPath, int index, int commandIndex, int argIndex,
                    uint32_t value, const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed\n");
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    (void)maps;
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase db;
    db.load(rom, info);
    Script* script = db.mutableAt(index);
    if (!script || !script->ok) {
        std::fprintf(stderr, "script %d not found\n", index);
        return 1;
    }
    std::vector<EventCommand> commands = buildEventCommands(*script);
    if (commandIndex < 0 || commandIndex >= static_cast<int>(commands.size())) {
        std::fprintf(stderr, "command index out of range (0..%zu)\n", commands.size());
        return 1;
    }
    const EventCommand& command = commands[static_cast<size_t>(commandIndex)];
    std::printf("before: %s\n", command.text.c_str());
    if (!applyCommandEdit(*script, command, argIndex, value)) {
        std::fprintf(stderr, "edit rejected\n");
        return 1;
    }
    db.reparse(*script);
    std::vector<EventCommand> after = buildEventCommands(*script);
    std::printf("after : %s\n", after[static_cast<size_t>(commandIndex)].text.c_str());
    if (!validateScriptCode(*script, error)) {
        std::fprintf(stderr, "validation failed: %s\n", error.c_str());
        return 1;
    }
    if (!saveScriptToRom(rom, outPath, *script, error)) {
        std::fprintf(stderr, "save failed: %s\n", error.c_str());
        return 1;
    }
    std::printf("saved to %s\n", outPath.c_str());
    return 0;
}
int commandCommands(const std::string& romPath, int index) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed\n");
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    (void)maps;
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase db;
    db.load(rom, info);
    const Script* script = db.at(index);
    if (!script) {
        std::fprintf(stderr, "script %d not found\n", index);
        return 1;
    }
    std::vector<EventCommand> commands = buildEventCommands(*script);
    std::printf("#%d  0x%08X  CODE %zu bytes, STR %zu strings, %zu commands\n", index,
                script->address, script->code.size(), script->texts.size(), commands.size());
    for (const EventCommand& command : commands) {
        std::printf("  %*s%s%s\n", command.depth * 4, "", command.text.c_str(),
                    command.editable ? "   [可编辑]" : "");
        for (const std::string& option : command.options) {
            std::printf("      ▸ %s\n", option.c_str());
        }
    }
    return 0;
}
int commandSwitch(const std::string& romPath, int index) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed\n");
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    (void)maps;
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase db;
    db.load(rom, info);
    const Script* script = db.at(index);
    if (!script) {
        std::fprintf(stderr, "script %d not found\n", index);
        return 1;
    }
    std::printf("#%d CODE %zu bytes, %zu switch blocks\n", index, script->code.size(),
                script->switchBlocks.size());
    for (size_t i = 0; i < script->switchBlocks.size(); ++i) {
        const SwitchBlock& block = script->switchBlocks[i];
        std::printf("  block %zu: %zu cases, targets %s\n", i, block.cases.size(),
                    block.targetsValid ? "valid" : "INVALID");
        for (const SwitchCase& item : block.cases) {
            std::printf("    case %-3u -> 0x%X\n", item.value, item.target);
        }
    }
    return 0;
}
int commandSchedules(const std::string& romPath, const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed\n");
        return 1;
    }
    std::vector<ScheduleGroup> groups = parseSchedules(rom);
    std::string text = renderSchedulesText(rom, groups);
    if (!writeFile(outPath, text.data(), text.size(), error)) {
        std::fprintf(stderr, "write failed\n");
        return 1;
    }
    int variants = 0;
    int entries = 0;
    for (const ScheduleGroup& group : groups) {
        for (const ScheduleVariant& variant : group.variants) {
            if (!variant.present) continue;
            ++variants;
            entries += static_cast<int>(variant.entries.size());
        }
    }
    std::printf("schedules: %zu groups, %d variants, %d entries -> %s (%zu bytes)\n", groups.size(),
                variants, entries, outPath.c_str(), text.size());
    return 0;
}
int commandSpriteFrame(const std::string& romPath, int bankIndex, int frameIndex) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed\n");
        return 1;
    }
    std::vector<SpriteBank> banks = detectSpriteBanks(rom);
    if (bankIndex < 0 || bankIndex >= static_cast<int>(banks.size())) {
        std::fprintf(stderr, "bank index out of range\n");
        return 1;
    }
    const SpriteBank& bank = banks[static_cast<size_t>(bankIndex)];
    SpriteFrameInfo info;
    if (!readFrameInfo(rom, bank.def, frameIndex, info)) {
        std::fprintf(stderr, "frame %d out of range\n", frameIndex);
        return 1;
    }
    std::printf("frame %d: oam %u+%u  tile %u+%u  col %u+%u  aff %u+%u\n", frameIndex, info.oamStart,
                info.oamLen, info.tileStart, info.tileLen, info.colStart, info.colLen,
                info.affStart, info.affLen);
    uint32_t tileAddress = bank.def.pools[3] + info.tileStart * 32u;
    uint32_t palAddress = bank.def.pools[4] + info.colStart * 32u;
    std::printf("tile address 0x%08X  palette address 0x%08X\n", tileAddress, palAddress);
    return 0;
}
int commandSpriteAnim(const std::string& romPath, int bankIndex, int animIndex) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    std::vector<SpriteBank> banks = detectSpriteBanks(rom);
    if (bankIndex < 0 || bankIndex >= static_cast<int>(banks.size())) {
        std::fprintf(stderr, "bank index out of range\n");
        return 1;
    }
    const SpriteBank& bank = banks[static_cast<size_t>(bankIndex)];
    SpriteAnimation anim = readAnimation(rom, bank.def, animIndex);
    if (!anim.ok) {
        std::fprintf(stderr, "animation %d not found\n", animIndex);
        return 1;
    }
    std::printf("%s anim %d: len=%u start=%u\n", bank.name.c_str(), animIndex, anim.length,
                anim.start);
    for (size_t i = 0; i < anim.frames.size(); ++i) {
        std::printf("  frame %-4u time %u\n", anim.frames[i], anim.times[i]);
    }
    return 0;
}
int commandSpritePng(const std::string& romPath, int bankIndex, int frameIndex,
                     const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    std::vector<SpriteBank> banks = detectSpriteBanks(rom);
    if (bankIndex < 0 || bankIndex >= static_cast<int>(banks.size())) {
        std::fprintf(stderr, "bank index out of range (0..%zu)\n", banks.size());
        return 1;
    }
    const SpriteBank& bank = banks[static_cast<size_t>(bankIndex)];
    RenderedSprite sprite = renderSpriteFrame(rom, bank.def, frameIndex);
    if (!sprite.ok) {
        std::fprintf(stderr, "render failed: %s\n", sprite.error.c_str());
        return 1;
    }
    if (!writePng(outPath, sprite.rgba.data(), sprite.width, sprite.height, error)) {
        std::fprintf(stderr, "png failed: %s\n", error.c_str());
        return 1;
    }
    std::printf("%s frame %d -> %s (%dx%d, origin %d,%d)\n", bank.name.c_str(), frameIndex,
                outPath.c_str(), sprite.width, sprite.height, sprite.originX, sprite.originY);
    return 0;
}
int commandReadableAll(const std::string& romPath, const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    (void)maps;
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase scripts;
    scripts.load(rom, info);
    std::string out;
    int rendered = 0;
    int failed = 0;
    int dialogueLines = 0;
    for (const Script& script : scripts.scripts()) {
        if (!script.ok) continue;
        ReadableScript readable = renderReadable(script);
        if (!readable.ok) {
            ++failed;
            out += "#" + std::to_string(script.index) + " FAILED: " + readable.error + "\n";
            continue;
        }
        ++rendered;
        out += "#" + std::to_string(script.index) + " event 0x";
        char buffer[16];
        std::snprintf(buffer, sizeof(buffer), "%04X", script.eventId);
        out += buffer;
        out += "\n";
        for (const ReadableLine& line : readable.lines) {
            out.append(static_cast<size_t>(line.indent) * 4, ' ');
            out += line.text;
            out += "\n";
        }
        out += "\n";
        dialogueLines += static_cast<int>(readable.dialogue.size());
    }
    if (!writeFile(outPath, out.data(), out.size(), error)) {
        std::fprintf(stderr, "write failed: %s\n", error.c_str());
        return 1;
    }
    std::printf("readable: %d scripts, %d failed, %d dialogue lines -> %s (%zu bytes)\n", rendered,
                failed, dialogueLines, outPath.c_str(), out.size());
    return failed == 0 ? 0 : 1;
}
int commandReadable(const std::string& romPath, int index) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    (void)maps;
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase scripts;
    scripts.load(rom, info);
    const Script* script = scripts.at(index);
    if (!script) {
        std::fprintf(stderr, "script #%d not found\n", index);
        return 1;
    }
    ReadableScript readable = renderReadable(*script);
    if (!readable.ok) {
        std::fprintf(stderr, "render failed: %s\n", readable.error.c_str());
        return 1;
    }
    std::printf("#%d  event 0x%04X  addr 0x%08X  code %zu bytes\n", script->index,
                script->eventId, script->address, script->code.size());
    for (const ReadableLine& line : readable.lines) {
        std::string indent(static_cast<size_t>(line.indent) * 4, ' ');
        std::printf("%s%s\n", indent.c_str(), line.text.c_str());
    }
    if (!readable.dialogue.empty()) {
        std::printf("\n-- dialogue --\n");
        for (const DialogueLine& line : readable.dialogue) {
            std::printf("  [speaker %d, portrait %d] %s\n", line.speaker, line.portrait,
                        line.text.c_str());
        }
    }
    return 0;
}
int commandLocs(const std::string& romPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase scripts;
    scripts.load(rom, info);
    ExitDatabase exits;
    exits.load(rom, maps, info, scripts);
    int resolved = 0;
    for (int loc = 0; loc < 52; ++loc) {
        int winter = -1;
        int summer = -1;
        bool ok = exits.locToMap(loc, winter, summer);
        if (ok) ++resolved;
        std::printf("loc %-2d  winter %-3s  summer %-3s%s\n", loc,
                    ok ? std::to_string(winter).c_str() : "-",
                    ok ? std::to_string(summer).c_str() : "-", ok ? "" : "  (mine / unresolved)");
    }
    std::printf("resolved %d / 52 locations\n", resolved);
    return 0;
}
int commandExits(const std::string& romPath, const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    if (!maps.found) {
        std::fprintf(stderr, "map table not found\n");
        return 1;
    }
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase scripts;
    scripts.load(rom, info);
    ExitDatabase exits;
    exits.load(rom, maps, info, scripts);
    std::vector<std::string> names;
    for (int i = 0; i < 66; ++i) {
        static const char* kNames[16] = {"牧场",   "牧场（冬）", "田地",   "田地（冬）",
                                         "北矿石镇", "北矿石镇（冬）", "玫瑰广场", "玫瑰广场（冬）",
                                         "海滩",   "海滩（冬）", "森林",   "森林（冬）",
                                         "山坡",   "山坡（冬）", "山左侧", "山左侧（冬）"};
        if (i < 16) {
            names.push_back(kNames[i]);
        } else if (i == 22) names.push_back("酒馆");
        else if (i == 25) names.push_back("杂货屋");
        else if (i == 29) names.push_back("诊所");
        else if (i == 31) names.push_back("教堂");
        else names.push_back(std::string());
    }
    std::printf("exits: %zu in %d maps, unresolved %d\n", exits.all().size(),
                static_cast<int>(maps.entries.size()), exits.unresolvedCount());
    for (const ExitInfo& exit : exits.all()) {
        std::printf(
            "map %-2d exit 0x%04X (%3d,%3d)-(%3d,%3d) n=%-2d script #%-4d loc=%-3d "
            "-> %s (夏 %d / 冬 %d) spawn (%d, %d)\n",
            exit.mapId, exit.exitId, exit.x0, exit.y0, exit.x1, exit.y1, exit.cellCount,
            exit.scriptIndex, exit.loc,
            exit.statusText(), exit.targetSummer, exit.targetWinter,
            exit.spawnX, exit.spawnY);
    }
    if (!outPath.empty()) {
        std::string tsv = exits.renderTsv(names);
        if (!writeFile(outPath, tsv.data(), tsv.size(), error)) {
            std::fprintf(stderr, "write failed: %s\n", error.c_str());
            return 1;
        }
        std::printf("tsv -> %s\n", outPath.c_str());
    }
    return 0;
}
int commandEvents(const std::string& romPath, const std::string& outPath, const std::string& mode) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    (void)maps;
    ScriptInfo info = locateScriptTable(rom);
    if (!info.found) {
        std::fprintf(stderr, "script table not found: %s\n", info.error.c_str());
        return 1;
    }
    ScriptDatabase database;
    database.load(rom, info);
    std::string out;
    if (mode == "summary") {
        database.renderSummary(out);
    } else if (mode == "dump") {
        database.renderDump(out);
    } else {
        ExitDatabase exits;
        exits.load(rom, maps, info, database);
        out = database.renderJson(rom, maps.base, [&exits](int loc, int& winter, int& summer) {
            return exits.locToMap(loc, winter, summer);
        });
    }
    if (mode != "json") {
        // The reference dumps were produced by Python's text-mode write on Windows,
        // so they use CRLF; match that to allow a byte-for-byte comparison.
        std::string crlf;
        crlf.reserve(out.size() + out.size() / 16);
        for (char c : out) {
            if (c == '\n') crlf += '\r';
            crlf += c;
        }
        out.swap(crlf);
    }
    if (!writeFile(outPath, out.data(), out.size(), error)) {
        std::fprintf(stderr, "write failed: %s\n", error.c_str());
        return 1;
    }
    int total = 0;
    int broken = 0;
    int truncated = 0;
    int withMap = 0;
    for (const Script& script : database.scripts()) {
        if (!script.ok) continue;
        ++total;
        if (script.truncated) ++truncated;
        if (script.setMap.present) ++withMap;
        if (script.error.size()) ++broken;
    }
    std::printf("%s: scripts %d, truncated %d, setMap %d, cjk %s -> %s (%zu bytes)\n",
                rom.fileName().c_str(), total, truncated, withMap,
                database.cjkSupported() ? "yes" : "no", outPath.c_str(), out.size());
    return (truncated == 0) ? 0 : 1;
}
int commandSelftest(const std::string& romPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "load failed: %s\n", error.c_str());
        return 1;
    }
    MapTable table = locateMapTable(rom);
    if (!table.found) {
        std::fprintf(stderr, "locate failed: %s\n", table.error.c_str());
        return 1;
    }
    std::printf("%s: table 0x%08X via %s, %zu entries\n", rom.fileName().c_str(), table.base,
                table.source.c_str(), table.entries.size());
    int failed = 0;
    for (size_t i = 0; i < table.entries.size(); ++i) {
        MapBlocks blocks = decompressMap(rom, table.entries[i]);
        std::string row = "id " + std::to_string(i) + " " +
                          std::to_string(table.entries[i].width) + "x" +
                          std::to_string(table.entries[i].height);
        bool anyFail = false;
        for (int k = 0; k < 6; ++k) {
            if (blocks.ok[k]) {
                row += " " + std::string(kBlockNames[k]) + "=" + std::to_string(blocks.block[k].size());
            } else if (k < 2) {
                anyFail = true;
                row += " " + std::string(kBlockNames[k]) + "=FAIL";
            }
        }
        if (anyFail) {
            ++failed;
            row += "  [" + blocks.error + "]";
        }
        std::printf("%s\n", row.c_str());
    }
    std::printf("failed entries: %d\n", failed);
    return failed == 0 ? 0 : 1;
}
void usage() {
    std::printf(
        "Harvest Moon FOMT map editor\n"
        "  map_editor.exe                          launch the editor\n"
        "  map_editor.exe --locate <rom>           detect and show the map table\n"
        "  map_editor.exe --selftest <rom>         decompress every entry and report\n"
        "  map_editor.exe --dump <rom> <prefix>    write decompressed blocks + manifest\n"
        "  map_editor.exe --png <rom> <out.png> --id N [--events] [--pal file]\n"
        "  map_editor.exe --json <rom> <out.json> --id N\n"
        "  map_editor.exe --events-summary <rom> <out.txt>   (validation: matches events_summary.txt)\n"
        "  map_editor.exe --events-dump    <rom> <out.txt>   (validation: matches events_all.txt)\n"
        "  map_editor.exe --events-json    <rom> <out.json>\n");
}
}  // namespace
int commandActors(const std::string& romPath);
int commandActorsCsv(const std::string& romPath, const std::string& outPath);
int commandPtrTilesetScan(const std::string& romPath, uint32_t address, int width, int height) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    if (!rom.rangeOk(address, static_cast<size_t>(width) * height * 2)) {
        std::fprintf(stderr, "pointer out of range\n");
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    const size_t cells = static_cast<size_t>(width) * height;
    std::vector<uint16_t> values(cells);
    for (size_t i = 0; i < cells; ++i) values[i] = rom.u16at(address + static_cast<uint32_t>(i * 2));
    std::printf("ptr 0x%08X %dx%d\n", address, width, height);
    double best = 1.0;
    size_t bestMap = 0;
    for (size_t m = 0; m < maps.entries.size(); ++m) {
        MapBlocks blocks = decompressMap(rom, maps.entries[m]);
        if (!blocks.has(0)) continue;
        const std::vector<uint8_t>& tiles = blocks.block[0];
        int blank = 0;
        for (uint16_t v : values) {
            const size_t base = static_cast<size_t>(v & 0x3FF) * 32;
            bool allZero = true;
            if (base + 32 > tiles.size()) {
                ++blank;
                continue;
            }
            for (int k = 0; k < 32; ++k) {
                if (tiles[base + k] != 0) { allZero = false; break; }
            }
            if (allZero) ++blank;
        }
        const double ratio = static_cast<double>(blank) / cells;
        if (ratio < best) { best = ratio; bestMap = m; }
    }
    std::printf("  best map %zu, blank %.0f%%\n", bestMap, best * 100);
    return 0;
}

int commandSampleWav(const std::string& romPath, int index, const std::string& outPath, int rate) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    auto plausible = [&](uint32_t at, uint32_t* length, uint32_t* pointer) {
        if (!rom.rangeOk(at, 12)) return false;
        const uint32_t len = rom.u32(at - kRomBase);
        const uint32_t ptr = rom.u32(at - kRomBase + 4);
        if (len < 16 || len > 0x20000) return false;
        if (!rom.rangeOk(ptr, len)) return false;
        *length = len;
        *pointer = ptr;
        return true;
    };
    struct Entry {
        uint32_t length;
        uint32_t pointer;
        uint16_t a, b;
    };
    std::vector<Entry> entries;
    uint32_t at = 0x0813AEA4;
    const uint32_t limit = at + 0x2000;
    while (at + 12 <= limit && static_cast<int>(entries.size()) < 512) {
        uint32_t length = 0, pointer = 0, nlen = 0, nptr = 0;
        if (plausible(at, &length, &pointer) && plausible(at + 12, &nlen, &nptr)) {
            while (plausible(at, &length, &pointer)) {
                entries.push_back(Entry{length, pointer,
                                        static_cast<uint16_t>(rom.u32(at - kRomBase + 8) & 0xFFFF),
                                        static_cast<uint16_t>(rom.u32(at - kRomBase + 10) & 0xFFFF)});
                at += 12;
            }
            continue;
        }
        at += 4;
    }
    if (index < 0 || index >= static_cast<int>(entries.size())) {
        std::fprintf(stderr, "index out of range (0..%zu)\n", entries.size() - 1);
        return 1;
    }
    const Entry& entry = entries[static_cast<size_t>(index)];
    std::vector<int16_t> pcm;
    pcm.reserve(entry.length);
    for (uint32_t i = 0; i < entry.length; ++i) {
        const uint8_t raw = rom.u8at(entry.pointer + i);
        pcm.push_back(static_cast<int16_t>(static_cast<int8_t>(raw)) * 256);
    }
    std::ofstream out(outPath, std::ios::binary);
    if (!out) {
        std::fprintf(stderr, "cannot write %s\n", outPath.c_str());
        return 1;
    }
    auto put32 = [&](uint32_t value) {
        char bytes[4] = {static_cast<char>(value & 0xFF), static_cast<char>((value >> 8) & 0xFF),
                         static_cast<char>((value >> 16) & 0xFF),
                         static_cast<char>((value >> 24) & 0xFF)};
        out.write(bytes, 4);
    };
    auto put16 = [&](uint16_t value) {
        char bytes[2] = {static_cast<char>(value & 0xFF), static_cast<char>((value >> 8) & 0xFF)};
        out.write(bytes, 2);
    };
    const uint32_t dataBytes = static_cast<uint32_t>(pcm.size() * 2);
    out.write("RIFF", 4);
    put32(36 + dataBytes);
    out.write("WAVEfmt ", 8);
    put32(16);
    put16(1);           // PCM
    put16(1);           // mono
    put32(static_cast<uint32_t>(rate));
    put32(static_cast<uint32_t>(rate) * 2);
    put16(2);
    put16(16);
    out.write("data", 4);
    put32(dataBytes);
    for (int16_t sample : pcm) {
        put16(static_cast<uint16_t>(sample));
    }
    std::printf("sample #%d @0x%08X, %u bytes -> %s @ %d Hz (a=0x%04X b=0x%04X)\n", index,
                entry.pointer, entry.length, outPath.c_str(), rate, entry.a, entry.b);
    return 0;
}

int commandSamples(const std::string& romPath, int tableAddress) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    const uint32_t base = static_cast<uint32_t>(tableAddress);
    auto plausible = [&](uint32_t at, uint32_t* length, uint32_t* pointer, uint16_t* a,
                         uint16_t* b) {
        if (!rom.rangeOk(at, 12)) return false;
        const uint32_t len = rom.u32(at - kRomBase);
        const uint32_t ptr = rom.u32(at - kRomBase + 4);
        if (len < 16 || len > 0x20000) return false;
        if (!rom.rangeOk(ptr, 16)) return false;
        *length = len;
        *pointer = ptr;
        *a = static_cast<uint16_t>(rom.u32(at - kRomBase + 8) & 0xFFFF);
        *b = static_cast<uint16_t>(rom.u32(at - kRomBase + 10) & 0xFFFF);
        return true;
    };
    std::printf("sample descriptors near 0x%08X (12-byte records, gaps allowed)\n", base);
    std::printf("  %-4s %-10s %8s  %-10s %6s %6s\n", "#", "address", "length", "data", "a", "b");
    int count = 0;
    uint32_t lowest = 0xFFFFFFFFu;
    uint32_t highest = 0;
    uint32_t at = base;
    const uint32_t limit = base + 0x2000;
    while (at + 12 <= limit) {
        uint32_t length = 0, pointer = 0;
        uint16_t a = 0, b = 0;
        uint32_t nextLength = 0, nextPointer = 0;
        uint16_t nextA = 0, nextB = 0;
        if (plausible(at, &length, &pointer, &a, &b) &&
            plausible(at + 12, &nextLength, &nextPointer, &nextA, &nextB)) {
            while (plausible(at, &length, &pointer, &a, &b)) {
                std::printf("  %-4d 0x%08X %8u  0x%08X  0x%04X 0x%04X\n", count, at, length,
                            pointer, a, b);
                lowest = std::min(lowest, pointer);
                highest = std::max(highest, pointer + length);
                ++count;
                at += 12;
            }
            continue;
        }
        at += 4;
    }
    std::printf("total %d descriptors\n", count);
    if (count > 0) {
        std::printf("sample data spans 0x%08X .. 0x%08X (%u bytes)\n", lowest, highest,
                    highest - lowest);
    }
    return 0;
}

int commandTileset(const std::string& romPath, const std::string& addressText, const std::string& outPath,
                   int paletteMap, int tilesPerRow, int tilePixels) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    const uint32_t address = static_cast<uint32_t>(std::strtoul(addressText.c_str(), nullptr, 0));
    if (!rom.rangeOk(address, 4)) {
        std::fprintf(stderr, "address out of range\n");
        return 1;
    }
    popuri::Result tiles = popuri::unpack(rom.data(), rom.size(), address - kRomBase);
    if (!tiles.ok) {
        std::fprintf(stderr, "not a compressed block at %s\n", addressText.c_str());
        return 1;
    }

    // palette: take the first palette block of the requested map
    std::vector<uint8_t> palette(256 * 4, 0);
    {
        MapTable maps = locateMapTable(rom);
        if (maps.found && paletteMap >= 0 && paletteMap < static_cast<int>(maps.entries.size())) {
            const MapEntry& entry = maps.entries[static_cast<size_t>(paletteMap)];
            for (int slot = 2; slot <= 3; ++slot) {  // palette, palette2
                const uint32_t pointer = entry.blockPtr(slot);
                if (pointer == 0) continue;
                popuri::Result colors = popuri::unpack(rom.data(), rom.size(), pointer - kRomBase);
                if (!colors.ok) continue;
                for (size_t i = 0; i < 256 && i * 2 + 1 < colors.data.size(); ++i) {
                    const uint16_t color =
                        static_cast<uint16_t>(colors.data[i * 2] | (colors.data[i * 2 + 1] << 8));
                    const uint8_t r = static_cast<uint8_t>((color & 0x1F) << 3);
                    const uint8_t g = static_cast<uint8_t>(((color >> 5) & 0x1F) << 3);
                    const uint8_t b = static_cast<uint8_t>(((color >> 10) & 0x1F) << 3);
                    palette[i * 4 + 0] = r;
                    palette[i * 4 + 1] = g;
                    palette[i * 4 + 2] = b;
                    palette[i * 4 + 3] = 255;
                }
                break;
            }
        }
    }
    if (palette[3] == 0) {
        for (int i = 0; i < 256; ++i) {  // grey ramp fallback
            palette[i * 4 + 0] = palette[i * 4 + 1] = palette[i * 4 + 2] =
                static_cast<uint8_t>(i);
            palette[i * 4 + 3] = 255;
        }
    }
    palette[3] = 0;  // colour 0 is transparent

    const int cell = tilePixels;
    const int scale = 3;
    const int bytesPerTile = cell * cell / 2;  // 4bpp
    const size_t tileCount = tiles.data.size() / static_cast<size_t>(bytesPerTile);
    if (tileCount == 0) {
        std::fprintf(stderr, "block too small for %dx%d tiles\n", cell, cell);
        return 1;
    }
    const int columns = std::max(1, tilesPerRow);
    const int rows = static_cast<int>((tileCount + columns - 1) / columns);
    MapImage sheet;
    sheet.width = columns * cell * scale;
    sheet.height = rows * cell * scale;
    sheet.rgba.assign(static_cast<size_t>(sheet.width) * sheet.height * 4, 0);
    for (size_t i = 0; i < sheet.rgba.size(); i += 4) {
        sheet.rgba[i + 0] = 24;
        sheet.rgba[i + 1] = 26;
        sheet.rgba[i + 2] = 32;
        sheet.rgba[i + 3] = 255;
    }
    for (size_t t = 0; t < tileCount; ++t) {
        const int cx = static_cast<int>(t % columns) * cell;
        const int cy = static_cast<int>(t / columns) * cell;
        for (int y = 0; y < cell; ++y) {
            for (int x = 0; x < cell; ++x) {
                const size_t index = t * static_cast<size_t>(bytesPerTile) +
                                     static_cast<size_t>(y) * (cell / 2) + x / 2;
                if (index >= tiles.data.size()) continue;
                const uint8_t value = (tiles.data[index] >> (x % 2 == 0 ? 0 : 4)) & 0xF;
                for (int sy = 0; sy < scale; ++sy) {
                    for (int sx = 0; sx < scale; ++sx) {
                        const size_t dst = (static_cast<size_t>((cy + y) * scale + sy) *
                                                sheet.width + (cx + x) * scale + sx) * 4;
                        sheet.rgba[dst + 0] = palette[value * 4 + 0];
                        sheet.rgba[dst + 1] = palette[value * 4 + 1];
                        sheet.rgba[dst + 2] = palette[value * 4 + 2];
                        sheet.rgba[dst + 3] = value == 0 ? 0 : 255;
                    }
                }
            }
        }
    }
    if (!writePng(outPath, sheet.rgba.data(), sheet.width, sheet.height, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    std::printf("tileset 0x%08X: %zu tiles of %dx%d -> %s (%dx%d), palette from map %d\n",
                address, tileCount, cell, cell, outPath.c_str(), sheet.width, sheet.height,
                paletteMap);
    return 0;
}

int commandTilePool(const std::string& romPath, const std::string& outPath, int maxBlocks) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    std::set<uint32_t> referenced;
    if (maps.found) {
        for (const MapEntry& entry : maps.entries) {
            for (int i = 0; i < 6; ++i) {
                const uint32_t pointer = entry.blockPtr(i);
                if (pointer != 0) referenced.insert(pointer);
            }
        }
    }
    struct Block {
        uint32_t address = 0;
        size_t packed = 0;
        size_t unpacked = 0;
    };
    std::vector<Block> blocks;
    size_t scan = 0x100000;  // skip the code region, which yields false positives
    while (scan + 4 <= rom.size() && static_cast<int>(blocks.size()) < maxBlocks) {
        if (!popuri::looksCompressed(rom.data(), rom.size(), scan)) {
            ++scan;
            continue;
        }
        popuri::Result result = popuri::unpack(rom.data(), rom.size(), scan);
        if (!result.ok || result.packedSize == 0) {
            ++scan;
            continue;
        }
        const uint32_t address = kRomBase + static_cast<uint32_t>(scan);
        if (referenced.find(address) == referenced.end() && result.data.size() >= 512 &&
            result.data.size() % 32 == 0) {
            blocks.push_back(Block{address, result.packedSize, result.data.size()});
        }
        scan += result.packedSize;
    }
    if (blocks.empty()) {
        std::fprintf(stderr, "no unreferenced compressed blocks\n");
        return 1;
    }
    std::printf("unreferenced compressed blocks rendered: %zu\n", blocks.size());
    for (size_t i = 0; i < blocks.size() && i < 12; ++i) {
        std::printf("  0x%08X  packed %6zu  unpacked %6zu\n", blocks[i].address, blocks[i].packed,
                    blocks[i].unpacked);
    }

    // each block is drawn as 4bpp 8x8 tiles, laid out in a grid of tiles
    const int scale = 1;
    const int tilesPerRow = 32;
    struct Panel {
        int width = 0;
        int height = 0;
        std::vector<uint8_t> rgba;
    };
    std::vector<Panel> panels;
    for (const Block& block : blocks) {
        popuri::Result result = popuri::unpack(rom.data(), rom.size(), block.address - kRomBase);
        if (!result.ok) continue;
        const size_t tiles = result.data.size() / 32;
        if (tiles == 0) continue;
        Panel panel;
        const int rows = static_cast<int>((tiles + tilesPerRow - 1) / tilesPerRow);
        panel.width = tilesPerRow * 8 * scale;
        panel.height = rows * 8 * scale;
        panel.rgba.assign(static_cast<size_t>(panel.width) * panel.height * 4, 0);
        for (size_t t = 0; t < tiles; ++t) {
            const int cx = static_cast<int>(t % tilesPerRow) * 8 * scale;
            const int cy = static_cast<int>(t / tilesPerRow) * 8 * scale;
            for (int y = 0; y < 8; ++y) {
                for (int x = 0; x < 8; ++x) {
                    const size_t index = t * 32 + static_cast<size_t>(y) * 4 + x / 2;
                    if (index >= result.data.size()) continue;
                    const uint8_t value = (result.data[index] >> (x % 2 == 0 ? 0 : 4)) & 0xF;
                    const uint8_t grey = static_cast<uint8_t>(value * 17);
                    const size_t p = (static_cast<size_t>(cy + y) * panel.width + cx + x) * 4;
                    panel.rgba[p] = grey;
                    panel.rgba[p + 1] = grey;
                    panel.rgba[p + 2] = grey;
                    panel.rgba[p + 3] = 255;
                }
            }
        }
        panels.push_back(std::move(panel));
    }
    if (panels.empty()) {
        std::fprintf(stderr, "nothing to render\n");
        return 1;
    }
    const int pad = 4;
    int sheetWidth = 0;
    for (const Panel& panel : panels) sheetWidth = std::max(sheetWidth, panel.width);
    int sheetHeight = pad;
    std::vector<int> tops;
    for (const Panel& panel : panels) {
        tops.push_back(sheetHeight);
        sheetHeight += panel.height + pad;
    }
    MapImage sheet;
    sheet.width = sheetWidth;
    sheet.height = sheetHeight;
    sheet.rgba.assign(static_cast<size_t>(sheetWidth) * sheetHeight * 4, 0);
    for (size_t i = 0; i < sheet.rgba.size(); i += 4) {
        sheet.rgba[i] = 20;
        sheet.rgba[i + 1] = 20;
        sheet.rgba[i + 2] = 24;
        sheet.rgba[i + 3] = 255;
    }
    for (size_t i = 0; i < panels.size(); ++i) {
        for (int y = 0; y < panels[i].height; ++y) {
            for (int x = 0; x < panels[i].width; ++x) {
                const uint8_t* src = panels[i].rgba.data() + (static_cast<size_t>(y) * panels[i].width + x) * 4;
                uint8_t* dst = sheet.rgba.data() +
                               (static_cast<size_t>(tops[i] + y) * sheetWidth + x) * 4;
                dst[0] = src[0];
                dst[1] = src[1];
                dst[2] = src[2];
                dst[3] = 255;
            }
        }
    }
    if (!writePng(outPath, sheet.rgba.data(), sheet.width, sheet.height, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    std::printf("sheet -> %s (%dx%d)\n", outPath.c_str(), sheet.width, sheet.height);
    return 0;
}

int commandDecodeBytes(const std::string& romPath, uint32_t address, int bytes) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    if (!rom.rangeOk(address, static_cast<size_t>(bytes))) {
        std::fprintf(stderr, "range\n");
        return 1;
    }
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase db;
    db.load(rom, info);
    const std::string text = db.decodeText(rom.data() + (address - kRomBase),
                                           static_cast<size_t>(bytes));
    std::printf("0x%08X: %s\n", address, text.c_str());
    return 0;
}

int commandCoverage(const std::string& romPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    const size_t total = rom.size();
    std::vector<uint8_t> covered(total, 0);
    auto mark = [&](uint32_t address, size_t bytes) {
        if (!rom.rangeOk(address, bytes)) return 0;
        const size_t offset = address - kRomBase;
        for (size_t i = 0; i < bytes && offset + i < total; ++i) covered[offset + i] = 1;
        return static_cast<int>(bytes);
    };

    size_t used = 0;
    for (size_t i = 0; i < total; ++i) {
        if (rom.u8(i) != 0xFF) ++used;
    }

    MapTable maps = locateMapTable(rom);
    size_t mapTableBytes = 0;
    size_t blockBytes = 0;
    size_t terrainBytes = 0;
    if (maps.found) {
        mapTableBytes = maps.entries.size() * 0x28;
        mark(maps.base, mapTableBytes);
        for (const MapEntry& entry : maps.entries) {
            for (int i = 0; i < 6; ++i) {
                const uint32_t pointer = entry.blockPtr(i);
                if (pointer == 0) continue;
                popuri::Result block = popuri::unpack(rom.data(), total, pointer - kRomBase);
                if (!block.ok) continue;
                blockBytes += mark(pointer, block.packedSize);
            }
            if (entry.terrainData != 0) {
                size_t bytes = 0;
                // terrain table is followed by the map: measure up to terrainMap when adjacent
                if (entry.terrainMap > entry.terrainData && entry.terrainMap - entry.terrainData < 4096) {
                    bytes = entry.terrainMap - entry.terrainData;
                } else {
                    bytes = 1024;
                }
                terrainBytes += mark(entry.terrainData, bytes);
            }
            if (entry.terrainMap != 0) {
                terrainBytes += mark(entry.terrainMap, static_cast<size_t>(entry.width) * entry.height);
            }
        }
    }

    ScriptInfo scripts = locateScriptTable(rom);
    size_t scriptTableBytes = 0;
    size_t scriptBytes = 0;
    if (scripts.found) {
        scriptTableBytes = static_cast<size_t>(scripts.count) * 4;
        mark(scripts.table, scriptTableBytes);
        ScriptDatabase db;
        db.load(rom, scripts);
        for (const Script& script : db.scripts()) {
            if (!script.ok || script.address == 0) continue;
            scriptBytes += mark(script.address, script.riffSize);
        }
    }

    PieceTable pieces = locatePieces(rom, maps);
    size_t pieceBytes = 0;
    size_t maskBytes = 0;
    if (pieces.found) {
        for (const MapPiece& piece : pieces.entries) {
            pieceBytes += mark(piece.address, piece.recordSize);
            for (uint32_t block : piece.blocks) {
                pieceBytes += mark(block, static_cast<size_t>(piece.width) * piece.height * 2);
            }
            if (piece.mask[0]) {
                maskBytes += mark(piece.mask[0], static_cast<size_t>(piece.width) * piece.height);
            }
            if (piece.mask[1]) {
                maskBytes += mark(piece.mask[1], static_cast<size_t>(piece.width) * piece.height);
            }
        }
    }

    size_t spriteBytes = 0;
    {
        const std::vector<SpriteBank> banks = detectSpriteBanks(rom);
        for (const SpriteBank& bank : banks) {
            if (bank.def.address == 0 || bank.def.end <= bank.def.address) continue;
            spriteBytes += mark(bank.def.address, bank.def.end - bank.def.address);
        }
    }

    size_t glyphBytes = 0;
    {
        const uint32_t glyphTable = 0x0877B76C;
        if (rom.rangeOk(glyphTable, 7850 * 2)) glyphBytes = mark(glyphTable, 7850 * 2);
    }

    // every popuri block in the ROM, including ones no map entry points at
    size_t otherBlockBytes = 0;
    int otherBlocks = 0;
    {
        size_t scan = 0;
        while (scan + 4 <= total) {
            if (!popuri::looksCompressed(rom.data(), total, scan)) {
                ++scan;
                continue;
            }
            popuri::Result block = popuri::unpack(rom.data(), total, scan);
            if (!block.ok || block.packedSize == 0) {
                ++scan;
                continue;
            }
            const uint32_t address = kRomBase + static_cast<uint32_t>(scan);
            const bool tileSized = block.data.size() >= 512 && block.data.size() % 32 == 0;
            if (covered[scan] == 0 && tileSized) {
                ++otherBlocks;
                otherBlockBytes += mark(address, block.packedSize);
            }
            scan += block.packedSize;
        }
    }

    size_t coveredBytes = 0;
    for (size_t i = 0; i < total; ++i) coveredBytes += covered[i];
    const size_t unaccounted = used > coveredBytes ? used - coveredBytes : 0;

    std::printf("ROM            %8zu bytes (%.1f MB)\n", total, total / 1048576.0);
    std::printf("used (non-FF)  %8zu bytes (%.1f MB)\n", used, used / 1048576.0);
    std::printf("accounted      %8zu bytes (%.1f MB)\n", coveredBytes, coveredBytes / 1048576.0);
    std::printf("  map table    %8zu\n", mapTableBytes);
    std::printf("  map blocks   %8zu\n", blockBytes);
    std::printf("  terrain      %8zu\n", terrainBytes);
    std::printf("  script table %8zu\n", scriptTableBytes);
    std::printf("  scripts      %8zu\n", scriptBytes);
    std::printf("  pieces       %8zu\n", pieceBytes);
    std::printf("  piece masks  %8zu\n", maskBytes);
    std::printf("  sprites      %8zu\n", spriteBytes);
    std::printf("  glyph table  %8zu\n", glyphBytes);
    std::printf("  other popuri %8zu  (%d blocks no map points at)\n", otherBlockBytes, otherBlocks);
    std::printf("unaccounted    %8zu bytes (%.1f MB) = %.1f%% of the used bytes\n", unaccounted,
                unaccounted / 1048576.0, used ? 100.0 * unaccounted / used : 0.0);

    // largest unaccounted runs
    struct Run {
        size_t offset = 0;
        size_t length = 0;
    };
    std::vector<Run> runs;
    size_t start = 0;
    bool inRun = false;
    for (size_t i = 0; i < total; ++i) {
        const bool counts = rom.u8(i) != 0xFF && !covered[i];
        if (counts && !inRun) {
            start = i;
            inRun = true;
        } else if (!counts && inRun) {
            runs.push_back(Run{start, i - start});
            inRun = false;
        }
    }
    if (inRun) runs.push_back(Run{start, total - start});
    std::sort(runs.begin(), runs.end(), [](const Run& a, const Run& b) { return a.length > b.length; });
    std::printf("largest unaccounted runs:\n");
    for (size_t i = 0; i < runs.size() && i < 15; ++i) {
        std::printf("  0x%06zX  %7zu bytes\n", runs[i].offset, runs[i].length);
    }
    return 0;
}

int commandMapGc(const std::string& romPath, int targetSize, bool apply) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    if (!maps.found) {
        std::fprintf(stderr, "map table not found\n");
        return 1;
    }
    std::set<uint32_t> referenced;
    for (const MapEntry& entry : maps.entries) {
        for (int i = 0; i < 6; ++i) {
            const uint32_t pointer = entry.blockPtr(i);
            if (pointer != 0) referenced.insert(pointer);
        }
    }

    struct Orphan {
        size_t offset = 0;
        size_t packed = 0;
        uint32_t size = 0;
    };
    std::vector<Orphan> orphans;
    size_t total = 0;
    size_t offset = 0;
    while (offset + 4 <= rom.size()) {
        if (!popuri::looksCompressed(rom.data(), rom.size(), offset)) {
            ++offset;
            continue;
        }
        popuri::Result result = popuri::unpack(rom.data(), rom.size(), offset);
        if (!result.ok) {
            ++offset;
            continue;
        }
        const uint32_t address = kRomBase + static_cast<uint32_t>(offset);
        // only reclaim blocks this editor wrote: they are literal streams whose
        // packed size is exactly payload + 8 bytes (header + padded words)
        const bool literalStream = result.packedSize == static_cast<size_t>(targetSize) + 8;
        if (literalStream && result.data.size() == static_cast<size_t>(targetSize) &&
            referenced.find(address) == referenced.end()) {
            orphans.push_back(Orphan{offset, result.packedSize, static_cast<uint32_t>(result.data.size())});
            total += result.packedSize;
        }
        offset += result.packedSize > 0 ? result.packedSize : 4;
    }

    std::printf("map table: %zu maps, %zu referenced blocks\n", maps.entries.size(),
                referenced.size());
    std::printf("orphan blocks with %d-byte payload: %zu, reclaimable %zu bytes\n",
                targetSize, orphans.size(), total);
    for (size_t i = 0; i < orphans.size() && i < 40; ++i) {
        std::printf("  0x%08X  %6zu bytes\n", kRomBase + static_cast<uint32_t>(orphans[i].offset),
                    orphans[i].packed);
    }
    if (!apply) {
        std::printf("dry run; pass --apply to blank them\n");
        return 0;
    }
    // keep a fingerprint of every referenced block so we can prove nothing broke
    std::map<uint32_t, uint64_t> before;
    for (const MapEntry& entry : maps.entries) {
        for (int i = 0; i < 6; ++i) {
            const uint32_t pointer = entry.blockPtr(i);
            if (pointer == 0) continue;
            popuri::Result check = popuri::unpack(rom.data(), rom.size(), pointer - kRomBase);
            uint64_t hash = 1469598103934665603ull;
            for (uint8_t byte : check.data) {
                hash = (hash ^ byte) * 1099511628211ull;
            }
            before[pointer] = hash;
        }
    }
    uint8_t* bytes = rom.mutableData();
    for (const Orphan& orphan : orphans) {
        std::memset(bytes + orphan.offset, 0xFF, orphan.packed);
    }
    if (!rom.save(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }

    Rom check;
    if (!check.load(romPath, error)) {
        std::fprintf(stderr, "reload failed\n");
        return 1;
    }
    MapTable maps2 = locateMapTable(check);
    int mismatched = 0;
    for (const MapEntry& entry : maps2.entries) {
        for (int i = 0; i < 6; ++i) {
            const uint32_t pointer = entry.blockPtr(i);
            if (pointer == 0) continue;
            popuri::Result again = popuri::unpack(check.data(), check.size(), pointer - kRomBase);
            uint64_t hash = 1469598103934665603ull;
            for (uint8_t byte : again.data) {
                hash = (hash ^ byte) * 1099511628211ull;
            }
            auto it = before.find(pointer);
            if (!again.ok || it == before.end() || it->second != hash) ++mismatched;
        }
    }
    std::printf("blanked %zu orphan blocks, %d referenced blocks differ after reload\n",
                orphans.size(), mismatched);
    return mismatched == 0 ? 0 : 1;
}

int commandPatchCode(const std::string& romPath, int scriptIndex, int offset, int value,
                     const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase db;
    db.load(rom, info);
    Script* script = db.mutableAt(scriptIndex);
    if (!script || !script->ok) {
        std::fprintf(stderr, "script %d not found\n", scriptIndex);
        return 1;
    }
    if (offset < 0 || offset >= static_cast<int>(script->code.size())) {
        std::fprintf(stderr, "offset out of range (0..%zu)\n", script->code.size() - 1);
        return 1;
    }
    const uint8_t before = script->code[static_cast<size_t>(offset)];
    script->code[static_cast<size_t>(offset)] = static_cast<uint8_t>(value & 0xFF);
    if (!saveScriptToRom(rom, outPath, *script, error)) {
        std::fprintf(stderr, "save failed: %s\n", error.c_str());
        return 1;
    }
    Rom check;
    if (!check.load(outPath, error)) {
        std::fprintf(stderr, "reload failed\n");
        return 1;
    }
    ScriptInfo info2 = locateScriptTable(check);
    ScriptDatabase db2;
    db2.load(check, info2);
    const Script* back = db2.at(scriptIndex);
    const bool ok = back && back->ok && offset < static_cast<int>(back->code.size()) &&
                    back->code[static_cast<size_t>(offset)] == static_cast<uint8_t>(value & 0xFF);
    std::printf("script %d code[%d]: 0x%02X -> 0x%02X (%s)\n", scriptIndex, offset, before,
                value & 0xFF, ok ? "verified" : "verify failed");
    return ok ? 0 : 1;
}

int commandSetFacing(const std::string& romPath, int scriptIndex, int facing,
                       const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    ScriptInfo info = locateScriptTable(rom);
    ScriptDatabase db;
    db.load(rom, info);
    Script* script = db.mutableAt(scriptIndex);
    if (!script || !script->ok) {
        std::fprintf(stderr, "script %d not found\n", scriptIndex);
        return 1;
    }
    // the direction gate is `push8 <facing>; call 0x006` plus a comparison
    bool patched = false;
    for (size_t i = 0; i + 1 < script->code.size(); ++i) {
        if (script->code[i] != 0x23) continue;  // push8
        if (i + 6 >= script->code.size()) break;
        if (script->code[i + 2] != 0x21) continue;  // call
        const uint32_t funcId = script->code[i + 3] | (script->code[i + 4] << 8) |
                                (static_cast<uint32_t>(script->code[i + 5]) << 16) |
                                (static_cast<uint32_t>(script->code[i + 6]) << 24);
        if (funcId != 0x006) continue;
        std::printf("found facing gate: push8 %u -> call 0x006 at code offset %zu\n",
                    script->code[i + 1], i);
        script->code[i + 1] = static_cast<uint8_t>(facing);
        patched = true;
        break;
    }
    if (!patched) {
        std::fprintf(stderr, "no facing gate found in script %d\n", scriptIndex);
        return 1;
    }
    if (!saveScriptToRom(rom, outPath, *script, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    Rom check;
    if (!check.load(outPath, error)) {
        std::fprintf(stderr, "reload failed\n");
        return 1;
    }
    ScriptInfo info2 = locateScriptTable(check);
    ScriptDatabase db2;
    db2.load(check, info2);
    const Script* back = db2.at(scriptIndex);
    const bool okNow = back && back->ok && back->code.size() > 2 && back->code[1] == facing;
    std::printf("script %d facing -> %d (%s)\n", scriptIndex, facing,
                okNow ? "verified" : "verify failed");
    return okNow ? 0 : 1;
}

int commandTerrainSet(const std::string& romPath, int mapId, int index, uint32_t raw,
                         const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    if (!maps.found || mapId < 0 || mapId >= static_cast<int>(maps.entries.size())) {
        std::fprintf(stderr, "map id out of range\n");
        return 1;
    }
    const MapEntry& entry = maps.entries[static_cast<size_t>(mapId)];
    if (entry.terrainData == 0 || !rom.rangeOk(entry.terrainData + static_cast<uint32_t>(index) * 4, 4)) {
        std::fprintf(stderr, "terrain entry outside ROM\n");
        return 1;
    }
    const size_t at = entry.terrainData - kRomBase + static_cast<size_t>(index) * 4;
    const uint32_t before = rom.u32(at);
    uint8_t* bytes = rom.mutableData();
    for (int i = 0; i < 4; ++i) bytes[at + static_cast<size_t>(i)] = static_cast<uint8_t>((raw >> (8 * i)) & 0xFF);
    if (!rom.save(outPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    Rom check;
    if (!check.load(outPath, error)) {
        std::fprintf(stderr, "reload failed\n");
        return 1;
    }
    MapTable maps2 = locateMapTable(check);
    const uint32_t after = check.u32(maps2.entries[static_cast<size_t>(mapId)].terrainData - kRomBase +
                                     static_cast<size_t>(index) * 4);
    std::printf("map %d terrain index %d: 0x%08X -> 0x%08X\n", mapId, index, before, after);
    if (after != raw) {
        std::fprintf(stderr, "verification failed\n");
        return 1;
    }
    std::printf("verified\n");
    return 0;
}

int commandAddExit(const std::string& romPath, int mapId, int index, uint32_t exitId, int x0, int y0,
                   int x1, int y1, const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    if (!maps.found || mapId < 0 || mapId >= static_cast<int>(maps.entries.size())) {
        std::fprintf(stderr, "map id out of range\n");
        return 1;
    }
    const MapEntry& entry = maps.entries[static_cast<size_t>(mapId)];
    if (entry.terrainData == 0 || entry.terrainMap == 0) {
        std::fprintf(stderr, "map %d has no terrain data\n", mapId);
        return 1;
    }
    if (index < 0 || index > 255) {
        std::fprintf(stderr, "terrain index out of range\n");
        return 1;
    }
    if (!rom.rangeOk(entry.terrainData + static_cast<uint32_t>(index) * 4, 4)) {
        std::fprintf(stderr, "terrain entry outside ROM\n");
        return 1;
    }
    // what the index is used for right now
    const size_t dataOffset = entry.terrainData - kRomBase;
    const uint32_t before = rom.u32(dataOffset + static_cast<size_t>(index) * 4);
    uint8_t* bytes = rom.mutableData();
    const uint32_t after = exitId & 0xFFFFu;  // eventId cleared
    for (int i = 0; i < 4; ++i) {
        bytes[dataOffset + static_cast<size_t>(index) * 4 + static_cast<size_t>(i)] =
            static_cast<uint8_t>((after >> (8 * i)) & 0xFF);
    }

    const int loX = std::min(x0, x1);
    const int hiX = std::max(x0, x1);
    const int loY = std::min(y0, y1);
    const int hiY = std::max(y0, y1);
    int painted = 0;
    const size_t mapOffset = entry.terrainMap - kRomBase;
    for (int y = loY; y <= hiY; ++y) {
        for (int x = loX; x <= hiX; ++x) {
            if (x < 0 || y < 0 || x >= entry.width || y >= entry.height) continue;
            bytes[mapOffset + static_cast<size_t>(y) * entry.width + x] = static_cast<uint8_t>(index);
            ++painted;
        }
    }
    if (!rom.save(outPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }

    Rom check;
    if (!check.load(outPath, error)) {
        std::fprintf(stderr, "reload failed: %s\n", error.c_str());
        return 1;
    }
    MapTable maps2 = locateMapTable(check);
    const MapEntry& entry2 = maps2.entries[static_cast<size_t>(mapId)];
    const uint32_t verifyData =
        check.u32(entry2.terrainData - kRomBase + static_cast<size_t>(index) * 4);
    int verifyCells = 0;
    for (int y = loY; y <= hiY; ++y) {
        for (int x = loX; x <= hiX; ++x) {
            if (x < 0 || y < 0 || x >= entry2.width || y >= entry2.height) continue;
            if (check.u8(entry2.terrainMap - kRomBase + static_cast<size_t>(y) * entry2.width + x) ==
                index) {
                ++verifyCells;
            }
        }
    }
    std::printf("map %d terrain index %d: 0x%08X -> 0x%08X (exit 0x%04X, script %u)\n", mapId,
                index, before, verifyData, exitId, exitId / 4);
    std::printf("painted %d cells (%d,%d)-(%d,%d), verified %d\n", painted, loX, loY, hiX, hiY,
                verifyCells);
    if (verifyData != after || verifyCells != painted) {
        std::fprintf(stderr, "verification failed\n");
        return 1;
    }
    std::printf("verified\n");
    return 0;
}

int commandPieceTilesetScan(const std::string& romPath, int pieceIndex) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    PieceTable pieces = locatePieces(rom, maps);
    if (!pieces.found || pieceIndex < 0 || pieceIndex >= static_cast<int>(pieces.entries.size())) {
        std::fprintf(stderr, "piece out of range\n");
        return 1;
    }
    const MapPiece& piece = pieces.entries[static_cast<size_t>(pieceIndex)];
    const std::vector<uint16_t> cells = readPieceBlock(rom, piece, 0).empty()
                                            ? readPieceBlock(rom, piece, 1)
                                            : readPieceBlock(rom, piece, 0);
    std::printf("piece #%d %ux%u, %zu cells\n", pieceIndex, piece.width,
                piece.height, cells.size());
    for (size_t m = 0; m < maps.entries.size(); ++m) {
        MapBlocks blocks = decompressMap(rom, maps.entries[m]);
        if (!blocks.has(0)) continue;
        const std::vector<uint8_t>& tiles = blocks.block[0];
        int blank = 0;
        int counted = 0;
        for (uint16_t v : cells) {
            const uint32_t index = v & 0x3FF;
            const size_t base = static_cast<size_t>(index) * 32;
            if (base + 32 > tiles.size()) { ++blank; ++counted; continue; }
            bool allZero = true;
            for (int k = 0; k < 32; ++k) {
                if (tiles[base + k] != 0) { allZero = false; break; }
            }
            if (allZero) ++blank;
            ++counted;
        }
        if (counted == 0) continue;
        const double ratio = static_cast<double>(blank) / counted;
        if (ratio < 0.35) {
            std::printf("  map %2zu blank %3d/%3d (%.0f%%)\n", m, blank, counted, ratio * 100);
        }
    }
    return 0;
}

int commandCompose(const std::string& romPath, const std::string& listPath, const std::string& outPath,
                   int scale) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    PieceTable pieces = locatePieces(rom, maps);
    if (!pieces.found) {
        std::fprintf(stderr, "%s\n", pieces.error.c_str());
        return 1;
    }
    MapBlocks tiles = decompressMap(rom, maps.entries[0]);
    GlobalBank bank;
    const std::string palettePath = findPaletteNear(romPath);
    if (!palettePath.empty()) loadMgbaPalette(palettePath, bank, error);

    std::ifstream list(listPath);
    if (!list) {
        std::fprintf(stderr, "cannot open placement list\n");
        return 1;
    }
    struct Placement {
        int piece = 0;
        int x = 0;
        int y = 0;
    };
    std::vector<Placement> placements;
    std::string line;
    int maxX = 0;
    int maxY = 0;
    while (std::getline(list, line)) {
        if (line.empty() || line[0] == '#') continue;
        Placement placement;
        if (std::sscanf(line.c_str(), "%d %d %d", &placement.piece, &placement.x, &placement.y) != 3) {
            continue;
        }
        if (placement.piece < 0 || placement.piece >= static_cast<int>(pieces.entries.size())) continue;
        const MapPiece& piece = pieces.entries[static_cast<size_t>(placement.piece)];
        placements.push_back(placement);
        maxX = std::max(maxX, (placement.x + piece.width) * 8);
        maxY = std::max(maxY, (placement.y + static_cast<int>(piece.totalRows())) * 8);
    }
    if (placements.empty()) {
        std::fprintf(stderr, "no placements\n");
        return 1;
    }

    MapImage canvas;
    canvas.width = maxX;
    canvas.height = maxY;
    canvas.rgba.assign(static_cast<size_t>(maxX) * maxY * 4, 0);
    for (size_t i = 0; i < canvas.rgba.size(); i += 4) {
        canvas.rgba[i + 3] = 255;
        canvas.rgba[i + 0] = 24;
        canvas.rgba[i + 1] = 26;
        canvas.rgba[i + 2] = 30;
    }
    int drawn = 0;
    for (const Placement& placement : placements) {
        const MapPiece& piece = pieces.entries[static_cast<size_t>(placement.piece)];
        if (piece.blocks.empty()) { std::printf("      (mask only, nothing to draw)"); std::printf("\n"); continue; }
        MapImage image;
        if (!renderPiece(rom, piece, tiles, bank, image, error)) continue;
        const int ox = placement.x * 8;
        const int oy = placement.y * 8;
        for (int y = 0; y < image.height; ++y) {
            const int ty = oy + y;
            if (ty < 0 || ty >= canvas.height) continue;
            for (int x = 0; x < image.width; ++x) {
                const int tx = ox + x;
                if (tx < 0 || tx >= canvas.width) continue;
                const uint8_t* src = image.rgba.data() + (static_cast<size_t>(y) * image.width + x) * 4;
                if (src[3] == 0) continue;
                uint8_t* dst = canvas.rgba.data() + (static_cast<size_t>(ty) * canvas.width + tx) * 4;
                dst[0] = src[0];
                dst[1] = src[1];
                dst[2] = src[2];
                dst[3] = 255;
            }
        }
        ++drawn;
    }
    if (scale > 1) {
        MapImage scaled;
        scaled.width = canvas.width * scale;
        scaled.height = canvas.height * scale;
        scaled.rgba.assign(static_cast<size_t>(scaled.width) * scaled.height * 4, 0);
        for (int y = 0; y < scaled.height; ++y) {
            for (int x = 0; x < scaled.width; ++x) {
                const uint8_t* src = canvas.rgba.data() +
                                     (static_cast<size_t>(y / scale) * canvas.width + x / scale) * 4;
                std::memcpy(scaled.rgba.data() + (static_cast<size_t>(y) * scaled.width + x) * 4, src, 4);
            }
        }
        canvas = std::move(scaled);
    }
    if (!writePng(outPath, canvas.rgba.data(), canvas.width, canvas.height, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    std::printf("composed %d/%zu placements -> %s (%dx%d)\n", drawn, placements.size(), outPath.c_str(),
                canvas.width, canvas.height);
    return 0;
}

int commandPieceEdit(const std::string& romPath, int pieceIndex, int block, int x, int y,
                     uint16_t value, const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    PieceTable pieces = locatePieces(rom, maps);
    if (!pieces.found) {
        std::fprintf(stderr, "%s\n", pieces.error.c_str());
        return 1;
    }
    if (pieceIndex < 0 || pieceIndex >= static_cast<int>(pieces.entries.size())) {
        std::fprintf(stderr, "piece index out of range (0..%zu)\n", pieces.entries.size() - 1);
        return 1;
    }
    const MapPiece& piece = pieces.entries[static_cast<size_t>(pieceIndex)];
    const std::vector<uint16_t> before = readPieceBlock(rom, piece, block);
    if (before.empty()) {
        std::fprintf(stderr, "piece %d has no block %d\n", pieceIndex, block);
        return 1;
    }
    const size_t at = static_cast<size_t>(y) * piece.width + x;
    if (at >= before.size() || !writePieceCell(rom, piece, block, x, y, value)) {
        std::fprintf(stderr, "cell out of range\n");
        return 1;
    }
    if (!rom.save(outPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    Rom check;
    if (!check.load(outPath, error)) {
        std::fprintf(stderr, "reload failed: %s\n", error.c_str());
        return 1;
    }
    MapTable maps2 = locateMapTable(check);
    PieceTable pieces2 = locatePieces(check, maps2);
    if (!pieces2.found || pieceIndex >= static_cast<int>(pieces2.entries.size())) {
        std::fprintf(stderr, "reload: piece table lost\n");
        return 1;
    }
    const std::vector<uint16_t> after =
        readPieceBlock(check, pieces2.entries[static_cast<size_t>(pieceIndex)], block);
    if (at >= after.size()) {
        std::fprintf(stderr, "reload: cell missing\n");
        return 1;
    }
    std::printf("piece %d block %d cell (%d,%d): 0x%04X -> 0x%04X\n", pieceIndex, block, x, y,
                before[at], after[at]);
    if (after[at] != value) {
        std::fprintf(stderr, "verification failed\n");
        return 1;
    }
    std::printf("verified\n");
    return 0;
}

int commandPieceMask(const std::string& romPath, const std::string& outPath, int start, int count) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    PieceTable pieces = locatePieces(rom, maps);
    if (!pieces.found) {
        std::fprintf(stderr, "%s\n", pieces.error.c_str());
        return 1;
    }
    const int scale = 4;  // pixels per cell

    struct Tile {
        int w = 0;
        int h = 0;
        std::vector<uint8_t> rgba;
    };
    std::vector<Tile> tiles;
    const int last = std::min(start + count, static_cast<int>(pieces.entries.size()));
    for (int i = start; i < last; ++i) {
        const MapPiece& piece = pieces.entries[static_cast<size_t>(i)];
        for (int mask = 0; mask < 2; ++mask) {
            const uint32_t address = piece.mask[mask];
            if (address == 0) continue;
            if (!rom.rangeOk(address, static_cast<size_t>(piece.width) * piece.height)) continue;
            Tile tile;
            tile.w = piece.width * scale;
            tile.h = piece.height * scale;
            tile.rgba.assign(static_cast<size_t>(tile.w) * tile.h * 4, 0);
            for (int y = 0; y < piece.height; ++y) {
                for (int x = 0; x < piece.width; ++x) {
                    const uint8_t value = rom.u8at(address + static_cast<uint32_t>(y * piece.width + x));
                    uint8_t r = 40, g = 44, b = 48;      // 0: dark
                    if (value == 1) { r = 90; g = 200; b = 90; }       // green
                    else if (value == 2) { r = 90; g = 150; b = 240; }  // blue
                    else if (value == 3) { r = 230; g = 90; b = 90; }   // red
                    else if (value != 0) { r = 240; g = 220; b = 90; }  // other: yellow
                    for (int sy = 0; sy < scale; ++sy) {
                        for (int sx = 0; sx < scale; ++sx) {
                            uint8_t* pixel = tile.rgba.data() +
                                             (static_cast<size_t>(y * scale + sy) * tile.w +
                                              x * scale + sx) * 4;
                            pixel[0] = r;
                            pixel[1] = g;
                            pixel[2] = b;
                            pixel[3] = 255;
                        }
                    }
                }
            }
            tiles.push_back(std::move(tile));
        }
    }
    if (tiles.empty()) {
        std::fprintf(stderr, "no masks in that range\n");
        return 1;
    }
    const int pad = 8;
    int sheetWidth = 0;
    int sheetHeight = pad;
    int rowWidth = 0;
    int rowHeight = 0;
    std::vector<std::pair<int, int>> where;
    for (const Tile& tile : tiles) {
        if (rowWidth + tile.w + pad > 1400) {
            sheetWidth = std::max(sheetWidth, rowWidth);
            sheetHeight += rowHeight + pad;
            rowWidth = 0;
            rowHeight = 0;
        }
        where.emplace_back(rowWidth + pad, sheetHeight);
        rowWidth += tile.w + pad;
        rowHeight = std::max(rowHeight, tile.h);
    }
    sheetWidth = std::max(sheetWidth, rowWidth) + pad;
    sheetHeight += rowHeight + pad;

    MapImage sheet;
    sheet.width = sheetWidth;
    sheet.height = sheetHeight;
    sheet.rgba.assign(static_cast<size_t>(sheetWidth) * sheetHeight * 4, 0);
    for (size_t i = 0; i < sheet.rgba.size(); i += 4) {
        sheet.rgba[i + 0] = 24;
        sheet.rgba[i + 1] = 26;
        sheet.rgba[i + 2] = 30;
        sheet.rgba[i + 3] = 255;
    }
    for (size_t i = 0; i < tiles.size(); ++i) {
        const Tile& tile = tiles[i];
        for (int y = 0; y < tile.h; ++y) {
            for (int x = 0; x < tile.w; ++x) {
                const uint8_t* src = tile.rgba.data() + (static_cast<size_t>(y) * tile.w + x) * 4;
                uint8_t* dst = sheet.rgba.data() +
                               (static_cast<size_t>(where[i].second + y) * sheetWidth +
                                where[i].first + x) * 4;
                dst[0] = src[0];
                dst[1] = src[1];
                dst[2] = src[2];
                dst[3] = 255;
            }
        }
    }
    if (!writePng(outPath, sheet.rgba.data(), sheet.width, sheet.height, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    std::printf("masks %d..%d -> %s (%dx%d): grey=0 green=1 blue=2 red=3 yellow=other\n", start,
                last - 1, outPath.c_str(), sheet.width, sheet.height);
    return 0;
}

int commandPieces(const std::string& romPath, const std::string& outPath, int concatStart = 0,
                  int concatCount = 0, bool usePalette2 = false, int paletteId = -1,
                  int forceIndex = -1, int forceWidth = 0, int forceHeight = 0) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    MapTable maps = locateMapTable(rom);
    PieceTable pieces = locatePieces(rom, maps);
    if (!pieces.found) {
        std::fprintf(stderr, "%s\n", pieces.error.c_str());
        return 1;
    }
    const int tilesetId = (paletteId >= 0 && paletteId < static_cast<int>(maps.entries.size()))
                              ? paletteId
                              : 0;
    MapBlocks tiles = decompressMap(rom, maps.entries[static_cast<size_t>(tilesetId)]);
    if (usePalette2 && tiles.has(2)) tiles.block[1] = tiles.block[2];
    if (forceIndex >= 0 && forceIndex < static_cast<int>(pieces.entries.size()) && forceWidth > 0 &&
        forceHeight > 0) {
        pieces.entries[static_cast<size_t>(forceIndex)].width = static_cast<uint16_t>(forceWidth);
        pieces.entries[static_cast<size_t>(forceIndex)].height = static_cast<uint16_t>(forceHeight);
    }
    GlobalBank bank;
    std::string paletter = findPaletteNear(romPath);
    if (!paletter.empty()) loadMgbaPalette(paletter, bank, error);
    std::printf("pieces: %zu entries at 0x%08X\n", pieces.entries.size(), pieces.base);
    std::vector<MapImage> images;
    for (size_t i = 0; i < pieces.entries.size(); ++i) {
        const MapPiece& piece = pieces.entries[i];
        std::printf("  #%2zu %2ux%-2u tiles, %zu block(s) -> %3ux%3zu px, masks %08X %08X\n", i,
                    piece.width, piece.height, piece.blocks.size(), piece.width * 8,
                    piece.totalRows() * 8, piece.mask[0], piece.mask[1]);
        if (piece.blocks.empty()) {
            std::printf("      (mask only, nothing to draw)\n");
            continue;
        }
        MapImage image;
        if (!renderPiece(rom, piece, tiles, bank, image, error)) {
            std::fprintf(stderr, "piece %zu: %s\n", i, error.c_str());
            return 1;
        }
        images.push_back(std::move(image));
    }
    if (outPath.empty()) return 0;
    if (concatCount > 0) {
        std::vector<MapImage> run;
        int totalWidth = 0;
        int maxHeight = 0;
        for (int i = concatStart; i < concatStart + concatCount &&
                                 i < static_cast<int>(pieces.entries.size()); ++i) {
            MapImage image;
            if (!renderPiece(rom, pieces.entries[static_cast<size_t>(i)], tiles, bank, image, error))
                continue;
            totalWidth += image.width;
            maxHeight = std::max(maxHeight, image.height);
            run.push_back(std::move(image));
        }
        if (run.empty() || totalWidth == 0) {
            std::fprintf(stderr, "nothing to concatenate\n");
            return 1;
        }
        MapImage joined;
        joined.width = totalWidth;
        joined.height = maxHeight;
        joined.rgba.assign(static_cast<size_t>(totalWidth) * maxHeight * 4, 0);
        int x = 0;
        for (const MapImage& image : run) {
            // slices are bottom-aligned: the ground line is common, shorter
            // variants simply start one row lower
            const int offsetY = maxHeight - image.height;
            for (int y = 0; y < image.height; ++y) {
                std::memcpy(joined.rgba.data() + (static_cast<size_t>(offsetY + y) * totalWidth + x) * 4,
                            image.rgba.data() + static_cast<size_t>(y) * image.width * 4,
                            static_cast<size_t>(image.width) * 4);
            }
            x += image.width;
        }
        if (!writePng(outPath, joined.rgba.data(), joined.width, joined.height, error)) {
            std::fprintf(stderr, "%s\n", error.c_str());
            return 1;
        }
        std::printf("concat %d..%d -> %s (%dx%d)\n", concatStart, concatStart + concatCount - 1,
                    outPath.c_str(), joined.width, joined.height);
        return 0;
    }
    // contact sheet: pieces laid out in rows, separated by 8px of dark grey
    const int pad = 8;
    int sheetWidth = 0;
    int sheetHeight = pad;
    int rowWidth = 0;
    int rowHeight = 0;
    std::vector<std::pair<int, int>> placements;
    for (const MapImage& image : images) {
        if (rowWidth + image.width + pad > 1600) {
            sheetWidth = std::max(sheetWidth, rowWidth);
            sheetHeight += rowHeight + pad;
            rowWidth = 0;
            rowHeight = 0;
        }
        placements.emplace_back(rowWidth + pad, sheetHeight);
        rowWidth += image.width + pad;
        rowHeight = std::max(rowHeight, image.height);
    }
    sheetWidth = std::max(sheetWidth, rowWidth) + pad;
    sheetHeight += rowHeight + pad;
    MapImage sheet;
    sheet.width = sheetWidth;
    sheet.height = sheetHeight;
    sheet.rgba.assign(static_cast<size_t>(sheetWidth) * sheetHeight * 4, 0);
    for (size_t i = 0; i < sheet.rgba.size(); i += 4) {
        sheet.rgba[i + 0] = 32;
        sheet.rgba[i + 1] = 34;
        sheet.rgba[i + 2] = 38;
        sheet.rgba[i + 3] = 255;
    }
    for (size_t i = 0; i < images.size(); ++i) {
        const MapImage& image = images[i];
        const int ox = placements[i].first;
        const int oy = placements[i].second;
        for (int y = 0; y < image.height; ++y) {
            for (int x = 0; x < image.width; ++x) {
                const uint8_t* src = image.rgba.data() + (static_cast<size_t>(y) * image.width + x) * 4;
                if (src[3] == 0) continue;
                uint8_t* dst = sheet.rgba.data() +
                               (static_cast<size_t>(oy + y) * sheet.width + ox + x) * 4;
                std::memcpy(dst, src, 4);
            }
        }
    }
    if (!writePng(outPath, sheet.rgba.data(), sheet.width, sheet.height, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    std::printf("sheet -> %s (%dx%d)\n", outPath.c_str(), sheet.width, sheet.height);
    return 0;
}
int commandMapCellEdit(const std::string& romPath, int mapId, int layer, int x, int y,
                       uint16_t value, const std::string& outPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    MapTable table = locateMapTable(rom);
    if (!table.found) {
        std::fprintf(stderr, "map table not found\n");
        return 1;
    }
    if (mapId < 0 || mapId >= static_cast<int>(table.entries.size())) {
        std::fprintf(stderr, "map id out of range\n");
        return 1;
    }
    const MapEntry& entry = table.entries[static_cast<size_t>(mapId)];
    MapBlocks blocks = decompressMap(rom, entry);
    const int blockIndex = 2 + layer;
    if (!blocks.has(blockIndex)) {
        std::fprintf(stderr, "layer %d is missing on map %d\n", layer, mapId);
        return 1;
    }
    const uint16_t before = static_cast<uint16_t>(
        blocks.block[blockIndex][(static_cast<size_t>(y) * entry.width + x) * 2] |
        (blocks.block[blockIndex][(static_cast<size_t>(y) * entry.width + x) * 2 + 1] << 8));
    if (!writeMapCell(blocks, entry, layer, x, y, value)) {
        std::fprintf(stderr, "cell out of range\n");
        return 1;
    }
    uint32_t address = 0;
    if (!saveMapBlock(rom, table, static_cast<size_t>(mapId), blockIndex, blocks.block[blockIndex],
                      address, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    if (!rom.save(outPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    // verify by re-reading the saved file
    Rom check;
    if (!check.load(outPath, error)) {
        std::fprintf(stderr, "reload failed: %s\n", error.c_str());
        return 1;
    }
    MapTable table2 = locateMapTable(check);
    if (!table2.found || mapId >= static_cast<int>(table2.entries.size())) {
        std::fprintf(stderr, "reload: map table lost\n");
        return 1;
    }
    MapBlocks blocks2 = decompressMap(check, table2.entries[static_cast<size_t>(mapId)]);
    if (!blocks2.has(blockIndex)) {
        std::fprintf(stderr, "reload: layer missing\n");
        return 1;
    }
    const uint16_t after = static_cast<uint16_t>(
        blocks2.block[blockIndex][(static_cast<size_t>(y) * entry.width + x) * 2] |
        (blocks2.block[blockIndex][(static_cast<size_t>(y) * entry.width + x) * 2 + 1] << 8));
    std::printf("map %d layer %d cell (%d,%d): 0x%04X -> 0x%04X, block at 0x%08X\n", mapId, layer,
                x, y, before, after, address);
    if (after != value) {
        std::fprintf(stderr, "verification failed: expected 0x%04X, got 0x%04X\n", value, after);
        return 1;
    }
    std::printf("verified\n");
    return 0;
}
int commandMapPackTest(const std::string& romPath) {
    Rom rom;
    std::string error;
    if (!rom.load(romPath, error)) {
        std::fprintf(stderr, "%s\n", error.c_str());
        return 1;
    }
    MapTable table = locateMapTable(rom);
    if (!table.found) {
        std::fprintf(stderr, "map table not found\n");
        return 1;
    }
    int checked = 0;
    int failed = 0;
    size_t originalBytes = 0;
    size_t packedBytes = 0;
    for (size_t id = 0; id < table.entries.size(); ++id) {
        MapBlocks blocks = decompressMap(rom, table.entries[id]);
        for (int b = 0; b < 6; ++b) {
            if (!blocks.has(b)) continue;
            popuri::Result packed = popuri::pack(blocks.block[b]);
            ++checked;
            if (!packed.ok) {
                ++failed;
                std::printf("FAIL map %zu block %d\n", id, b);
                std::printf("     %s\n", packed.error.c_str());
                continue;
            }
            originalBytes += blocks.block[b].size();
            packedBytes += packed.data.size();
        }
    }
    std::printf("map pack test: %d blocks, %d failed, payload %.1f MB -> %.1f MB (%.2fx)\n", checked,
                failed, originalBytes / 1048576.0, packedBytes / 1048576.0,
                originalBytes ? static_cast<double>(packedBytes) / originalBytes : 0.0);
    return failed == 0 ? 0 : 1;
}
int runCli(int argc, char** argv) {
    std::vector<std::string> args(argv + 1, argv + argc);
    if (args.empty()) return 0;
    const std::string& command = args[0];
    if (command == "--help" || command == "-h") {
        usage();
        return 0;
    }
    auto value = [&](const std::string& name) -> std::string {
        for (size_t i = 1; i + 1 < args.size(); ++i) {
            if (args[i] == name) return args[i + 1];
        }
        return {};
    };
    auto hasFlag = [&](const std::string& name) {
        for (const std::string& arg : args) {
            if (arg == name) return true;
        }
        return false;
    };
    if (command == "--locate" && args.size() >= 2) return commandLocate(args[1]);
    if (command == "--selftest" && args.size() >= 2) return commandSelftest(args[1]);
    if (command == "--dump" && args.size() >= 3) return commandDump(args[1], args[2]);
    if (command == "--png" && args.size() >= 3) {
        int mapId = 0;
        std::string idText = value("--id");
        if (!idText.empty()) mapId = std::atoi(idText.c_str());
        return commandPng(args[1], args[2], mapId, hasFlag("--events"), hasFlag("--walk"),
                          value("--pal"));
    }
    if (command == "--events-summary" && args.size() >= 3)
        return commandEvents(args[1], args[2], "summary");
    if (command == "--events-dump" && args.size() >= 3)
        return commandEvents(args[1], args[2], "dump");
    if (command == "--events-json" && args.size() >= 3)
        return commandEvents(args[1], args[2], "json");
    if (command == "--locs" && args.size() >= 2) return commandLocs(args[1]);
    if (command == "--sprites" && args.size() >= 2)
        return commandSprites(args[1], args.size() >= 3 ? args[2] : std::string());
    if (command == "--actors" && args.size() >= 2) return commandActors(args[1]);
    if (command == "--actors-csv" && args.size() >= 3)
        return commandActorsCsv(args[1], args[2]);
    if (command == "--size-check" && args.size() >= 2) return commandSizeCheck(args[1]);
    if (command == "--map-cell-edit" && args.size() >= 8)
        return commandMapCellEdit(args[1], std::atoi(args[2].c_str()), std::atoi(args[3].c_str()),
                                  std::atoi(args[4].c_str()), std::atoi(args[5].c_str()),
                                  static_cast<uint16_t>(std::strtoul(args[6].c_str(), nullptr, 0)),
                                  args[7]);
    if (command == "--decode-bytes" && args.size() >= 4)
        return commandDecodeBytes(args[1],
                                  static_cast<uint32_t>(std::strtoul(args[2].c_str(), nullptr, 0)),
                                  std::atoi(args[3].c_str()));
    if (command == "--coverage" && args.size() >= 2) return commandCoverage(args[1]);
    if (command == "--block-dump" && args.size() >= 4) {
        Rom rom;
        std::string error;
        if (!rom.load(args[1], error)) return 1;
        const uint32_t address = static_cast<uint32_t>(std::strtoul(args[2].c_str(), nullptr, 0));
        popuri::Result block = popuri::unpack(rom.data(), rom.size(), address - kRomBase);
        if (!block.ok) {
            std::fprintf(stderr, "not a compressed block\n");
            return 1;
        }
        std::ofstream out(args[3], std::ios::binary);
        out.write(reinterpret_cast<const char*>(block.data.data()),
                  static_cast<std::streamsize>(block.data.size()));
        std::printf("0x%08X -> %s (%zu bytes)\n", address, args[3].c_str(), block.data.size());
        return 0;
    }
    if (command == "--sample-wav" && args.size() >= 4)
        return commandSampleWav(args[1], std::atoi(args[2].c_str()), args[3],
                                args.size() >= 5 ? std::atoi(args[4].c_str()) : 13379);
    if (command == "--samples" && args.size() >= 2)
        return commandSamples(args[1], args.size() >= 3
                                        ? static_cast<int>(std::strtoul(args[2].c_str(), nullptr, 0))
                                        : 0x0813AEA4);
    if (command == "--tileset" && args.size() >= 3)
        return commandTileset(args[1], args[2], args.size() >= 4 ? args[3] : "tileset.png",
                              args.size() >= 5 ? std::atoi(args[4].c_str()) : 0,
                              args.size() >= 6 ? std::atoi(args[5].c_str()) : 16,
                              args.size() >= 7 ? std::atoi(args[6].c_str()) : 8);
    if (command == "--tile-pool" && args.size() >= 3)
        return commandTilePool(args[1], args[2], args.size() >= 4 ? std::atoi(args[3].c_str()) : 6);
    if (command == "--map-gc" && args.size() >= 2) {
        const bool applyFlag = hasFlag("--apply");
        int payload = 22528;
        std::string payloadText = value("--size");
        if (!payloadText.empty()) payload = std::atoi(payloadText.c_str());
        return commandMapGc(args[1], payload, applyFlag);
    }
    if (command == "--patch-code" && args.size() >= 6)
        return commandPatchCode(args[1], std::atoi(args[2].c_str()), std::atoi(args[3].c_str()),
                                static_cast<int>(std::strtol(args[4].c_str(), nullptr, 0)), args[5]);
    if (command == "--set-script-facing" && args.size() >= 5)
        return commandSetFacing(args[1], std::atoi(args[2].c_str()), std::atoi(args[3].c_str()),
                                args[4]);
    if (command == "--terrain-set" && args.size() >= 6)
        return commandTerrainSet(args[1], std::atoi(args[2].c_str()), std::atoi(args[3].c_str()),
                                 static_cast<uint32_t>(std::strtoul(args[4].c_str(), nullptr, 0)),
                                 args[5]);
    if (command == "--add-exit" && args.size() >= 10)
        return commandAddExit(args[1], std::atoi(args[2].c_str()), std::atoi(args[3].c_str()),
                              static_cast<uint32_t>(std::strtoul(args[4].c_str(), nullptr, 0)),
                              std::atoi(args[5].c_str()), std::atoi(args[6].c_str()),
                              std::atoi(args[7].c_str()), std::atoi(args[8].c_str()), args[9]);
    if (command == "--ptr-tileset-scan" && args.size() >= 5)
        return commandPtrTilesetScan(args[1], std::strtoul(args[2].c_str(), nullptr, 0),
                                     std::atoi(args[3].c_str()), std::atoi(args[4].c_str()));
    if (command == "--piece-tileset-scan" && args.size() >= 3)
        return commandPieceTilesetScan(args[1], std::atoi(args[2].c_str()));
    if (command == "--compose" && args.size() >= 4)
        return commandCompose(args[1], args[2], args[3],
                              args.size() >= 5 ? std::atoi(args[4].c_str()) : 1);
    if (command == "--piece-edit" && args.size() >= 8)
        return commandPieceEdit(args[1], std::atoi(args[2].c_str()), std::atoi(args[3].c_str()),
                                std::atoi(args[4].c_str()), std::atoi(args[5].c_str()),
                                static_cast<uint16_t>(std::strtoul(args[6].c_str(), nullptr, 0)),
                                args[7]);
    if (command == "--piece-mask" && args.size() >= 3)
        return commandPieceMask(args[1], args[2], args.size() >= 4 ? std::atoi(args[3].c_str()) : 0,
                                args.size() >= 5 ? std::atoi(args[4].c_str()) : 1);
    if (command == "--pieces" && args.size() >= 2) {
        if (args.size() >= 7) setPieceLayoutMode(std::atoi(args[6].c_str()));
        const bool pal2 = std::find(args.begin(), args.end(), std::string("pal2")) != args.end();
        int paletteId = -1;
        for (size_t ai = 0; ai + 1 < args.size(); ++ai) {
            if (args[ai] == "tileset") paletteId = std::atoi(args[ai + 1].c_str());
        }
        // experimental: force the shape of one piece (force <idx> <w> <h>)
        int forceIndex = -1;
        int forceWidth = 0;
        int forceHeight = 0;
        for (size_t ai = 0; ai + 3 < args.size(); ++ai) {
            if (args[ai] == "force") {
                forceIndex = std::atoi(args[ai + 1].c_str());
                forceWidth = std::atoi(args[ai + 2].c_str());
                forceHeight = std::atoi(args[ai + 3].c_str());
            }
        }
        return commandPieces(args[1], args.size() >= 3 ? args[2] : std::string(),
                             args.size() >= 5 && args[3] == "concat" ? std::atoi(args[4].c_str()) : 0,
                             args.size() >= 6 ? std::atoi(args[5].c_str()) : 0, pal2, paletteId,
                             forceIndex, forceWidth, forceHeight);
    }
    if (command == "--map-pack-test" && args.size() >= 2) return commandMapPackTest(args[1]);
    if (command == "--save-guard-test" && args.size() >= 3)
        return commandSaveGuardTest(args[1], std::atoi(args[2].c_str()));
    if (command == "--text-edit" && args.size() >= 6) {
        std::string text = args[4];
        if (!text.empty() && text[0] == '@') {  // read UTF-8 from a file
            std::vector<uint8_t> bytes;
            std::string error;
            if (!readFile(text.substr(1), bytes, error)) {
                std::fprintf(stderr, "read failed: %s", error.c_str());
                return 1;
            }
            text.assign(bytes.begin(), bytes.end());
        }
        return commandTextEdit(args[1], std::atoi(args[2].c_str()), std::atoi(args[3].c_str()), text,
                               args[5]);
    }
    if (command == "--command-edit" && args.size() >= 7)
        return commandEditTest(args[1], std::atoi(args[2].c_str()), std::atoi(args[3].c_str()),
                               std::atoi(args[4].c_str()),
                               static_cast<uint32_t>(std::strtoul(args[5].c_str(), nullptr, 0)),
                               args[6]);
    if (command == "--commands" && args.size() >= 3)
        return commandCommands(args[1], std::atoi(args[2].c_str()));
    if (command == "--switch" && args.size() >= 3)
        return commandSwitch(args[1], std::atoi(args[2].c_str()));
    if (command == "--schedules" && args.size() >= 3) return commandSchedules(args[1], args[2]);
    if (command == "--sprite-frame" && args.size() >= 4)
        return commandSpriteFrame(args[1], std::atoi(args[2].c_str()), std::atoi(args[3].c_str()));
    if (command == "--sprite-anim" && args.size() >= 4)
        return commandSpriteAnim(args[1], std::atoi(args[2].c_str()), std::atoi(args[3].c_str()));
    if (command == "--sprite-png" && args.size() >= 5)
        return commandSpritePng(args[1], std::atoi(args[2].c_str()), std::atoi(args[3].c_str()),
                                args[4]);
    if (command == "--warp-template" && args.size() >= 4) {
        int facing = args.size() >= 5 ? std::atoi(args[4].c_str()) : 1;
        return commandWarpTemplate(std::atoi(args[1].c_str()), std::atoi(args[2].c_str()),
                                   std::atoi(args[3].c_str()), facing);
    }
    if (command == "--readable-all" && args.size() >= 3)
        return commandReadableAll(args[1], args[2]);
    if (command == "--readable" && args.size() >= 3)
        return commandReadable(args[1], std::atoi(args[2].c_str()));
    if (command == "--exits" && args.size() >= 2)
        return commandExits(args[1], args.size() >= 3 ? args[2] : std::string());
    if (command == "--json" && args.size() >= 3) {
        int mapId = 0;
        std::string idText = value("--id");
        if (!idText.empty()) mapId = std::atoi(idText.c_str());
        return commandJson(args[1], args[2], mapId);
    }
    usage();
    return 2;
}
}  // namespace hm
