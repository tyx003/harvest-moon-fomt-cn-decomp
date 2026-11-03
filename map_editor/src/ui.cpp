#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <commdlg.h>

#include "ui.hpp"

#include <algorithm>
#include <cctype>
#include <cmath>
#include <cstdio>
#include <cstring>
#include <cwchar>
#include <set>
#include <utility>
#include <string>
#include <vector>

#include <GLFW/glfw3.h>
#define GLFW_EXPOSE_NATIVE_WIN32
#include <GLFW/glfw3native.h>
#include <GL/gl.h>

#include "imgui.h"
#include "imgui_impl_glfw.h"
#include "imgui_impl_opengl3.h"

#include "mapedit.hpp"
#include "pieces.hpp"
#include "maps.hpp"
#include "export.hpp"
#include "render.hpp"
#include "rom.hpp"
#include "script.hpp"
#include "exits.hpp"
#include "readable.hpp"
#include "eventedit.hpp"
#include "schedule.hpp"
#include "sprite.hpp"
#include "util.hpp"

#include <unordered_map>

#ifndef GL_CLAMP_TO_EDGE
#define GL_CLAMP_TO_EDGE 0x812F
#endif

namespace hm {
namespace {

GLFWwindow* g_window = nullptr;
std::string g_droppedPath;

void dropCallback(GLFWwindow*, int count, const char** paths) {
    if (count > 0 && paths[0]) g_droppedPath = paths[0];
}

std::string wideToUtf8(const wchar_t* wide) {
    if (!wide) return {};
    int length = WideCharToMultiByte(CP_UTF8, 0, wide, -1, nullptr, 0, nullptr, nullptr);
    if (length <= 1) return {};
    std::string out(static_cast<size_t>(length - 1), '\0');
    WideCharToMultiByte(CP_UTF8, 0, wide, -1, out.data(), length, nullptr, nullptr);
    return out;
}

std::wstring utf8ToWide(const std::string& text) {
    if (text.empty()) return {};
    int length = MultiByteToWideChar(CP_UTF8, 0, text.c_str(), -1, nullptr, 0);
    if (length <= 1) return {};
    std::wstring out(static_cast<size_t>(length - 1), L'\0');
    MultiByteToWideChar(CP_UTF8, 0, text.c_str(), -1, out.data(), length);
    return out;
}

bool openFileDialog(wchar_t* buffer, DWORD capacity, const wchar_t* filter, const wchar_t* title) {
    OPENFILENAMEW ofn{};
    ofn.lStructSize = sizeof(ofn);
    ofn.hwndOwner = glfwGetWin32Window(g_window);
    ofn.lpstrFilter = filter;
    ofn.lpstrFile = buffer;
    ofn.nMaxFile = capacity;
    ofn.lpstrTitle = title;
    ofn.Flags = OFN_FILEMUSTEXIST | OFN_PATHMUSTEXIST | OFN_NOCHANGEDIR;
    return GetOpenFileNameW(&ofn) == TRUE;
}

bool saveFileDialog(wchar_t* buffer, DWORD capacity, const wchar_t* filter, const wchar_t* title,
                    const wchar_t* extension) {
    OPENFILENAMEW ofn{};
    ofn.lStructSize = sizeof(ofn);
    ofn.hwndOwner = glfwGetWin32Window(g_window);
    ofn.lpstrFilter = filter;
    ofn.lpstrFile = buffer;
    ofn.nMaxFile = capacity;
    ofn.lpstrTitle = title;
    ofn.lpstrDefExt = extension;
    ofn.Flags = OFN_OVERWRITEPROMPT | OFN_PATHMUSTEXIST | OFN_NOCHANGEDIR;
    return GetSaveFileNameW(&ofn) == TRUE;
}

std::string replaceExtension(const std::string& path, const std::string& extension) {
    size_t slash = path.find_last_of("/\\");
    size_t dot = path.find_last_of('.');
    if (dot == std::string::npos || (slash != std::string::npos && dot < slash)) return path + extension;
    return path.substr(0, dot) + extension;
}

std::string baseNameOf(const std::string& path) {
    size_t slash = path.find_last_of("/\\");
    std::string name = slash == std::string::npos ? path : path.substr(slash + 1);
    size_t dot = name.find_last_of('.');
    return dot == std::string::npos ? name : name.substr(0, dot);
}

std::string formatAddress(uint32_t address) {
    char buffer[32];
    std::snprintf(buffer, sizeof(buffer), "0x%08X", address);
    return buffer;
}

std::string formatHex(const uint8_t* data, size_t size, size_t limit = 24) {
    std::string out;
    char buffer[8];
    for (size_t i = 0; i < size && i < limit; ++i) {
        std::snprintf(buffer, sizeof(buffer), "%02X ", data[i]);
        out += buffer;
    }
    if (size > limit) out += "...";
    return out;
}

uint32_t readLe32(const uint8_t* data, size_t offset) {
    return static_cast<uint32_t>(data[offset]) | (static_cast<uint32_t>(data[offset + 1]) << 8) |
           (static_cast<uint32_t>(data[offset + 2]) << 16) |
           (static_cast<uint32_t>(data[offset + 3]) << 24);
}

// Tiny reader for the per-ROM side car config.
std::string readConfigString(const std::string& text, const std::string& key) {
    std::string needle = "\"" + key + "\"";
    size_t pos = text.find(needle);
    if (pos == std::string::npos) return {};
    pos = text.find(':', pos + needle.size());
    if (pos == std::string::npos) return {};
    ++pos;
    while (pos < text.size() && (text[pos] == ' ' || text[pos] == '\t')) ++pos;
    if (pos >= text.size() || text[pos] != '"') return {};
    ++pos;
    std::string out;
    while (pos < text.size() && text[pos] != '"') {
        if (text[pos] == '\\' && pos + 1 < text.size()) ++pos;
        out.push_back(text[pos++]);
    }
    return out;
}

uint32_t readConfigNumber(const std::string& text, const std::string& key) {
    std::string needle = "\"" + key + "\"";
    size_t pos = text.find(needle);
    if (pos == std::string::npos) return 0;
    pos = text.find(':', pos + needle.size());
    if (pos == std::string::npos) return 0;
    ++pos;
    while (pos < text.size() && (text[pos] == ' ' || text[pos] == '\t')) ++pos;
    uint64_t value = 0;
    bool digits = false;
    while (pos < text.size() && text[pos] >= '0' && text[pos] <= '9') {
        value = value * 10 + static_cast<uint64_t>(text[pos] - '0');
        ++pos;
        digits = true;
    }
    return digits ? static_cast<uint32_t>(value) : 0;
}

class App {
public:
    bool hasRom = false;
    Rom rom;
    MapTable table;
    ScriptInfo scripts;
    ScriptDatabase scriptDb;
    ExitDatabase exitDb;
    std::vector<ExitMark> exitMarks;
    char exitSearch[64] = {0};
    bool exitAllMaps = false;
    int exitTargetFilter = -1;
    std::vector<int> exitTargets;
    GlobalBank bank;
    std::string configPath;
    std::string namesPath;
    std::string palPath;

    std::vector<MapBlocks> cache;
    std::vector<bool> cacheTried;
    std::vector<std::string> names;

    struct TileUsage {
        uint16_t tile = 0;
        int count = 0;
        int group = 0;
    };

    // Tile browser state (stage 6 section 4)
    bool showTiles = false;
    int tileLayer = -1;
    int tileListMap = -1;
    int tileListLayer = -2;
    int tileHighlight = -1;
    std::vector<TileUsage> tileUsageList;
    std::unordered_map<uint64_t, GLuint> tileTex;

    // Event command editor state (stage 6)
    std::vector<EventCommand> commands_;
    int commandsFor_ = -1;
    bool commandsDirty_ = false;
    int commandSel_ = -1;
    uint32_t commandValues_[8] = {0, 0, 0, 0, 0, 0, 0, 0};
    char commandText_[512] = {0};
    bool showSaveConfirm_ = false;
    bool advancedMode_ = false;
    bool advancedWarnPending_ = false;
    bool advancedWarnOpen_ = false;
    bool advancedWarned_ = false;
    bool portraitPickerOpen_ = false;

    // Schedule viewer state
    bool showSchedules = false;
    int scheduleGroup = 0;
    int scheduleVariant = 0;
    int scheduleEntrySel = -1;
    std::vector<ScheduleGroup> scheduleGroups;

    // Sprite browser state
    bool showSprites = false;
    bool openSpritesOnLoad = false;
    bool openSchedulesOnLoad = false;
    bool openTilesOnLoad = false;
    int openScriptOnLoad = -1;
    int openInspectOnLoad[2] = {-1, -1};
    bool showPieces = false;
    bool openPiecesOnLoad = false;
    int scheduleGroupOnLoad = -1;
    bool pieceDirtyRom = false;
    int pieceEditIndex = 0;
    int pieceEditGroup = 0;
    bool pieceEditFlipH = false;
    bool pieceEditFlipV = false;
    int pendingInspectFrames = 0;
    std::vector<SpriteBank> spriteBanks;
    struct SpriteTexture {
        GLuint id = 0;
        double lastUse = 0.0;
        int width = 0;
        int height = 0;
        size_t bytes = 0;
    };
    std::unordered_map<uint64_t, SpriteTexture> spriteTex;
    size_t spriteTexBytes = 0;
    int spriteTab = 0;
    int spriteBankIndex = 0;
    int spriteFrameSel = 0;
    int spriteAnimSel = 0;
    bool spritePlaying = false;
    double spriteAnimClock = 0.0;

    // Event browser state
    int selectedScript = 0;
    int patchOffset_ = 0;
    int patchValue_ = 0;
    int patchBefore_ = 0;
    char patchMessage_[160] = {0};
    bool showDisasm = false;
    int readableFor_ = -1;
    ReadableScript readable_;
    uint32_t highlightOffset_ = 0xFFFFFFFFu;
    bool scrollToSetMap = false;
    char eventSearch[64] = {0};
    std::vector<int> eventFilter;
    std::string eventFilterSource;
    bool eventFilterDirty = true;
    std::unordered_map<uint32_t, std::pair<int, int>> eventCells;  // eventId -> (map, cell)
    bool eventCellsReady = false;

    int selected = 0;
    int hoveredCellX = -1;
    int hoveredCellY = -1;
    int selectedCellX = -1;
    int selectedCellY = -1;

    RenderOptions options;
    MapImage image;
    bool imageDirty = true;
    GLuint texture = 0;

    float zoom = 1.0f;
    ImVec2 pan{0, 0};
    bool fitPending = true;
    char search[64] = {0};

    bool decompressRunning = false;
    int decompressCursor = 0;
    int decompressFailures = 0;

    bool showInspect = false;
    int inspectX = 0;
    int inspectY = 0;
    int inspectLayer = 1;
    GLuint tileTexture = 0;

    // stage 9: map editing
    int editTileIndex = 0;
    int editGroup = 0;
    bool editFlipH = false;
    bool editFlipV = false;
    std::set<std::pair<int, int>> dirtyBlocks;
    char editMessage[192] = {0};
    int editTerrainIndex = 0;
    bool terrainDirty = false;
    int editExitId = 0;
    int editExitFacing = 0;
    int paintX0 = 0, paintY0 = 0, paintX1 = 0, paintY1 = 0;

    bool showAbout = false;
    bool showScriptInfo = false;
    bool showAddressPopup = false;
    bool renamePopup = false;
    int renameTarget = 0;
    char renameBuffer[96] = {0};
    char addressInput[32] = {0};

    std::string notice;
    std::string noticeKind;
    double noticeTime = 0.0;
    double now = 0.0;

    void notify(const std::string& message, const char* kind = "info") {
        notice = message;
        noticeKind = kind;
        noticeTime = ImGui::GetTime();
    }

    // ---------------------------------------------------------------- loading
    void loadRom(const std::string& path) {
        std::string error;
        Rom loaded;
        if (!loaded.load(path, error)) {
            notify("无法打开 ROM: " + error, "error");
            return;
        }
        rom = std::move(loaded);
        hasRom = true;
        configPath = replaceExtension(path, ".mapeditor.json");
        namesPath = replaceExtension(path, ".mapnames.json");

        std::vector<uint8_t> configBytes;
        std::string configText;
        if (readFile(configPath, configBytes, error)) {
            configText.assign(configBytes.begin(), configBytes.end());
        }

        uint32_t savedTable = readConfigNumber(configText, "tableAddress");
        table = MapTable{};
        if (savedTable != 0) {
            table = mapTableAt(rom, savedTable);
            if (table.found) table.source = "config";
        }
        if (!table.found) {
            table = locateMapTable(rom);
        }
        if (table.found) {
            scripts = locateScriptTable(rom);
            scriptDb.load(rom, scripts);
            exitDb.load(rom, table, scripts, scriptDb);
            exitTargets.clear();
            for (const ExitInfo& exit : exitDb.all()) {
                if (exit.targetSummer < 0) continue;
                if (std::find(exitTargets.begin(), exitTargets.end(), exit.targetSummer) ==
                    exitTargets.end()) {
                    exitTargets.push_back(exit.targetSummer);
                }
            }
            std::sort(exitTargets.begin(), exitTargets.end());
            loadSprites();
            loadSchedules();
            rebuildTileList();
            if (openSpritesOnLoad) showSprites = true;
            if (openSchedulesOnLoad) showSchedules = true;
            if (scheduleGroupOnLoad >= 0 && !scheduleGroups.empty()) {
                scheduleGroup = scheduleGroupOnLoad;
                if (scheduleGroup >= static_cast<int>(scheduleGroups.size())) scheduleGroup = 0;
                scheduleVariant = -1;
                scheduleEntrySel = -1;
            }
            if (openPiecesOnLoad) {
                showPieces = true;
                rebuildPieceImage();
            }
            if (openTilesOnLoad) {
                showTiles = true;
                rebuildTileList();
            }
            writeConfig();
        } else {
            scripts = ScriptInfo{};
            scriptDb = ScriptDatabase{};
            exitDb = ExitDatabase{};
            exitMarks.clear();
            notify("未找到地图表，请手动输入地址", "error");
        }
        selectedScript = 0;
        showDisasm = false;
        if (openScriptOnLoad >= 0 && scriptDb.loaded()) {
            selectedScript = openScriptOnLoad;
            showDisasm = true;
        }


        eventCells.clear();
        eventCellsReady = false;
        eventFilterDirty = true;
        eventSearch[0] = '\0';

        piecesLoaded = false;
        pieceTable = PieceTable{};
        pieceImage = MapImage{};
        pieceTexture = 0;
        pieceDirtyRom = false;
        selectedPiece = 0;
        pieceCellX = pieceCellY = -1;
        cache.assign(table.entries.size(), MapBlocks{});
        cacheTried.assign(table.entries.size(), false);
        names.assign(table.entries.size(), std::string());

        loadNames();

        bank = GlobalBank{};
        std::string storedPal = readConfigString(configText, "palette");
        std::string candidate = storedPal.empty() ? findPaletteNear(path) : storedPal;
        if (!candidate.empty()) {
            std::string palError;
            if (loadMgbaPalette(candidate, bank, palError)) {
                palPath = candidate;
                if (table.found) writeConfig();
            } else if (!storedPal.empty()) {
                notify("调色板加载失败: " + palError, "error");
            }
        }

        selected = 0;
        selectedCellX = selectedCellY = -1;
        imageDirty = true;
        fitPending = true;
        decompressRunning = false;
        renamePopup = false;
        showInspect = false;
        if (table.found) {
            char title[512];
            std::snprintf(title, sizeof(title), "Harvest Moon FOTM 地图编辑器 - %s",
                          rom.fileName().c_str());
            glfwSetWindowTitle(g_window, title);
            notify("已定位地图表 " + formatAddress(table.base) + "，共 " +
                       std::to_string(table.entries.size()) + " 条",
                   "ok");
        }
    }

    void writeConfig() {
        std::string text = "{\n";
        text += "  \"rom\": \"" + jsonEscape(rom.fileName()) + "\",\n";
        text += "  \"sha1\": \"" + rom.sha1() + "\",\n";
        text += "  \"tableAddress\": " + std::to_string(table.base) + ",\n";
        text += "  \"tableBase\": \"" + formatAddress(table.base) + "\",\n";
        text += "  \"entries\": " + std::to_string(table.entries.size()) + ",\n";
        text += "  \"detectedBy\": \"" + jsonEscape(table.source) + "\"";
        if (scripts.found) {
            text += ",\n  \"scriptTable\": \"" + formatAddress(scripts.table) + "\"";
        }
        if (!palPath.empty()) {
            text += ",\n  \"palette\": \"" + jsonEscape(palPath) + "\"";
        }
        text += "\n}\n";
        std::string error;
        writeFile(configPath, text.data(), text.size(), error);
    }

    void loadNames() {
        std::vector<uint8_t> bytes;
        std::string error;
        if (!readFile(namesPath, bytes, error)) return;
        std::string text(bytes.begin(), bytes.end());
        std::vector<std::pair<int, std::string>> parsed;
        if (!parseFlatStringMap(text, parsed)) return;
        for (auto& item : parsed) {
            if (item.first >= 0 && item.first < static_cast<int>(names.size())) {
                names[static_cast<size_t>(item.first)] = item.second;
            }
        }
    }

    void saveNames() {
        std::string text = "{\n";
        bool first = true;
        for (size_t i = 0; i < names.size(); ++i) {
            if (names[i].empty()) continue;
            if (!first) text += ",\n";
            first = false;
            text += "  \"" + std::to_string(i) + "\": \"" + jsonEscape(names[i]) + "\"";
        }
        text += "\n}\n";
        std::string error;
        writeFile(namesPath, text.data(), text.size(), error);
    }

    MapBlocks* blocksFor(int id) {
        if (id < 0 || id >= static_cast<int>(cache.size())) return nullptr;
        if (!cacheTried[static_cast<size_t>(id)]) {
            cacheTried[static_cast<size_t>(id)] = true;
            cache[static_cast<size_t>(id)] = decompressMap(rom, table.entries[static_cast<size_t>(id)]);
        }
        return &cache[static_cast<size_t>(id)];
    }

    // -------------------------------------------------------------- rendering
    void rebuildImage() {
        imageDirty = false;
        if (!table.found || selected < 0 || selected >= static_cast<int>(table.entries.size())) return;
        MapBlocks* blocks = blocksFor(selected);
        if (!blocks) return;
        exitMarks.clear();
        const MapEntry& mapEntry = table.entries[static_cast<size_t>(selected)];
        for (const ExitInfo& exit : exitDb.forMap(selected)) {
            if (exit.kind == ExitKind::NoScript) continue;
            const int kind = exit.kind == ExitKind::Resolved ? 0 : 1;
            // mark the exact cells that carry this exit id; a bounding box would
            // swallow the whole map once an exit has scattered cells
            bool marked = false;
            if (mapEntry.terrainMap != 0 && mapEntry.terrainData != 0 &&
                rom.rangeOk(mapEntry.terrainMap,
                            static_cast<size_t>(mapEntry.width) * mapEntry.height)) {
                const size_t mapOffset = mapEntry.terrainMap - kRomBase;
                const size_t dataOffset = mapEntry.terrainData - kRomBase;
                for (int y = 0; y < mapEntry.height; ++y) {
                    for (int x = 0; x < mapEntry.width; ++x) {
                        const uint8_t index =
                            rom.u8(mapOffset + static_cast<size_t>(y) * mapEntry.width + x);
                        const size_t at = dataOffset + static_cast<size_t>(index) * 4;
                        if (at + 4 > rom.size()) continue;
                        const uint32_t attribute = rom.u32(at);
                        const uint16_t flags = static_cast<uint16_t>(attribute & 0xFFFF);
                        const uint16_t eventId = static_cast<uint16_t>(attribute >> 16);
                        if (eventId != 0 || flags != exit.exitId) continue;
                        ExitMark mark;
                        mark.x0 = mark.x1 = x;
                        mark.y0 = mark.y1 = y;
                        mark.kind = kind;
                        exitMarks.push_back(mark);
                        marked = true;
                    }
                }
            }
            if (!marked) {
                ExitMark mark;
                mark.x0 = exit.x0;
                mark.y0 = exit.y0;
                mark.x1 = exit.x1;
                mark.y1 = exit.y1;
                mark.kind = kind;
                exitMarks.push_back(mark);
            }
        }
        options.exitMarks = &exitMarks;
        std::string error;
        MapImage fresh;
        const MapEntry& entry = mapEntry;
        if (!renderMap(rom, entry, *blocks, bank, options, fresh, error)) {
            image = MapImage{};
            notify("渲染失败: " + error, "error");
            return;
        }
        image = std::move(fresh);
        uploadTexture();
    }

    void uploadTexture() {
        if (image.width <= 0 || image.height <= 0) return;
        if (texture == 0) glGenTextures(1, &texture);
        glBindTexture(GL_TEXTURE_2D, texture);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
        glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
        glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, image.width, image.height, 0, GL_RGBA,
                     GL_UNSIGNED_BYTE, image.rgba.data());
    }

    uint16_t cellValue(int layer, int x, int y) {
        MapBlocks* blocks = blocksFor(selected);
        if (!blocks || layer < 1 || layer > 3) return 0x03FF;
        const std::vector<uint8_t>& map = blocks->block[2 + layer];
        if (!blocks->has(2 + layer)) return 0x03FF;
        size_t index = static_cast<size_t>(y) * table.entries[static_cast<size_t>(selected)].width + x;
        if ((index + 1) * 2 > map.size()) return 0x03FF;
        return static_cast<uint16_t>(map[index * 2] | (map[index * 2 + 1] << 8));
    }

    // ------------------------------------------------------------ event names
    // Names follow the location table from stage 3 (loc 2 = 牧场, loc 6 = 广场, ...).
    static const char* defaultMapName(int id) {
        static const char* kNames[18] = {
            "牧场",     "牧场（冬）",   "广场",     "广场（冬）",   "北矿石镇", "北矿石镇（冬）",
            "南矿石镇", "南矿石镇（冬）", "海滩",     "海滩（冬）",   "矮人森林", "矮人森林（冬）",
            "后山",     "后山（冬）",   "后山左侧", "后山左侧（冬）", "山顶",     "山顶（冬）",
        };
        static const struct { int id; const char* name; } kRooms[] = {
            {22, "酒馆"}, {25, "杂货屋"}, {29, "诊所"}, {31, "教堂"},
        };
        if (id >= 0 && id < 18) return kNames[id];
        for (const auto& room : kRooms) {
            if (room.id == id) return room.name;
        }
        return "";
    }

    std::string mapDisplayName(int id) const {
        if (id >= 0 && id < static_cast<int>(names.size()) && !names[static_cast<size_t>(id)].empty()) {
            return names[static_cast<size_t>(id)];
        }
        return defaultMapName(id);
    }

    // Shortens UTF-8 text on a character boundary.
    static std::string ellipsize(const std::string& text, size_t maxChars) {
        size_t count = 0;
        size_t position = 0;
        while (position < text.size() && count < maxChars) {
            unsigned char c = static_cast<unsigned char>(text[position]);
            size_t width = c < 0x80 ? 1 : (c < 0xE0 ? 2 : (c < 0xF0 ? 3 : 4));
            position += width;
            ++count;
        }
        if (position >= text.size()) return text;
        return text.substr(0, position) + "…";
    }

    std::string scriptText(const Script& script, size_t maxChars) const {
        std::string text = script.texts.empty() ? script.firstText : script.texts.front();
        return ellipsize(text, maxChars);
    }

    // Builds eventId -> (map, cell) by scanning every map's terrain once.
    void buildEventCells() {
        if (eventCellsReady) return;
        eventCellsReady = true;
        eventCells.clear();
        for (int id = 0; id < static_cast<int>(table.entries.size()); ++id) {
            const MapEntry& entry = table.entries[static_cast<size_t>(id)];
            if (entry.terrainData == 0 || entry.terrainMap == 0) continue;
            if (!rom.rangeOk(entry.terrainMap, static_cast<size_t>(entry.width) * entry.height)) continue;
            size_t mapOffset = entry.terrainMap - kRomBase;
            size_t dataOffset = entry.terrainData - kRomBase;
            for (int cell = 0; cell < entry.width * entry.height; ++cell) {
                uint8_t index = rom.u8(mapOffset + static_cast<size_t>(cell));
                size_t attributeOffset = dataOffset + static_cast<size_t>(index) * 4;
                if (attributeOffset + 4 > rom.size()) break;
                uint32_t attribute = rom.u32(attributeOffset);
                uint16_t eventId = static_cast<uint16_t>(attribute >> 16);
                if (eventId == 0) continue;
                if (eventCells.find(eventId) == eventCells.end()) {
                    eventCells[eventId] = {id, cell};
                }
            }
        }
    }

    void jumpToScript(int index) {
        const Script* script = scriptDb.at(index);
        if (!script) return;
        selectedScript = index;

        int mapId = -1;
        int cell = -1;
        buildEventCells();
        auto it = eventCells.find(script->eventId);
        if (it != eventCells.end()) {
            mapId = it->second.first;
            cell = it->second.second;
        } else if (script->setMap.present) {
            mapId = script->setMap.map;
        }
        if (mapId < 0 || mapId >= static_cast<int>(table.entries.size())) return;

        if (selected != mapId) {
            selected = mapId;
            imageDirty = true;
            fitPending = true;
        }
        options.showEvents = true;
        const MapEntry& entry = table.entries[static_cast<size_t>(mapId)];
        if (cell >= 0) {
            selectedCellX = cell % entry.width;
            selectedCellY = cell / entry.width;
        } else if (script->setMap.present) {
            selectedCellX = std::min<int>(entry.width - 1, script->setMap.x / 8);
            selectedCellY = std::min<int>(entry.height - 1, script->setMap.y / 8);
        } else {
            selectedCellX = selectedCellY = -1;
        }
    }

    void openDisassembly(int index) {
        selectedScript = index;
        showDisasm = true;
        scrollToSetMap = true;
    }

    // ------------------------------------------------------------------- menu
    void openRomDialog() {
        wchar_t buffer[MAX_PATH * 4] = {0};
        if (!openFileDialog(buffer, MAX_PATH * 4,
                            L"GBA ROM (*.gba)\0*.gba\0所有文件 (*.*)\0*.*\0\0", L"打开 ROM"))
            return;
        loadRom(wideToUtf8(buffer));
    }

    void importPalDialog() {
        wchar_t buffer[MAX_PATH * 4] = {0};
        if (!openFileDialog(buffer, MAX_PATH * 4, L"调色板 (*.pal)\0*.pal\0所有文件 (*.*)\0*.*\0\0",
                            L"导入调色板"))
            return;
        std::string path = wideToUtf8(buffer);
        std::string error;
        GlobalBank fresh;
        if (!loadMgbaPalette(path, fresh, error)) {
            notify("调色板加载失败: " + error, "error");
            return;
        }
        bank = fresh;
        palPath = path;
        writeConfig();
        imageDirty = true;
        notify("已导入调色板 " + path, "ok");
    }

    void exportPngDialog() {
        if (image.width <= 0) return;
        std::wstring suggested = utf8ToWide(baseNameOf(rom.path()) + "_map" +
                                            std::to_string(selected) + ".png");
        wchar_t buffer[MAX_PATH * 4] = {0};
        std::wcsncpy(buffer, suggested.c_str(), MAX_PATH * 4 - 1);
        if (!saveFileDialog(buffer, MAX_PATH * 4, L"PNG (*.png)\0*.png\0\0", L"导出 PNG", L"png"))
            return;
        std::string path = wideToUtf8(buffer);
        std::string error;
        if (!writePng(path, image.rgba.data(), image.width, image.height, error)) {
            notify("导出失败: " + error, "error");
        } else {
            notify("已导出 " + path + " (" + std::to_string(image.width) + "x" +
                       std::to_string(image.height) + ")",
                   "ok");
        }
    }

    std::string buildJson() const {
        return buildMapJson(rom, table, selected, names[static_cast<size_t>(selected)], scripts);
    }

    void exportJsonDialog() {
        std::wstring suggested = utf8ToWide(baseNameOf(rom.path()) + "_map" +
                                            std::to_string(selected) + ".json");
        wchar_t buffer[MAX_PATH * 4] = {0};
        std::wcsncpy(buffer, suggested.c_str(), MAX_PATH * 4 - 1);
        if (!saveFileDialog(buffer, MAX_PATH * 4, L"JSON (*.json)\0*.json\0\0", L"导出 JSON", L"json"))
            return;
        std::string text = buildJson();
        std::string error;
        if (!writeFile(wideToUtf8(buffer), text.data(), text.size(), error)) {
            notify("导出失败: " + error, "error");
        } else {
            notify("已导出 JSON", "ok");
        }
    }

    void exportExitsDialog() {
        if (!exitDb.loaded()) return;
        std::wstring suggested = utf8ToWide(baseNameOf(rom.path()) + "_exits.tsv");
        wchar_t buffer[MAX_PATH * 4] = {0};
        std::wcsncpy(buffer, suggested.c_str(), MAX_PATH * 4 - 1);
        if (!saveFileDialog(buffer, MAX_PATH * 4,
                            L"TSV (*.tsv)\0*.tsv\0JSON (*.json)\0*.json\0\0",
                            L"导出出口表", L"tsv"))
            return;
        std::string text = exitDb.renderTsv(displayNames());
        std::string error;
        if (!writeFile(wideToUtf8(buffer), text.data(), text.size(), error)) {
            notify("导出失败: " + error, "error");
        } else {
            notify("已导出出口表 (" + std::to_string(exitDb.all().size()) + " 条)", "ok");
        }
    }

    void exportEventsJsonDialog() {
        if (!scriptDb.loaded()) return;
        std::wstring suggested = utf8ToWide(baseNameOf(rom.path()) + "_events.json");
        wchar_t buffer[MAX_PATH * 4] = {0};
        std::wcsncpy(buffer, suggested.c_str(), MAX_PATH * 4 - 1);
        if (!saveFileDialog(buffer, MAX_PATH * 4, L"JSON (*.json)\0*.json\0\0", L"导出事件 JSON",
                            L"json"))
            return;
        std::string text = scriptDb.renderJson(rom, table.base, [this](int loc, int& winter, int& summer) {
            return exitDb.locToMap(loc, winter, summer);
        });
        std::string error;
        if (!writeFile(wideToUtf8(buffer), text.data(), text.size(), error)) {
            notify("导出失败: " + error, "error");
        } else {
            notify("已导出事件 JSON (" + std::to_string(text.size() / 1024) + " KB)", "ok");
        }
    }

    void startDecompressAll() {
        decompressRunning = true;
        decompressCursor = 0;
        decompressFailures = 0;
        notify("开始解压全部地图...", "info");
    }

    void stepDecompressAll(int budget) {
        if (!decompressRunning) return;
        int total = static_cast<int>(table.entries.size());
        for (int i = 0; i < budget && decompressCursor < total; ++i, ++decompressCursor) {
            MapBlocks* blocks = blocksFor(decompressCursor);
            if (!blocks || !blocks->has(0) || !blocks->has(1)) ++decompressFailures;
        }
        if (decompressCursor >= total) {
            decompressRunning = false;
            notify("解压完成，失败 " + std::to_string(decompressFailures) + " 条",
                   decompressFailures ? "error" : "ok");
        }
    }

    void openInspect(int x, int y) {
        inspectX = x;
        inspectY = y;
        inspectLayer = 1;
        for (int layer = 3; layer >= 1; --layer) {
            if (cellValue(layer, x, y) != 0x03FF) {
                inspectLayer = layer;
                break;
            }
        }
        showInspect = true;
        const uint16_t current = cellValue(inspectLayer, x, y);
        const TileInfo info = decodeTile(current);
        editTileIndex = static_cast<int>(info.index);
        editGroup = info.group;
        editFlipH = info.flipH;
        editFlipV = info.flipV;
        editMessage[0] = '\0';
        refreshTilePreview();
    }

    void refreshTilePreview() {
        MapBlocks* blocks = blocksFor(selected);
        if (!blocks) return;
        uint16_t value = cellValue(inspectLayer, inspectX, inspectY);
        std::vector<uint8_t> pixels(8 * 8 * 4);
        renderTilePixels(*blocks, bank, value, pixels.data());
        if (tileTexture == 0) glGenTextures(1, &tileTexture);
        glBindTexture(GL_TEXTURE_2D, tileTexture);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
        glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
        glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, 8, 8, 0, GL_RGBA, GL_UNSIGNED_BYTE, pixels.data());
    }

    // ------------------------------------------------------------------ frame
    void drawMenuBar() {
        if (!ImGui::BeginMenuBar()) return;
        if (ImGui::BeginMenu("文件")) {
            if (ImGui::MenuItem("打开 ROM...", "Ctrl+O")) openRomDialog();
            if (ImGui::MenuItem("重新加载", "F5", false, hasRom)) loadRom(rom.path());
            ImGui::Separator();
            if (ImGui::MenuItem("导出 PNG...", "Ctrl+S", false, hasRom && image.width > 0))
                exportPngDialog();
            if (ImGui::MenuItem("导出 JSON...", nullptr, false, hasRom)) exportJsonDialog();
            if (ImGui::MenuItem("导出事件 JSON (events.json)...", nullptr, false,
                                scriptDb.loaded()))
                exportEventsJsonDialog();
            if (ImGui::MenuItem("导出出口表 (TSV)...", nullptr, false, exitDb.loaded()))
                exportExitsDialog();
            if (ImGui::MenuItem("导入调色板 (.pal)...", nullptr, false, hasRom)) importPalDialog();
            ImGui::Separator();
            if (ImGui::MenuItem("退出", "Alt+F4")) glfwSetWindowShouldClose(g_window, 1);
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("ROM")) {
            if (ImGui::MenuItem("重新定位地图表", nullptr, false, hasRom)) {
                table = locateMapTable(rom);
                scripts = locateScriptTable(rom);
                cache.assign(table.entries.size(), MapBlocks{});
                cacheTried.assign(table.entries.size(), false);
                names.resize(table.entries.size());
                selected = 0;
                imageDirty = true;
                if (table.found) {
                    writeConfig();
                    notify("定位到 " + formatAddress(table.base) + "，共 " +
                               std::to_string(table.entries.size()) + " 条",
                           "ok");
                } else {
                    notify("未找到地图表", "error");
                }
            }
            if (ImGui::MenuItem("手动输入表地址...", nullptr, false, hasRom)) {
                std::snprintf(addressInput, sizeof(addressInput), "%08X",
                              table.found ? table.base : 0x08105A24u);
                showAddressPopup = true;
            }
            if (ImGui::MenuItem("脚本表信息", nullptr, false, hasRom)) showScriptInfo = true;
            ImGui::Separator();
            if (ImGui::MenuItem("解压全部地图", nullptr, false, hasRom && !decompressRunning))
                startDecompressAll();
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("视图")) {
            if (ImGui::MenuItem("全部图层", nullptr, options.onlyLayer == kAllLayers)) {
                options.onlyLayer = kAllLayers;
                imageDirty = true;
            }
            if (ImGui::MenuItem("仅图层 1 (地面)", nullptr, options.onlyLayer == kLayer1)) {
                options.onlyLayer = kLayer1;
                imageDirty = true;
            }
            if (ImGui::MenuItem("仅图层 2 (物件)", nullptr, options.onlyLayer == kLayer2)) {
                options.onlyLayer = kLayer2;
                imageDirty = true;
            }
            if (ImGui::MenuItem("仅图层 3 (顶层)", nullptr, options.onlyLayer == kLayer3)) {
                options.onlyLayer = kLayer3;
                imageDirty = true;
            }
            ImGui::Separator();
            if (ImGui::MenuItem("地图零件", nullptr, showPieces)) {
                showPieces = !showPieces;
                if (showPieces) rebuildPieceImage();
            }
            if (ImGui::MenuItem("精灵浏览器", nullptr, showSprites)) {
                showSprites = !showSprites;
            }
            if (ImGui::MenuItem("角色日程", nullptr, showSchedules)) {
                showSchedules = !showSchedules;
            }
            if (ImGui::MenuItem("Tile 浏览器", nullptr, showTiles)) {
                showTiles = !showTiles;
                if (showTiles) rebuildTileList();
            }
            ImGui::Separator();
            if (ImGui::MenuItem("高级模式（可编辑未命名指令）", nullptr, advancedMode_)) {
                if (!advancedMode_ && !advancedWarned_) {
                    advancedWarnPending_ = true;
                } else {
                    advancedMode_ = !advancedMode_;
                }
            }
            ImGui::Separator();
            if (ImGui::MenuItem("通行叠加", nullptr, options.showWalkability)) {
                options.showWalkability = !options.showWalkability;
                imageDirty = true;
            }
            if (ImGui::MenuItem("事件叠加", nullptr, options.showEvents)) {
                options.showEvents = !options.showEvents;
                imageDirty = true;
            }
            if (ImGui::MenuItem("按事件 id 着色", nullptr, options.colourByEventId)) {
                options.colourByEventId = !options.colourByEventId;
                imageDirty = true;
            }
            ImGui::Separator();
            if (ImGui::MenuItem("适应窗口", "F")) fitPending = true;
            if (ImGui::MenuItem("100%", nullptr, std::fabs(zoom - 1.0f) < 0.001f)) {
                zoom = 1.0f;
                fitPending = false;
            }
            if (ImGui::MenuItem("200%")) {
                zoom = 2.0f;
                fitPending = false;
            }
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("帮助")) {
            if (ImGui::MenuItem("关于")) showAbout = true;
            ImGui::EndMenu();
        }
        ImGui::EndMenuBar();
    }

    std::vector<std::string> displayNames() const {
        std::vector<std::string> out;
        for (int i = 0; i < static_cast<int>(table.entries.size()); ++i) out.push_back(mapDisplayName(i));
        return out;
    }

    // Stage 3 resolution of a script's SET_MAP location (falls back to the
    // stage-2 approximation when the handler cannot be interpreted).
    std::string setMapText(int loc, const std::string& spawnText) {
        int winter = -1;
        int summer = -1;
        if (exitDb.loaded() && exitDb.locToMap(loc, winter, summer)) {
            std::string summerName = mapDisplayName(summer);
            std::string winterName = mapDisplayName(winter);
            std::string text;
            if (winter == summer) {
                text = "→ 地图 " + std::to_string(summer);
                if (!summerName.empty()) text += "（" + summerName + "）";
            } else {
                text = "→ 地图 " + std::to_string(summer) + " 夏";
                if (!summerName.empty()) text += "（" + summerName + "）";
                text += " / " + std::to_string(winter) + " 冬";
                if (!winterName.empty()) text += "（" + winterName + "）";
            }
            if (!spawnText.empty()) text += "  落点 " + spawnText;
            return text;
        }
        int fallback = loc >= 10 ? loc + 10 : loc;
        std::string name = mapDisplayName(fallback);
        std::string text = "→ 地图 " + std::to_string(fallback);
        if (!name.empty()) text += "（" + name + "）";
        if (!spawnText.empty()) text += "  落点 " + spawnText;
        return text;
    }

    void jumpToExit(const ExitInfo& exit) {
        if (selected != exit.mapId) {
            selected = exit.mapId;
            imageDirty = true;
            fitPending = true;
        }
        options.showExits = true;
        selectedCellX = exit.x0;
        selectedCellY = exit.y0;
    }

    std::string exitTargetText(const ExitInfo& exit) const {
        if (exit.kind == ExitKind::Mine) return "矿洞（未解析）";
        if (exit.kind == ExitKind::Broken) return "脚本无切图";
        if (exit.kind == ExitKind::NoScript) return "无脚本";
        std::string summer = mapDisplayName(exit.targetSummer);
        if (summer.empty()) summer = "map " + std::to_string(exit.targetSummer);
        if (exit.targetWinter == exit.targetSummer) return summer;
        std::string winter = mapDisplayName(exit.targetWinter);
        if (winter.empty()) winter = "map " + std::to_string(exit.targetWinter);
        return summer + " / " + winter;
    }

    void drawExitList() {
        if (!exitDb.loaded()) {
            ImGui::TextDisabled("未加载出口数据");
            return;
        }
        if (ImGui::Checkbox("全部地图", &exitAllMaps)) {
            exitTargetFilter = -1;
        }
        ImGui::SameLine();
        ImGui::TextDisabled("共 %zu 条", exitDb.all().size());
        ImGui::SetNextItemWidth(-1);
        ImGui::InputTextWithHint("##exitsearch", "搜索 出口id / 目标", exitSearch, sizeof(exitSearch));

        if (exitAllMaps) {
            ImGui::SetNextItemWidth(-1);
            char preview[64];
            if (exitTargetFilter < 0) {
                std::snprintf(preview, sizeof(preview), "目标: 全部");
            } else {
                std::string name = mapDisplayName(exitTargetFilter);
                std::snprintf(preview, sizeof(preview), "目标: %s", name.empty() ? "?" : name.c_str());
            }
            if (ImGui::BeginCombo("##exittarget", preview)) {
                if (ImGui::Selectable("全部", exitTargetFilter < 0)) exitTargetFilter = -1;
                for (int target : exitTargets) {
                    std::string name = mapDisplayName(target);
                    char label[96];
                    std::snprintf(label, sizeof(label), "%d  %s", target,
                                  name.empty() ? "(未命名)" : name.c_str());
                    if (ImGui::Selectable(label, exitTargetFilter == target)) exitTargetFilter = target;
                }
                ImGui::EndCombo();
            }
        }

        const std::vector<ExitInfo>& list = exitAllMaps ? exitDb.all() : exitDb.forMap(selected);
        std::string needle = normalizeForSearch(exitSearch);
        ImGui::BeginChild("##exitlist");
        int shown = 0;
        for (const ExitInfo& exit : list) {
            if (exitAllMaps && exitTargetFilter >= 0 && exit.targetSummer != exitTargetFilter &&
                exit.targetWinter != exitTargetFilter) {
                continue;
            }
            std::string target = exitTargetText(exit);
            char label[224];
            char prefix[16] = {0};
            if (exitAllMaps) std::snprintf(prefix, sizeof(prefix), "%d:", exit.mapId);
            char where[32];
            if (exit.x1 != exit.x0 || exit.y1 != exit.y0) {
                std::snprintf(where, sizeof(where), "(%d,%d)-(%d,%d)", exit.x0, exit.y0, exit.x1,
                              exit.y1);
            } else {
                std::snprintf(where, sizeof(where), "(%d,%d)", exit.x0, exit.y0);
            }
            std::snprintf(label, sizeof(label), "%s0x%04X %s %s", prefix, exit.exitId, where,
                          target.c_str());
            if (!needle.empty()) {
                char hay[256];
                std::snprintf(hay, sizeof(hay), "%s %s 0x%04X %d", label, mapDisplayName(exit.mapId).c_str(),
                              exit.exitId, exit.mapId);
                if (normalizeForSearch(hay).find(needle) == std::string::npos) continue;
            }
            ++shown;
            ImGui::PushID(exit.mapId * 100000 + exit.exitId);
            ImVec4 colour = exit.kind == ExitKind::Resolved ? ImVec4(0.55f, 0.95f, 0.55f, 1.0f)
                                                            : ImVec4(0.85f, 0.7f, 0.4f, 1.0f);
            ImGui::PushStyleColor(ImGuiCol_Text, colour);
            if (ImGui::Selectable(label, false)) jumpToExit(exit);
            ImGui::PopStyleColor();
            ImGui::PopID();
        }
        if (shown == 0) ImGui::TextDisabled("(没有出口)");
        ImGui::EndChild();
    }

    void drawSidebar(float width, float height) {
        ImGui::BeginChild("##sidebar", ImVec2(width, height), ImGuiChildFlags_Borders);
        if (ImGui::BeginTabBar("##sidebar_tabs")) {
            if (ImGui::BeginTabItem("地图")) {
                drawMapList();
                ImGui::EndTabItem();
            }
            if (ImGui::BeginTabItem("事件")) {
                drawEventList();
                ImGui::EndTabItem();
            }
            if (ImGui::BeginTabItem("出口")) {
                drawExitList();
                ImGui::EndTabItem();
            }
            ImGui::EndTabBar();
        }
        ImGui::EndChild();
    }

    static std::string normalizeForSearch(const std::string& text) {
        std::string out;
        for (unsigned char c : text) {
            if (c == ' ' || c == '	') continue;
            out.push_back(static_cast<char>(std::tolower(c)));
        }
        return out;
    }

    void drawMapList() {
        ImGui::SetNextItemWidth(-1);
        ImGui::InputTextWithHint("##search", "搜索 id 或名称", search, sizeof(search));
        ImGui::BeginChild("##maplist", ImVec2(0, -34));
        int matchCount = 0;
        const std::string needle = normalizeForSearch(search);
        for (int i = 0; i < static_cast<int>(table.entries.size()); ++i) {
            const MapEntry& entry = table.entries[static_cast<size_t>(i)];
            std::string displayName = mapDisplayName(i);
            if (displayName.empty()) displayName = "(未命名)";
            char label[192];
            std::snprintf(label, sizeof(label), "id %-3d %3ux%-3u  %s", i, entry.width, entry.height,
                          displayName.c_str());
            if (!needle.empty()) {
                // Match the id and the name only; dimensions would make "5" match "60x56".
                std::string haystack = normalizeForSearch("id" + std::to_string(i) + " " + displayName);
                if (haystack.find(needle) == std::string::npos) continue;
            }
            ++matchCount;
            ImGui::PushID(i);
            if (ImGui::Selectable(label, i == selected, ImGuiSelectableFlags_AllowDoubleClick)) {
                if (selected != i) {
                    selected = i;
                    imageDirty = true;
                    fitPending = true;
                    selectedCellX = selectedCellY = -1;
                }
                if (ImGui::IsMouseDoubleClicked(ImGuiMouseButton_Left)) {
                    renameTarget = i;
                    std::string current = names[static_cast<size_t>(i)].empty()
                                              ? std::string(defaultMapName(i))
                                              : names[static_cast<size_t>(i)];
                    std::snprintf(renameBuffer, sizeof(renameBuffer), "%s", current.c_str());
                    renamePopup = true;
                }
            }
            ImGui::PopID();
        }
        if (matchCount == 0) ImGui::TextDisabled("没有匹配的地图");
        ImGui::EndChild();

        ImGui::BeginDisabled(decompressRunning);
        if (ImGui::Button("解压全部")) startDecompressAll();
        ImGui::EndDisabled();
        ImGui::SameLine();
        ImGui::TextDisabled("%zu 张", table.entries.size());
    }

    void rebuildEventFilter() {
        eventFilter.clear();
        const std::string needle = normalizeForSearch(eventSearch);
        char hex[16];
        for (const Script& script : scriptDb.scripts()) {
            if (!script.ok) continue;
            if (!needle.empty()) {
                std::snprintf(hex, sizeof(hex), "0x%04X", script.eventId);
                std::string haystack = normalizeForSearch(
                    "ev" + std::to_string(script.eventId) + " " + hex + " #" +
                    std::to_string(script.index) + " " + scriptText(script, 200));
                if (haystack.find(needle) == std::string::npos) continue;
            }
            eventFilter.push_back(script.index);
        }
        eventFilterSource = eventSearch;
        eventFilterDirty = false;
    }

    void drawEventList() {
        if (!scriptDb.loaded()) {
            ImGui::TextDisabled("未找到脚本表");
            return;
        }
        if (ImGui::InputTextWithHint("##evsearch", "搜索 事件id / 编号 / 文本", eventSearch,
                                     sizeof(eventSearch))) {
            eventFilterDirty = true;
        }
        if (eventFilterDirty || eventFilterSource != eventSearch) rebuildEventFilter();
        ImGui::SameLine();
        ImGui::TextDisabled("%zu/%zu", eventFilter.size(), scriptDb.scripts().size() - 1);

        ImGui::BeginChild("##evlist", ImVec2(0, 0));
        ImGuiListClipper clipper;
        clipper.Begin(static_cast<int>(eventFilter.size()));
        while (clipper.Step()) {
            for (int row = clipper.DisplayStart; row < clipper.DisplayEnd; ++row) {
                const Script* script = scriptDb.at(eventFilter[static_cast<size_t>(row)]);
                if (!script) continue;
                char label[256];
                std::string text = scriptText(*script, 10);
                std::string target;
                if (script->setMap.present) target = "  → " + std::to_string(script->setMap.map);
                std::snprintf(label, sizeof(label), "#%-4d 0x%04X %s%s", script->index,
                              script->eventId, text.c_str(), target.c_str());
                bool isSelected = script->index == selectedScript;
                ImGui::PushID(script->index);
                if (ImGui::Selectable(label, isSelected, ImGuiSelectableFlags_AllowDoubleClick)) {
                    if (ImGui::IsMouseDoubleClicked(ImGuiMouseButton_Left)) {
                        jumpToScript(script->index);
                        openDisassembly(script->index);
                    } else {
                        jumpToScript(script->index);
                    }
                }
                ImGui::PopID();
            }
        }
        ImGui::EndChild();
    }


    void drawBottomBar(float width, float height) {
        ImGui::BeginChild("##bottom", ImVec2(width, height), ImGuiChildFlags_Borders);
        ImGui::TextUnformatted("图层");
        ImGui::SameLine();
        auto layerRadio = [&](const char* label, int value) {
            if (ImGui::RadioButton(label, options.onlyLayer == value)) {
                options.onlyLayer = value;
                imageDirty = true;
            }
            ImGui::SameLine();
        };
        layerRadio("全部", kAllLayers);
        layerRadio("L1 地面", kLayer1);
        layerRadio("L2 物件", kLayer2);
        layerRadio("L3 顶层", kLayer3);
        ImGui::TextUnformatted("叠加");
        ImGui::SameLine();
        if (ImGui::Checkbox("出口", &options.showExits)) imageDirty = true;
        ImGui::SameLine();
        if (ImGui::Checkbox("通行", &options.showWalkability)) imageDirty = true;
        ImGui::SameLine();
        if (ImGui::Checkbox("事件", &options.showEvents)) imageDirty = true;
        ImGui::SameLine();
        ImGui::BeginDisabled(!options.showEvents);
        if (ImGui::Checkbox("按 id 着色", &options.colourByEventId)) imageDirty = true;
        ImGui::EndDisabled();
        ImGui::SameLine();
        ImGui::Text("缩放 %.0f%%", zoom * 100.0f);
        ImGui::SameLine();
        if (ImGui::Button("适应")) fitPending = true;
        ImGui::SameLine();
        if (ImGui::Button("100%")) {
            zoom = 1.0f;
            fitPending = false;
        }
        if (decompressRunning) {
            float progress = table.entries.empty()
                                 ? 0.0f
                                 : static_cast<float>(decompressCursor) /
                                       static_cast<float>(table.entries.size());
            char overlay[64];
            std::snprintf(overlay, sizeof(overlay), "解压 %d/%zu", decompressCursor,
                          table.entries.size());
            ImGui::ProgressBar(progress, ImVec2(-1, 0), overlay);
        }
        ImGui::EndChild();
    }

    void drawStatusBar(float height) {
        ImGui::BeginChild("##status", ImVec2(0, height), ImGuiChildFlags_Borders);
        if (hasRom && table.found) {
            ImGui::Text("表 %s (%zu 条, %s)", formatAddress(table.base).c_str(),
                        table.entries.size(), table.source.c_str());
            ImGui::SameLine();
            ImGui::TextDisabled("|");
            ImGui::SameLine();
            ImGui::Text("%s  %zu KB  %s", rom.fileName().c_str(), rom.size() / 1024,
                        rom.sha1().substr(0, 8).c_str());
            ImGui::SameLine();
            ImGui::TextDisabled("|");
            ImGui::SameLine();
            if (palPath.empty())
                ImGui::TextColored(ImVec4(1.0f, 0.7f, 0.2f, 1.0f), "无全局调色板 (bank 0 为黑色)");
            else
                ImGui::TextDisabled("调色板 %s", palPath.c_str());
            if (hoveredCellX >= 0) {
                ImGui::SameLine();
                ImGui::TextDisabled("|");
                ImGui::SameLine();
                ImGui::Text("格 (%d, %d)", hoveredCellX, hoveredCellY);
            }
        } else {
            ImGui::TextDisabled("未打开 ROM");
        }
        if (!notice.empty() && ImGui::GetTime() - noticeTime < 8.0) {
            ImGui::SameLine();
            ImGui::TextDisabled("|");
            ImGui::SameLine();
            ImVec4 colour = noticeKind == "error" ? ImVec4(1.0f, 0.45f, 0.45f, 1.0f)
                                                  : (noticeKind == "ok" ? ImVec4(0.5f, 0.95f, 0.5f, 1.0f)
                                                                        : ImVec4(0.8f, 0.85f, 0.9f, 1.0f));
            ImGui::TextColored(colour, "%s", notice.c_str());
        }
        ImGui::EndChild();
    }

    void drawCanvas(float width, float height) {
        ImGui::BeginChild("##canvas", ImVec2(width, height), ImGuiChildFlags_Borders,
                          ImGuiWindowFlags_NoScrollbar | ImGuiWindowFlags_NoScrollWithMouse);
        ImVec2 canvasPos = ImGui::GetCursorScreenPos();
        ImVec2 canvasSize = ImGui::GetContentRegionAvail();
        if (canvasSize.x < 16) canvasSize.x = 16;
        if (canvasSize.y < 16) canvasSize.y = 16;

        ImGui::InvisibleButton("##canvas_area", canvasSize,
                               ImGuiButtonFlags_MouseButtonLeft | ImGuiButtonFlags_MouseButtonMiddle |
                                   ImGuiButtonFlags_MouseButtonRight);
        bool hovered = ImGui::IsItemHovered();
        ImGuiIO& io = ImGui::GetIO();

        if (hasRom && table.found && imageDirty) rebuildImage();

        if (fitPending && image.width > 0) {
            float scaleX = canvasSize.x / static_cast<float>(image.width);
            float scaleY = canvasSize.y / static_cast<float>(image.height);
            zoom = std::min(scaleX, scaleY) * 0.97f;
            zoom = std::max(0.03f, std::min(8.0f, zoom));
            pan = ImVec2((canvasSize.x - image.width * zoom) * 0.5f,
                         (canvasSize.y - image.height * zoom) * 0.5f);
            fitPending = false;
        }

        if (hovered && io.MouseWheel != 0.0f) {
            ImVec2 mouse(io.MousePos.x - canvasPos.x, io.MousePos.y - canvasPos.y);
            float factor = io.MouseWheel > 0 ? 1.2f : 1.0f / 1.2f;
            float newZoom = zoom * factor;
            newZoom = std::max(0.03f, std::min(16.0f, newZoom));
            if (newZoom != zoom) {
                pan.x = mouse.x - (mouse.x - pan.x) * (newZoom / zoom);
                pan.y = mouse.y - (mouse.y - pan.y) * (newZoom / zoom);
                zoom = newZoom;
            }
        }
        if (ImGui::IsItemActive() &&
            (ImGui::IsMouseDragging(ImGuiMouseButton_Middle) ||
             ImGui::IsMouseDragging(ImGuiMouseButton_Right))) {
            pan.x += io.MouseDelta.x;
            pan.y += io.MouseDelta.y;
        }

        ImVec2 origin(canvasPos.x + pan.x, canvasPos.y + pan.y);

        hoveredCellX = hoveredCellY = -1;
        if (hasRom && table.found && image.width > 0 && zoom > 0.0f) {
            ImVec2 mouse = io.MousePos;
            int cx = static_cast<int>(std::floor((mouse.x - origin.x) / (8.0f * zoom)));
            int cy = static_cast<int>(std::floor((mouse.y - origin.y) / (8.0f * zoom)));
            const MapEntry& entry = table.entries[static_cast<size_t>(selected)];
            if (hovered && cx >= 0 && cy >= 0 && cx < entry.width && cy < entry.height) {
                hoveredCellX = cx;
                hoveredCellY = cy;
            }
        }

        ImDrawList* draw = ImGui::GetWindowDrawList();
        draw->PushClipRect(canvasPos, ImVec2(canvasPos.x + canvasSize.x, canvasPos.y + canvasSize.y),
                           true);
        draw->AddRectFilled(canvasPos,
                            ImVec2(canvasPos.x + canvasSize.x, canvasPos.y + canvasSize.y),
                            IM_COL32(24, 25, 28, 255));

        if (image.width > 0 && texture != 0) {
            ImVec2 end(origin.x + image.width * zoom, origin.y + image.height * zoom);
            draw->AddImage(static_cast<ImTextureID>(texture), origin, end, ImVec2(0, 0), ImVec2(1, 1));

            if (zoom >= 4.0f) {
                ImU32 grid = IM_COL32(255, 255, 255, 28);
                for (int x = 0; x <= image.width / 8; ++x) {
                    float px = origin.x + x * 8 * zoom;
                    draw->AddLine(ImVec2(px, origin.y), ImVec2(px, end.y), grid);
                }
                for (int y = 0; y <= image.height / 8; ++y) {
                    float py = origin.y + y * 8 * zoom;
                    draw->AddLine(ImVec2(origin.x, py), ImVec2(end.x, py), grid);
                }
            }
            draw->AddRect(origin, end, IM_COL32(120, 130, 150, 200));

            if (selectedCellX >= 0 && selectedCellX < table.entries[static_cast<size_t>(selected)].width &&
                selectedCellY >= 0 &&
                selectedCellY < table.entries[static_cast<size_t>(selected)].height) {
                ImVec2 a(origin.x + selectedCellX * 8 * zoom, origin.y + selectedCellY * 8 * zoom);
                ImVec2 b(a.x + 8 * zoom, a.y + 8 * zoom);
                draw->AddRect(a, b, IM_COL32(255, 220, 60, 255), 0.0f, 0, 2.0f);
            }
            if (hoveredCellX >= 0) {
                ImVec2 a(origin.x + hoveredCellX * 8 * zoom, origin.y + hoveredCellY * 8 * zoom);
                ImVec2 b(a.x + 8 * zoom, a.y + 8 * zoom);
                draw->AddRect(a, b, IM_COL32(160, 220, 255, 180), 0.0f, 0, 1.0f);
            }
            drawTileHighlight(draw, origin, zoom);
        } else if (hasRom) {
            draw->AddText(ImVec2(canvasPos.x + 16, canvasPos.y + 16), IM_COL32(180, 180, 190, 255),
                          "该地图无法渲染（块缺失或指针为空）");
        }

        if (hovered && ImGui::IsMouseClicked(ImGuiMouseButton_Left) && hoveredCellX >= 0) {
            selectedCellX = hoveredCellX;
            selectedCellY = hoveredCellY;
            if (ImGui::IsMouseDoubleClicked(ImGuiMouseButton_Left)) {
                openInspect(hoveredCellX, hoveredCellY);
            }
        }
        draw->PopClipRect();

        ImGui::EndChild();
    }

    void drawInspectPopup() {
        if (showInspect) {
            ImGui::OpenPopup("格子详情");
            showInspect = false;
        }
        ImGui::SetNextWindowSize(ImVec2(620, 0), ImGuiCond_Appearing);
        // Popups ignore the pivot argument, so offset by half the known width.
        ImGui::SetNextWindowPos(
            ImVec2(ImGui::GetMainViewport()->GetCenter().x - 310.0f,
                   ImGui::GetMainViewport()->Pos.y + 70.0f),
            ImGuiCond_Appearing);
        if (!ImGui::BeginPopupModal("格子详情", nullptr,
                                    ImGuiWindowFlags_NoSavedSettings | ImGuiWindowFlags_AlwaysAutoResize))
            return;
        if (ImGui::IsKeyPressed(ImGuiKey_Escape, false)) ImGui::CloseCurrentPopup();

        if (hasRom && table.found) {
            const MapEntry& entry = table.entries[static_cast<size_t>(selected)];
            MapBlocks* blocks = blocksFor(selected);
            uint16_t value = cellValue(inspectLayer, inspectX, inspectY);
            TileInfo tile = decodeTile(value);
            TerrainInfo terrain = terrainAt(rom, entry, inspectX, inspectY);

            ImGui::Text("格子 (%d, %d)   id %d  %ux%u", inspectX, inspectY, selected, entry.width,
                        entry.height);
            ImGui::Separator();

            if (ImGui::BeginTable("##details", 2, ImGuiTableFlags_SizingStretchProp)) {
                auto row = [&](const char* key, const std::string& value) {
                    ImGui::TableNextRow();
                    ImGui::TableSetColumnIndex(0);
                    ImGui::TextDisabled("%s", key);
                    ImGui::TableSetColumnIndex(1);
                    ImGui::TextUnformatted(value.c_str());
                };
                char buffer[160];
                std::snprintf(buffer, sizeof(buffer), "%d", inspectLayer);
                row("图层", buffer);
                std::snprintf(buffer, sizeof(buffer), "0x%04X", value);
                row("原始值", buffer);
                std::snprintf(buffer, sizeof(buffer), "0x%03X (%u)", tile.index, tile.index);
                row("瓦片索引", buffer);
                if (tile.group == 0) {
                    row("调色板", "0 -> 全局 bank 0");
                } else {
                    std::snprintf(buffer, sizeof(buffer), "%d -> ROM 块第 %d 组", tile.group,
                                  tile.group - 1);
                    row("调色板", buffer);
                }
                std::snprintf(buffer, sizeof(buffer), "水平=%d  垂直=%d", tile.flipH ? 1 : 0,
                              tile.flipV ? 1 : 0);
                row("翻转", buffer);
                row("通行", terrain.walkable ? "可行走" : "不可走");
                std::snprintf(buffer, sizeof(buffer), "%u", terrain.index);
                row("地形索引", buffer);
                std::snprintf(buffer, sizeof(buffer), "0x%08X", terrain.attribute);
                row("地形属性", buffer);
                if (terrain.hasEvent) {
                    std::snprintf(buffer, sizeof(buffer), "0x%04X", terrain.eventId);
                    row("事件 id", buffer);
                    row("事件类型", terrain.edgeExit ? "出口" : "事件门");
                } else {
                    row("事件 id", "无");
                }
                ImGui::EndTable();
            }

            // Stage 9: editing. Writes go to the decompressed block first, the ROM
            // is only touched by "保存到 ROM".
            ImGui::Separator();
            ImGui::TextUnformatted("修改这个格子");
            // the cell can be edited on any of the three tile layers
            ImGui::TextDisabled("图层");
            for (int layer = 1; layer <= 3; ++layer) {
                if (layer > 1) ImGui::SameLine();
                char label[8];
                std::snprintf(label, sizeof(label), "L%d", layer);
                if (blocks != nullptr && blocks->has(2 + layer)) {
                    if (ImGui::RadioButton(label, inspectLayer == layer)) {
                        inspectLayer = layer;
                        const uint16_t current = cellValue(layer, inspectX, inspectY);
                        const TileInfo info = decodeTile(current);
                        editTileIndex = static_cast<int>(info.index);
                        editGroup = info.group;
                        editFlipH = info.flipH;
                        editFlipV = info.flipV;
                        refreshTilePreview();
                    }
                } else {
                    ImGui::BeginDisabled();
                    ImGui::RadioButton(label, false);
                    ImGui::EndDisabled();
                }
            }
            const bool canEdit = blocks != nullptr && blocks->has(2 + inspectLayer);
            ImGui::BeginDisabled(!canEdit);
            ImGui::SetNextItemWidth(120);
            if (ImGui::InputInt("瓦片索引", &editTileIndex)) {
                editTileIndex = std::clamp(editTileIndex, 0, 1023);
            }
            ImGui::SetNextItemWidth(120);
            if (ImGui::InputInt("调色板组", &editGroup)) {
                editGroup = std::clamp(editGroup, 0, 15);
            }
            ImGui::Checkbox("水平翻转", &editFlipH);
            ImGui::SameLine();
            ImGui::Checkbox("垂直翻转", &editFlipV);

            if (ImGui::Button("应用到内存")) {
                const uint16_t composed = static_cast<uint16_t>(
                    (editTileIndex & 0x3FF) | (editFlipH ? 0x400 : 0) | (editFlipV ? 0x800 : 0) |
                    ((editGroup & 0xF) << 12));
                if (writeMapCell(*blocks, entry, inspectLayer, inspectX, inspectY, composed)) {
                    dirtyBlocks.insert({selected, 2 + inspectLayer});
                    imageDirty = true;
                    refreshTilePreview();
                    std::snprintf(editMessage, sizeof(editMessage), "已修改为 0x%04X（未保存）",
                                  composed);
                } else {
                    std::snprintf(editMessage, sizeof(editMessage), "该格子不可写");
                }
            }
            ImGui::SameLine();
            ImGui::BeginDisabled(dirtyBlocks.empty());
            if (ImGui::Button("保存到 ROM")) {
                std::string error;
                int saved = 0;
                for (const auto& item : dirtyBlocks) {
                    MapBlocks* target = blocksFor(item.first);
                    if (!target) continue;
                    uint32_t address = 0;
                    if (!saveMapBlock(rom, table, static_cast<size_t>(item.first), item.second,
                                      target->block[item.second], address, error)) {
                        std::snprintf(editMessage, sizeof(editMessage), "保存失败: %s",
                                      error.c_str());
                        break;
                    }
                    // keep the in-memory table in sync with the new pointer
                    MapEntry& liveEntry = table.entries[static_cast<size_t>(item.first)];
                    switch (item.second) {
                        case 0: liveEntry.tiles = address; break;
                        case 1: liveEntry.palette = address; break;
                        case 2: liveEntry.palette2 = address; break;
                        case 3: liveEntry.layer[0] = address; break;
                        case 4: liveEntry.layer[1] = address; break;
                        default: liveEntry.layer[2] = address; break;
                    }
                    ++saved;
                }
                if (saved > 0) {
                    if (rom.save(rom.path(), error)) {
                        dirtyBlocks.clear();
                        std::snprintf(editMessage, sizeof(editMessage),
                                      "已保存 %d 个图块到 ROM（%s）", saved, rom.fileName().c_str());
                    } else {
                        std::snprintf(editMessage, sizeof(editMessage), "写盘失败: %s",
                                      error.c_str());
                    }
                }
            }
            ImGui::EndDisabled();
            ImGui::EndDisabled();
            // walkability lives in the terrain table (per terrain index), so editing
            // this cell's index is what changes 通行
            ImGui::Separator();
            ImGui::TextUnformatted("地形 / 通行");
            const bool canTerrain = entry.terrainMap != 0 && entry.terrainData != 0;
            ImGui::BeginDisabled(!canTerrain);
            ImGui::SetNextItemWidth(120);
            if (ImGui::InputInt("地形索引", &editTerrainIndex)) {
                editTerrainIndex = std::clamp(editTerrainIndex, 0, 255);
            }
            ImGui::SameLine();
            if (ImGui::Button("应用地形")) {
                if (writeTerrainIndex(rom, entry, inspectX, inspectY,
                                      static_cast<uint8_t>(editTerrainIndex))) {
                    terrainDirty = true;
                    imageDirty = true;
                    const TerrainInfo now = terrainAt(rom, entry, inspectX, inspectY);
                    std::snprintf(editMessage, sizeof(editMessage), "地形索引 %d -> %s（未保存）",
                                  editTerrainIndex, now.walkable ? "可行走" : "不可走");
                }
            }
            ImGui::SameLine();
            ImGui::BeginDisabled(!terrainDirty);
            if (ImGui::Button("保存地形到 ROM")) {
                std::string saveError;
                if (rom.save(rom.path(), saveError)) {
                    terrainDirty = false;
                    std::snprintf(editMessage, sizeof(editMessage), "地形已保存到 %s",
                                  rom.fileName().c_str());
                } else {
                    std::snprintf(editMessage, sizeof(editMessage), "写盘失败: %s",
                                  saveError.c_str());
                }
            }
            ImGui::EndDisabled();
            ImGui::EndDisabled();
            ImGui::TextDisabled("通行属性按地形索引共享，索引相同的地格一起改变");
            // hijack this terrain index into a map transition, and paint a rectangle
            ImGui::Separator();
            ImGui::TextUnformatted("出口 / 批量刷地形");
            ImGui::SetNextItemWidth(90);
            if (ImGui::InputInt("出口 id (hex)", &editExitId, 0, 0,
                                ImGuiInputTextFlags_CharsHexadecimal)) {
                editExitId = std::clamp(editExitId, 0, 0xFFFF);
            }
            ImGui::SameLine();
            ImGui::TextDisabled("= 脚本 %d", editExitId / 4);
            ImGui::SetNextItemWidth(90);
            ImGui::Combo("进入方向", &editExitFacing, "下\0上\0左\0右\0");
            ImGui::SameLine();
            if (ImGui::Button("改脚本方向")) {
                if (scriptDb.loaded()) {
                    Script* target =
                        scriptDb.mutableAt(editExitId / 4);
                    if (target && target->ok && setScriptFacingGate(*target, static_cast<uint8_t>(editExitFacing))) {
                        std::string saveError;
                        if (saveScriptToRom(rom, rom.path(), *target, saveError)) {
                            std::snprintf(editMessage, sizeof(editMessage),
                                          "脚本 #%d 的进入方向已改成 %s", editExitId / 4,
                                          editExitFacing == 0 ? "下"
                                          : editExitFacing == 1 ? "上"
                                          : editExitFacing == 2 ? "左" : "右");
                        } else {
                            std::snprintf(editMessage, sizeof(editMessage), "脚本写盘失败: %s",
                                          saveError.c_str());
                        }
                    } else {
                        std::snprintf(editMessage, sizeof(editMessage),
                                      "脚本 #%d 没有方向门卫，或不存在", editExitId / 4);
                    }
                }
            }
            if (ImGui::Button("把当前索引设为该出口")) {
                if (writeTerrainEntry(rom, entry, editTerrainIndex,
                                      static_cast<uint32_t>(editExitId))) {
                    terrainDirty = true;
                    imageDirty = true;
                    std::snprintf(editMessage, sizeof(editMessage),
                                  "索引 %d 已改成出口 0x%04X（脚本 %d），未保存", editTerrainIndex,
                                  editExitId, editExitId / 4);
                } else {
                    std::snprintf(editMessage, sizeof(editMessage), "写入地形项失败");
                }
            }
            ImGui::TextUnformatted("矩形（图块坐标）");
            ImGui::SetNextItemWidth(56);
            ImGui::InputInt("##x0", &paintX0, 0, 0);
            ImGui::SameLine();
            ImGui::TextDisabled("x0");
            ImGui::SameLine();
            ImGui::SetNextItemWidth(56);
            ImGui::InputInt("##y0", &paintY0, 0, 0);
            ImGui::SameLine();
            ImGui::TextDisabled("y0");
            ImGui::SameLine();
            ImGui::SetNextItemWidth(56);
            ImGui::InputInt("##x1", &paintX1, 0, 0);
            ImGui::SameLine();
            ImGui::TextDisabled("x1");
            ImGui::SameLine();
            ImGui::SetNextItemWidth(56);
            ImGui::InputInt("##y1", &paintY1, 0, 0);
            ImGui::SameLine();
            ImGui::TextDisabled("y1");
            if (ImGui::Button("把矩形刷成当前索引")) {
                const int loX = std::clamp(std::min(paintX0, paintX1), 0, entry.width - 1);
                const int hiX = std::clamp(std::max(paintX0, paintX1), 0, entry.width - 1);
                const int loY = std::clamp(std::min(paintY0, paintY1), 0, entry.height - 1);
                const int hiY = std::clamp(std::max(paintY0, paintY1), 0, entry.height - 1);
                int painted = 0;
                for (int y = loY; y <= hiY; ++y) {
                    for (int x = loX; x <= hiX; ++x) {
                        if (writeTerrainIndex(rom, entry, x, y,
                                              static_cast<uint8_t>(editTerrainIndex))) {
                            ++painted;
                        }
                    }
                }
                if (painted > 0) {
                    terrainDirty = true;
                    imageDirty = true;
                    std::snprintf(editMessage, sizeof(editMessage),
                                  "已把 (%d,%d)-(%d,%d) 的 %d 格刷成索引 %d（未保存）", loX, loY, hiX,
                                  hiY, painted, editTerrainIndex);
                }
            }
            ImGui::SameLine();
            if (ImGui::Button("用当前格子做矩形起点")) {
                paintX0 = inspectX;
                paintY0 = inspectY;
                std::snprintf(editMessage, sizeof(editMessage), "起点设为 (%d,%d)，再改终点或点地图另一格",
                              inspectX, inspectY);
            }

            if (editMessage[0] != '\0') {
                ImGui::TextColored(ImVec4(0.95f, 0.85f, 0.45f, 1.0f), "%s", editMessage);
            }
            if (!dirtyBlocks.empty()) {
                ImGui::TextDisabled("待保存图块 %zu 个", dirtyBlocks.size());
            }

            // Stage 3: exit transition resolved from the ROM.
            const ExitInfo* exitInfo =
                (terrain.eventId == 0 && terrain.low16 > 2) ? exitDb.find(selected, terrain.low16)
                                                           : nullptr;
            if (exitInfo) {
                ImGui::Separator();
                ImGui::TextUnformatted("出口转移");
                char buffer[192];
                std::snprintf(buffer, sizeof(buffer), "0x%04X", exitInfo->exitId);
                ImGui::Text("出口 id   %s", buffer);
                ImGui::Text("脚本      #%d  (%s)", exitInfo->scriptIndex,
                            formatAddress(exitInfo->scriptAddr).c_str());
                if (exitInfo->loc >= 0) {
                    ImGui::Text("loc       %d", exitInfo->loc);
                }
                if (exitInfo->kind == ExitKind::Resolved) {
                    std::string summer = mapDisplayName(exitInfo->targetSummer);
                    std::string winter = mapDisplayName(exitInfo->targetWinter);
                    if (exitInfo->targetSummer == exitInfo->targetWinter) {
                        ImGui::TextColored(ImVec4(0.55f, 0.95f, 0.55f, 1.0f), "目标      %s  (map %d)",
                                           summer.empty() ? "未命名" : summer.c_str(),
                                           exitInfo->targetSummer);
                    } else {
                        ImGui::TextColored(ImVec4(0.55f, 0.95f, 0.55f, 1.0f),
                                           "目标      %s / %s  (map %d 夏 / %d 冬)",
                                           summer.empty() ? "未命名" : summer.c_str(),
                                           winter.empty() ? "未命名" : winter.c_str(),
                                           exitInfo->targetSummer, exitInfo->targetWinter);
                    }
                    ImGui::Text("落点      (%d, %d)", exitInfo->spawnX, exitInfo->spawnY);
                } else {
                    ImGui::TextColored(ImVec4(0.85f, 0.7f, 0.4f, 1.0f), "目标      %s",
                                       exitInfo->statusText());
                }
                ImGui::Text("位置      (%d,%d)-(%d,%d)  共 %d 格", exitInfo->x0, exitInfo->y0,
                            exitInfo->x1, exitInfo->y1, exitInfo->cellCount);
                if (exitInfo->scriptIndex > 0) {
                    if (ImGui::Button("查看脚本")) {
                        openDisassembly(exitInfo->scriptIndex);
                        ImGui::CloseCurrentPopup();
                    }
                }
            }

            ImGui::Separator();
            ImGui::BeginGroup();
            ImGui::TextDisabled("瓦片预览 (8x 放大)");
            if (tileTexture != 0)
                ImGui::Image(static_cast<ImTextureID>(tileTexture), ImVec2(128, 128));
            ImGui::EndGroup();
            ImGui::SameLine();
            ImGui::BeginGroup();
            ImGui::TextDisabled("调色板预览");
            uint16_t colours[16];
            resolvePalette(*blocks, bank, tile.group, colours);
            for (int i = 0; i < 16; ++i) {
                ImVec4 colour(((colours[i] & 0x1F) << 3) / 255.0f,
                              (((colours[i] >> 5) & 0x1F) << 3) / 255.0f,
                              (((colours[i] >> 10) & 0x1F) << 3) / 255.0f, 1.0f);
                ImGui::PushID(i);  // each swatch needs its own id, otherwise ImGui reports
                ImGui::ColorButton("##swatch", colour, ImGuiColorEditFlags_NoTooltip,
                                   ImVec2(22, 22));
                ImGui::PopID();
                if ((i + 1) % 8 != 0) ImGui::SameLine();
            }
            if (tile.group == 0) {
                ImGui::TextDisabled("组 0 使用全局 bank（可导入 .pal 获得正确颜色）");
            }
            ImGui::EndGroup();

            if (terrain.hasEvent) {
                ImGui::Separator();
                ImGui::TextUnformatted("事件脚本");
                if (terrain.eventId == 0) {
                    ImGui::TextDisabled("这是出口格，转移信息见上方「出口转移」");
                } else if (scripts.found) {
                    ImGui::Text("脚本索引: %u   (eventId / 2)", terrain.eventId / 2);
                    size_t index = terrain.eventId / 2;
                    if (index < static_cast<size_t>(scripts.count)) {
                        uint32_t address = rom.u32at(scripts.table + static_cast<uint32_t>(index) * 4);
                        ImGui::Text("脚本地址: %s", formatAddress(address).c_str());

                        const Script* script = scriptDb.forEventId(terrain.eventId);
                        if (script) {
                            ImGui::Spacing();
                            ImGui::TextDisabled("文本");
                            size_t lineCount = 0;
                            for (const std::string& text : script->texts) {
                                if (++lineCount > 8) {
                                    ImGui::TextDisabled("… 共 %zu 条", script->texts.size());
                                    break;
                                }
                                ImGui::TextWrapped("%s", text.c_str());
                            }
                            if (script->texts.empty() && !script->firstText.empty()) {
                                ImGui::TextWrapped("%s", script->firstText.c_str());
                            }
                            if (script->setMap.present) {
                                char spawn[64];
                                std::snprintf(spawn, sizeof(spawn), "(%d, %d)", script->setMap.x,
                                              script->setMap.y);
                                ImGui::TextColored(ImVec4(0.55f, 0.85f, 1.0f, 1.0f), "切图目标: %s",
                                                   setMapText(script->setMap.location, spawn).c_str());
                            }
                            if (ImGui::Button("查看反汇编")) {
                                openDisassembly(script->index);
                                ImGui::CloseCurrentPopup();
                            }
                            ImGui::SameLine();
                            if (ImGui::Button("在事件列表中定位")) {
                                jumpToScript(script->index);
                                ImGui::CloseCurrentPopup();
                            }
                            ImGui::Spacing();
                        }

                        std::vector<uint8_t> blob;
                        std::string error;
                        if (readScript(rom, scripts, terrain.eventId, blob, error)) {
                            // Split RIFF chunks so CODE and STR can be shown separately.
                            std::string codeHex, strHex;
                            size_t pos = 12;
                            while (pos + 8 <= blob.size()) {
                                uint32_t length = readLe32(blob.data(), pos + 4);
                                std::string id(reinterpret_cast<const char*>(blob.data() + pos), 4);
                                if (pos + 8 + length <= blob.size()) {
                                    if (id == "CODE")
                                        codeHex = formatHex(blob.data() + pos + 8, length);
                                    else if (id == "STR ")
                                        strHex = formatHex(blob.data() + pos + 8, length);
                                }
                                pos += 8 + length + (length & 1);
                            }
                            ImGui::TextWrapped("CODE: %s",
                                               codeHex.empty() ? "(空)" : codeHex.c_str());
                            ImGui::TextWrapped("STR : %s", strHex.empty() ? "(空)" : strHex.c_str());
                            ImGui::TextDisabled("原始 %zu 字节: %s", blob.size(),
                                                formatHex(blob.data(), blob.size(), 24).c_str());
                        } else {
                            ImGui::TextDisabled("%s", error.c_str());
                        }
                    } else {
                        ImGui::TextDisabled("脚本索引超出脚本表范围");
                    }
                } else {
                    ImGui::TextDisabled("未找到脚本表");
                }
            }
        }

        ImGui::Separator();
        if (ImGui::Button("关闭", ImVec2(120, 0))) ImGui::CloseCurrentPopup();
        ImGui::EndPopup();
    }

    // ------------------------------------------------------------- sprites
    // ------------------------------------------------------------ tile browser

    void rebuildTileList() {
        tileUsageList.clear();
        tileHighlight = -1;
        if (!hasRom || !table.found) return;
        if (selected < 0 || static_cast<size_t>(selected) >= table.entries.size()) return;
        if (static_cast<size_t>(selected) >= cache.size() ||
            static_cast<size_t>(selected) >= cacheTried.size()) {
            return;
        }
        MapBlocks* blocksPtr = blocksFor(selected);
        if (!blocksPtr) return;
        const MapEntry& entry = table.entries[static_cast<size_t>(selected)];
        const MapBlocks& blocks = *blocksPtr;
        if (!blocks.has(0) || !blocks.has(1)) return;
        std::unordered_map<uint32_t, int> counts;
        std::unordered_map<uint32_t, int> groups;
        for (int layer = 0; layer < 3; ++layer) {
            if (tileLayer >= 0 && tileLayer != layer) continue;
            if (!blocks.has(3 + layer)) continue;
            const std::vector<uint8_t>& tilemap = blocks.block[3 + layer];
            size_t expected = static_cast<size_t>(entry.width) * entry.height * 2;
            if (tilemap.size() < expected) continue;
            for (size_t cell = 0; cell + 1 < expected; cell += 2) {
                uint16_t value = static_cast<uint16_t>(tilemap[cell] | (tilemap[cell + 1] << 8));
                if (value == 0x03FF) continue;
                uint32_t key = value & 0x3FF;
                counts[key] += 1;
                groups[key] = (value >> 12) & 0xF;
            }
        }
        for (const auto& item : counts) {
            TileUsage usage;
            usage.tile = static_cast<uint16_t>(item.first);
            usage.count = item.second;
            usage.group = groups[item.first];
            tileUsageList.push_back(usage);
        }
        std::sort(tileUsageList.begin(), tileUsageList.end(), [](const TileUsage& a, const TileUsage& b) {
            if (a.count != b.count) return a.count > b.count;
            return a.tile < b.tile;
        });
    }

    // 8x8 RGBA thumbnail of one tile (palette bank taken from the tilemap entry).
    GLuint tileThumbTexture(const MapBlocks& blocks, uint16_t tile, int group, int& width, int& height) {
        uint64_t key = (static_cast<uint64_t>(selected) << 40) | (static_cast<uint64_t>(group) << 20) |
                       tile;
        auto it = tileTex.find(key);
        if (it != tileTex.end()) {
            width = 8;
            height = 8;
            return it->second;
        }
        const std::vector<uint8_t>& tiles = blocks.block[0];
        const std::vector<uint8_t>& palette = blocks.block[1];
        size_t base = static_cast<size_t>(tile) * 32;
        if (base + 32 > tiles.size() || palette.size() < 32) return 0;
        uint8_t rgba[8 * 8 * 4] = {0};
        for (int y = 0; y < 8; ++y) {
            for (int x = 0; x < 8; ++x) {
                uint8_t packed = tiles[base + static_cast<size_t>(y) * 4 + x / 2];
                int value = (x & 1) ? (packed >> 4) : (packed & 0xF);
                if (value == 0) continue;
                size_t index = (static_cast<size_t>(group) * 16 + static_cast<size_t>(value)) * 2;
                if (index + 1 >= palette.size()) continue;
                uint16_t colour = static_cast<uint16_t>(palette[index] | (palette[index + 1] << 8));
                uint32_t r = colour & 0x1F, g = (colour >> 5) & 0x1F, b = (colour >> 10) & 0x1F;
                uint8_t* pixel = rgba + (static_cast<size_t>(y) * 8 + x) * 4;
                pixel[0] = static_cast<uint8_t>((r << 3) | (r >> 2));
                pixel[1] = static_cast<uint8_t>((g << 3) | (g >> 2));
                pixel[2] = static_cast<uint8_t>((b << 3) | (b >> 2));
                pixel[3] = 255;
            }
        }
        GLuint texture = 0;
        glGenTextures(1, &texture);
        glBindTexture(GL_TEXTURE_2D, texture);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
        glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
        glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, 8, 8, 0, GL_RGBA, GL_UNSIGNED_BYTE, rgba);
        tileTex[key] = texture;
        width = 8;
        height = 8;
        return texture;
    }

    void drawTileWindow() {
        if (!showTiles) return;
        if (tileListMap != selected || tileListLayer != tileLayer) {
            tileListMap = selected;
            tileListLayer = tileLayer;
            rebuildTileList();
        }
        ImGui::SetNextWindowSize(ImVec2(760, 620), ImGuiCond_FirstUseEver);
        if (!ImGui::Begin("Tile 浏览器", &showTiles)) {
            ImGui::End();
            return;
        }
        if (!hasRom || !table.found) {
            ImGui::TextDisabled("请先打开 ROM");
            ImGui::End();
            return;
        }
        if (selected < 0 || static_cast<size_t>(selected) >= cache.size() ||
            static_cast<size_t>(selected) >= table.entries.size()) {
            ImGui::TextDisabled("地图尚未加载");
            ImGui::End();
            return;
        }
        const MapEntry& entry = table.entries[static_cast<size_t>(selected)];
        ImGui::Text("%s   %ux%u 格   %zu 种 tile", defaultMapName(selected),
                    static_cast<unsigned>(entry.width), static_cast<unsigned>(entry.height),
                    tileUsageList.size());
        if (ImGui::RadioButton("全部层", tileLayer == -1)) {
            tileLayer = -1;
            rebuildTileList();
        }
        for (int layer = 0; layer < 3; ++layer) {
            ImGui::SameLine();
            char label[16];
            std::snprintf(label, sizeof(label), "层 %d", layer + 1);
            if (ImGui::RadioButton(label, tileLayer == layer)) {
                tileLayer = layer;
                rebuildTileList();
            }
        }
        ImGui::Separator();
        if (tileUsageList.empty()) {
            ImGui::TextDisabled("该地图没有可用的 tile 数据");
            ImGui::End();
            return;
        }
        const MapBlocks& blocks = cache[static_cast<size_t>(selected)];
        float cell = 56.0f;
        int columns = std::max(1, static_cast<int>(ImGui::GetContentRegionAvail().x / cell));
        ImGui::BeginChild("##tiles", ImVec2(0, -30), ImGuiChildFlags_Borders);
        ImDrawList* draw = ImGui::GetWindowDrawList();
        int rows = (static_cast<int>(tileUsageList.size()) + columns - 1) / columns;
        ImGui::Dummy(ImVec2(columns * cell, rows * cell));
        ImVec2 origin = ImGui::GetItemRectMin();
        float scrollY = ImGui::GetScrollY();
        float viewH = ImGui::GetWindowHeight();
        int firstRow = std::max(0, static_cast<int>((scrollY - cell) / cell));
        int lastRow = std::min(rows - 1, static_cast<int>((scrollY + viewH) / cell) + 1);
        ImGuiIO& io = ImGui::GetIO();
        for (int row = firstRow; row <= lastRow; ++row) {
            for (int column = 0; column < columns; ++column) {
                size_t index = static_cast<size_t>(row) * static_cast<size_t>(columns) +
                               static_cast<size_t>(column);
                if (index >= tileUsageList.size()) break;
                ImVec2 pos(origin.x + column * cell, origin.y + row * cell);
                ImVec2 end(pos.x + cell - 4, pos.y + cell - 4);
                bool hovered = io.MousePos.x >= pos.x && io.MousePos.x < end.x &&
                               io.MousePos.y >= pos.y && io.MousePos.y < end.y;
                if (hovered && ImGui::IsMouseClicked(ImGuiMouseButton_Left)) {
                    tileHighlight = tileUsageList[index].tile;
                }
                bool active = tileHighlight >= 0 && tileUsageList[index].tile == tileHighlight;
                draw->AddRectFilled(pos, end, active ? IM_COL32(60, 90, 130, 255)
                                                     : IM_COL32(30, 32, 36, 255));
                int width = 0;
                int height = 0;
                GLuint texture = tileThumbTexture(blocks, tileUsageList[index].tile, tileUsageList[index].group,
                                             width, height);
                if (texture) {
                    draw->AddImage(static_cast<ImTextureID>(texture),
                                   ImVec2(pos.x + 4, pos.y + 4),
                                   ImVec2(pos.x + 4 + 24, pos.y + 4 + 24));
                }
                char label[32];
                std::snprintf(label, sizeof(label), "%03X  x%d", tileUsageList[index].tile,
                              tileUsageList[index].count);
                draw->AddText(ImVec2(pos.x + 4, pos.y + 30), IM_COL32(210, 215, 225, 255), label);
                if (hovered) draw->AddRect(pos, end, IM_COL32(200, 220, 255, 255));
            }
        }
        ImGui::EndChild();
        if (tileHighlight >= 0) {
            ImGui::Text("选中 tile #%03X   %s", tileHighlight, tileLayerName());
            ImGui::SameLine();
            if (ImGui::Button("清除高亮")) tileHighlight = -1;
        } else {
            ImGui::TextDisabled("点击一个 tile 可在左侧地图上高亮所有使用它的格子");
        }
        ImGui::End();
    }

    const char* tileLayerName() const {
        if (tileLayer < 0) return "（全部层）";
        static const char* kNames[3] = {"底层", "中层", "顶层"};
        return kNames[tileLayer];
    }

    void drawTileHighlight(ImDrawList* draw, ImVec2 origin, float zoom) {
        if (tileHighlight < 0 || !hasRom || !table.found) return;
        if (selected < 0 || static_cast<size_t>(selected) >= cache.size() ||
            static_cast<size_t>(selected) >= table.entries.size()) {
            return;
        }
        const MapEntry& entry = table.entries[static_cast<size_t>(selected)];
        const MapBlocks& blocks = cache[static_cast<size_t>(selected)];
        for (int layer = 0; layer < 3; ++layer) {
            if (tileLayer >= 0 && tileLayer != layer) continue;
            if (!blocks.has(3 + layer)) continue;
            const std::vector<uint8_t>& tilemap = blocks.block[3 + layer];
            size_t expected = static_cast<size_t>(entry.width) * entry.height * 2;
            if (tilemap.size() < expected) continue;
            for (int cy = 0; cy < entry.height; ++cy) {
                for (int cx = 0; cx < entry.width; ++cx) {
                    size_t cell = static_cast<size_t>(cy) * entry.width + cx;
                    uint16_t value =
                        static_cast<uint16_t>(tilemap[cell * 2] | (tilemap[cell * 2 + 1] << 8));
                    if (value == 0x03FF) continue;
                    if (static_cast<uint16_t>(value & 0x3FF) != tileHighlight) continue;
                    ImVec2 a(origin.x + cx * 8 * zoom, origin.y + cy * 8 * zoom);
                    ImVec2 b(a.x + 8 * zoom, a.y + 8 * zoom);
                    draw->AddRect(a, b, IM_COL32(255, 200, 60, 220), 0.0f, 0, 1.5f);
                }
            }
        }
    }

    void loadSprites() {
        spriteBanks = detectSpriteBanks(rom);
        for (auto& entry : spriteTex) {
            if (entry.second.id) glDeleteTextures(1, &entry.second.id);
        }
        spriteTex.clear();
        spriteTexBytes = 0;
        spriteTab = kSpritePortraits;
        spriteBankIndex = firstWidgetBank();
        if (spriteBankIndex < 0) spriteBankIndex = 0;
        spriteFrameSel = 0;
        spriteAnimSel = 0;
        spritePlaying = false;
    }

    void clearSpriteCache() {
        for (auto& entry : spriteTex) {
            if (entry.second.id) glDeleteTextures(1, &entry.second.id);
        }
        spriteTex.clear();
        spriteTexBytes = 0;
    }

    int firstBankOfCategory(int category) const {
        for (size_t i = 0; i < spriteBanks.size(); ++i) {
            if (spriteBanks[i].category == category) return static_cast<int>(i);
        }
        return -1;
    }

    int firstWidgetBank() const {
        for (size_t i = 0; i < spriteBanks.size(); ++i) {
            if (spriteBanks[i].category == kSpriteWidgets) return static_cast<int>(i);
        }
        return -1;
    }

    int activeSpriteBank() const {
        if (spriteTab == kSpriteWidgets) {
            if (spriteBankIndex >= 0 && spriteBankIndex < static_cast<int>(spriteBanks.size()) &&
                spriteBanks[static_cast<size_t>(spriteBankIndex)].category == kSpriteWidgets) {
                return spriteBankIndex;
            }
            return firstWidgetBank();
        }
        return firstBankOfCategory(spriteTab);
    }

    // LRU-backed 1x texture for one frame.
    GLuint spriteTexture(int bankIndex, int frameIndex, int& width, int& height) {
        width = height = 0;
        if (bankIndex < 0 || bankIndex >= static_cast<int>(spriteBanks.size())) return 0;
        uint64_t key = (static_cast<uint64_t>(bankIndex) << 32) | static_cast<uint32_t>(frameIndex);
        auto it = spriteTex.find(key);
        if (it != spriteTex.end()) {
            it->second.lastUse = ImGui::GetTime();
            width = it->second.width;
            height = it->second.height;
            return it->second.id;
        }
        SpriteBank& bank = spriteBanks[static_cast<size_t>(bankIndex)];
        RenderedSprite sprite = renderSpriteFrame(rom, bank.def, frameIndex);
        if (!sprite.ok) return 0;

        GLuint texture = 0;
        glGenTextures(1, &texture);
        glBindTexture(GL_TEXTURE_2D, texture);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
        glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
        glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, sprite.width, sprite.height, 0, GL_RGBA,
                     GL_UNSIGNED_BYTE, sprite.rgba.data());

        SpriteTexture entry;
        entry.id = texture;
        entry.lastUse = ImGui::GetTime();
        entry.width = sprite.width;
        entry.height = sprite.height;
        entry.bytes = sprite.rgba.size();
        spriteTex[key] = entry;
        spriteTexBytes += entry.bytes;
        // evict least recently used above ~24 MB
        while ((spriteTexBytes > 24u * 1024u * 1024u || spriteTex.size() > 512) &&
               spriteTex.size() > 1) {
            auto oldest = spriteTex.begin();
            for (auto iter = spriteTex.begin(); iter != spriteTex.end(); ++iter) {
                if (iter->second.lastUse < oldest->second.lastUse) oldest = iter;
            }
            glDeleteTextures(1, &oldest->second.id);
            spriteTexBytes -= oldest->second.bytes;
            spriteTex.erase(oldest);
        }
        width = sprite.width;
        height = sprite.height;
        return texture;
    }

    void drawSpriteGrid(int bankIndex, int count, int& selected, float cellSize) {
        int columns = std::max(1, static_cast<int>(ImGui::GetContentRegionAvail().x / (cellSize + 6)));
        int rows = (count + columns - 1) / columns;
        float cell = cellSize + 6.0f;
        ImGui::BeginChild("##grid", ImVec2(0, 0), ImGuiChildFlags_Borders);
        ImDrawList* draw = ImGui::GetWindowDrawList();
        ImGui::Dummy(ImVec2(columns * cell, rows * cell));
        ImVec2 origin = ImGui::GetItemRectMin();
        float scrollY = ImGui::GetScrollY();
        float viewH = ImGui::GetWindowHeight();
        int firstRow = std::max(0, static_cast<int>((scrollY - cellSize) / cell));
        int lastRow = std::min(rows - 1, static_cast<int>((scrollY + viewH) / cell) + 1);
        ImGuiIO& io = ImGui::GetIO();
        for (int row = firstRow; row <= lastRow; ++row) {
            for (int column = 0; column < columns; ++column) {
                int index = row * columns + column;
                if (index >= count) break;
                ImVec2 pos(origin.x + column * cell, origin.y + row * cell);
                ImVec2 end(pos.x + cellSize, pos.y + cellSize);
                bool hovered = io.MousePos.x >= pos.x && io.MousePos.x < end.x &&
                               io.MousePos.y >= pos.y && io.MousePos.y < end.y;
                if (hovered && ImGui::IsMouseClicked(ImGuiMouseButton_Left)) selected = index;
                draw->AddRectFilled(pos, end, index == selected ? IM_COL32(60, 90, 130, 255)
                                                                : IM_COL32(32, 34, 38, 255));
                int width = 0;
                int height = 0;
                GLuint texture = spriteTexture(bankIndex, index, width, height);
                if (texture && width > 0 && height > 0) {
                    float scale = std::min(cellSize / width, cellSize / height);
                    if (scale > 4.0f) scale = 4.0f;
                    ImVec2 size(width * scale, height * scale);
                    ImVec2 at(pos.x + (cellSize - size.x) * 0.5f, pos.y + (cellSize - size.y) * 0.5f);
                    draw->AddImage(static_cast<ImTextureID>(texture), at,
                                   ImVec2(at.x + size.x, at.y + size.y));
                }
                if (hovered) draw->AddRect(pos, end, IM_COL32(200, 220, 255, 255));
            }
        }
        ImGui::EndChild();
    }

    // Stage 10: the 26+ tile "pieces" (buildings, props) that sit right after the
    // map table. They are stored uncompressed, so editing is a plain u16 write.
    PieceTable pieceTable;
    bool piecesLoaded = false;
    int selectedPiece = 0;
    int pieceTilesetMap = 0;
    bool pieceAutoTileset = true;
    int pieceCellX = -1;
    int pieceCellY = -1;
    int pieceLayer = 1;
    GLuint pieceTexture = 0;
    MapImage pieceImage;
    char pieceMessage[160] = {0};

    void ensurePieces() {
        if (piecesLoaded) return;
        piecesLoaded = true;
        pieceTable = locatePieces(rom, table);
    }

    void rebuildPieceImage() {
        if (!pieceTable.found || selectedPiece < 0 ||
            selectedPiece >= static_cast<int>(pieceTable.entries.size())) {
            return;
        }
        // summer pieces (even) use map 0, winter pieces (odd) use map 1
        if (pieceAutoTileset) pieceTilesetMap = (selectedPiece % 2) ? 1 : 0;
        MapBlocks* tiles = blocksFor(pieceTilesetMap);
        if (!tiles) return;
        std::string error;
        MapImage image;
        if (!renderPiece(rom, pieceTable.entries[static_cast<size_t>(selectedPiece)], *tiles, bank,
                         image, error)) {
            std::snprintf(pieceMessage, sizeof(pieceMessage), "%s", error.c_str());
            return;
        }
        pieceImage = std::move(image);
        if (pieceTexture == 0) glGenTextures(1, &pieceTexture);
        glBindTexture(GL_TEXTURE_2D, pieceTexture);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_EDGE);
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_EDGE);
        glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
        glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, pieceImage.width, pieceImage.height, 0, GL_RGBA,
                     GL_UNSIGNED_BYTE, pieceImage.rgba.data());
    }

    void drawPieceWindow() {
        if (!showPieces) return;
        ensurePieces();
        ImGui::SetNextWindowSize(ImVec2(820, 700), ImGuiCond_FirstUseEver);
        if (!ImGui::Begin("地图零件", &showPieces)) {
            ImGui::End();
            return;
        }
        if (pieceTable.found &&
            (selectedPiece < 0 || selectedPiece >= static_cast<int>(pieceTable.entries.size()))) {
            selectedPiece = 0;
            pieceTexture = 0;
        }
        if (pieceTable.found && pieceTexture == 0) rebuildPieceImage();
        const bool selectedHasBlocks =
            pieceTable.found && selectedPiece < static_cast<int>(pieceTable.entries.size()) &&
            !pieceTable.entries[static_cast<size_t>(selectedPiece)].blocks.empty();
        if (!pieceTable.found) {
            ImGui::TextDisabled("未找到零件表（%s）", pieceTable.error.c_str());
            ImGui::End();
            return;
        }

        ImGui::BeginChild("##piecelist", ImVec2(170, 600), ImGuiChildFlags_Borders);
        for (size_t i = 0; i < pieceTable.entries.size(); ++i) {
            const MapPiece& piece = pieceTable.entries[i];
            ImGui::PushID(static_cast<int>(i));
            char label[64];
            std::snprintf(label, sizeof(label), "#%2zu %2ux%-2u", i, piece.width, piece.height);
            if (ImGui::Selectable(label, static_cast<int>(i) == selectedPiece)) {
                selectedPiece = static_cast<int>(i);
                pieceCellX = pieceCellY = -1;
                rebuildPieceImage();
            }
            ImGui::PopID();
        }
        ImGui::EndChild();

        ImGui::SameLine();
        ImGui::BeginChild("##piecebody", ImVec2(0, 600));
        if (!selectedHasBlocks) {
            ImGui::TextDisabled("该记录没有图块（只有遮罩），无法绘制");
        }
        if (selectedHasBlocks && pieceTexture != 0 && pieceImage.width > 0) {
            ImGui::Text("#%d  %ux%u 图块  (%dx%d px)", selectedPiece,
                        pieceTable.entries[static_cast<size_t>(selectedPiece)].width,
                        pieceTable.entries[static_cast<size_t>(selectedPiece)].height,
                        pieceImage.width, pieceImage.height);
            static int layoutMode = 0;
            const char* kModes[] = {"堆叠（下→上）", "堆叠（上→下）", "列优先", "行交错"};
            if (ImGui::Checkbox("按季节自动选素材", &pieceAutoTileset)) {
                pieceTexture = 0;
                rebuildPieceImage();
            }
            ImGui::SameLine();
            ImGui::SetNextItemWidth(120);
            if (ImGui::InputInt("素材集(map)", &pieceTilesetMap)) {
                pieceAutoTileset = false;
                pieceTilesetMap = std::clamp(pieceTilesetMap, 0,
                                             static_cast<int>(table.entries.size()) - 1);
                pieceTexture = 0;
                rebuildPieceImage();
            }
            ImGui::SameLine();
            ImGui::TextDisabled("夏季=0  冬季=1");
            ImGui::SetNextItemWidth(190);
            if (ImGui::Combo("排列方式", &layoutMode, kModes, 4)) {
                setPieceLayoutMode(layoutMode);
                pieceTexture = 0;
                rebuildPieceImage();
            }
            ImGui::TextDisabled("点一下图块即可选中");
            ImVec2 origin = ImGui::GetCursorScreenPos();
            const float scale = 2.0f;
            ImGui::Image(static_cast<ImTextureID>(static_cast<intptr_t>(pieceTexture)),
                         ImVec2(pieceImage.width * scale, pieceImage.height * scale));
            if (ImGui::IsItemHovered() && ImGui::IsMouseClicked(ImGuiMouseButton_Left)) {
                ImVec2 mouse = ImGui::GetIO().MousePos;
                const int cx = static_cast<int>((mouse.x - origin.x) / (8 * scale));
                const int cy = static_cast<int>((mouse.y - origin.y) / (8 * scale));
                const MapPiece& piece = pieceTable.entries[static_cast<size_t>(selectedPiece)];
                if (cx >= 0 && cy >= 0 && cx < piece.width && cy < piece.height) {
                    pieceCellX = cx;
                    pieceCellY = cy;
                    const std::vector<uint16_t> layer = readPieceBlock(rom, piece, pieceLayer);
                    const size_t at = static_cast<size_t>(cy) * piece.width + cx;
                    if (at < layer.size()) {
                        const TileInfo info = decodeTile(layer[at]);
                        pieceEditIndex = static_cast<int>(info.index);
                        pieceEditGroup = info.group;
                        pieceEditFlipH = info.flipH;
                        pieceEditFlipV = info.flipV;
                    }
                }
            }

            if (pieceCellX >= 0) {
                ImGui::Separator();
                ImGui::Text("格子 (%d, %d)", pieceCellX, pieceCellY);
                const MapPiece& sel = pieceTable.entries[static_cast<size_t>(selectedPiece)];
                for (int b = 0; b < static_cast<int>(sel.blocks.size()); ++b) {
                    if (b) ImGui::SameLine();
                    char label[16];
                    std::snprintf(label, sizeof(label), "块 %d", b + 1);
                    if (ImGui::RadioButton(label, &pieceLayer, b)) pieceLayer = b;
                }
                if (pieceLayer >= static_cast<int>(sel.blocks.size())) pieceLayer = 0;
                ImGui::SetNextItemWidth(120);
                if (ImGui::InputInt("瓦片索引", &pieceEditIndex)) {
                    pieceEditIndex = std::clamp(pieceEditIndex, 0, 1023);
                }
                ImGui::SetNextItemWidth(120);
                if (ImGui::InputInt("调色板组", &pieceEditGroup)) {
                    pieceEditGroup = std::clamp(pieceEditGroup, 0, 15);
                }
                ImGui::Checkbox("水平翻转", &pieceEditFlipH);
                ImGui::SameLine();
                ImGui::Checkbox("垂直翻转", &pieceEditFlipV);
                if (ImGui::Button("应用")) {
                    const uint16_t composed = static_cast<uint16_t>(
                        (pieceEditIndex & 0x3FF) | (pieceEditFlipH ? 0x400 : 0) |
                        (pieceEditFlipV ? 0x800 : 0) | ((pieceEditGroup & 0xF) << 12));
                    const MapPiece& piece = pieceTable.entries[static_cast<size_t>(selectedPiece)];
                    if (writePieceCell(rom, piece, pieceLayer, pieceCellX, pieceCellY, composed)) {
                        rebuildPieceImage();
                        pieceDirtyRom = true;
                        std::snprintf(pieceMessage, sizeof(pieceMessage), "格子已改成 0x%04X（未存盘）",
                                      composed);
                    } else {
                        std::snprintf(pieceMessage, sizeof(pieceMessage), "这个格子不可写");
                    }
                }
                ImGui::SameLine();
                ImGui::BeginDisabled(!pieceDirtyRom);
                if (ImGui::Button("保存到 ROM")) {
                    std::string error;
                    if (rom.save(rom.path(), error)) {
                        pieceDirtyRom = false;
                        std::snprintf(pieceMessage, sizeof(pieceMessage), "已保存到 %s",
                                      rom.fileName().c_str());
                    } else {
                        std::snprintf(pieceMessage, sizeof(pieceMessage), "写盘失败: %s",
                                      error.c_str());
                    }
                }
                ImGui::EndDisabled();
            }
            if (pieceMessage[0] != '\0') {
                ImGui::TextColored(ImVec4(0.95f, 0.85f, 0.45f, 1.0f), "%s", pieceMessage);
            }
        }
        ImGui::EndChild();
        ImGui::End();
    }

    void drawSpriteWindow() {
        if (!showSprites) return;
        ImGui::SetNextWindowSize(ImVec2(980, 720), ImGuiCond_FirstUseEver);
        if (!ImGui::Begin("精灵浏览器", &showSprites)) {
            ImGui::End();
            return;
        }
        if (spriteBanks.empty()) {
            ImGui::TextDisabled("未检测到精灵定义");
            ImGui::End();
            return;
        }

        if (ImGui::BeginTabBar("##spritetabs")) {
            char labels[kSpriteCategoryCount][48];
            for (int tab = 0; tab < kSpriteCategoryCount; ++tab) {
                int bank = firstBankOfCategory(tab);
                if (bank >= 0 && tab != kSpriteWidgets) {
                    std::snprintf(labels[tab], sizeof(labels[tab]), "%s (%u)", spriteCategoryName(tab),
                                  spriteBanks[static_cast<size_t>(bank)].def.counts[0]);
                } else {
                    std::snprintf(labels[tab], sizeof(labels[tab]), "%s", spriteCategoryName(tab));
                }
            }
            for (int tab = 0; tab < kSpriteCategoryCount; ++tab) {
                if (!ImGui::BeginTabItem(labels[tab])) continue;
                spriteTab = tab;
                ImGui::EndTabItem();
            }
            ImGui::EndTabBar();
        }

        int bankIndex = activeSpriteBank();
        if (bankIndex < 0) {
            ImGui::TextDisabled("该类别没有可用的精灵");
            ImGui::End();
            return;
        }
        const SpriteBank& bank = spriteBanks[static_cast<size_t>(bankIndex)];

        if (spriteTab == kSpriteWidgets) {
            ImGui::SetNextItemWidth(-1);
            if (ImGui::BeginCombo("##bank", bank.name.c_str())) {
                for (size_t i = 0; i < spriteBanks.size(); ++i) {
                    if (spriteBanks[i].category != kSpriteWidgets) continue;
                    char label[128];
                    std::snprintf(label, sizeof(label), "%-16s 0x%08X  %ux%u frames",
                                  spriteBanks[i].name.c_str(), spriteBanks[i].def.address,
                                  spriteBanks[i].def.counts[1], spriteBanks[i].def.counts[2]);
                    if (ImGui::Selectable(label, static_cast<int>(i) == spriteBankIndex)) {
                        spriteBankIndex = static_cast<int>(i);
                        spriteFrameSel = 0;
                        spriteAnimSel = 0;
                    }
                }
                ImGui::EndCombo();
            }
        }

        ImGui::Text("%s   0x%08X   动画 %u   帧 %u   OAM %u   图块 %u   调色板 %u", bank.name.c_str(),
                    bank.def.address, bank.def.counts[0], bank.def.counts[1], bank.def.counts[2],
                    bank.def.counts[3], bank.def.counts[4]);
        ImGui::Separator();

        float previewWidth = 260.0f;
        float listWidth = ImGui::GetContentRegionAvail().x - previewWidth - 10.0f;
        if (listWidth < 200.0f) listWidth = 200.0f;

        ImGui::BeginChild("##left", ImVec2(listWidth, 0));
        if (spriteTab == kSpriteCharacters) {
            // animations on the left, frames on a second tab
            if (ImGui::BeginTabBar("##chartabs")) {
                if (ImGui::BeginTabItem("动画")) {
                    ImGui::BeginChild("##animlist", ImVec2(0, -30));
                    ImGuiListClipper clipper;
                    clipper.Begin(bank.def.animCount());
                    while (clipper.Step()) {
                        for (int i = clipper.DisplayStart; i < clipper.DisplayEnd; ++i) {
                            uint16_t len = rom.u16(bank.def.pools[0] - kRomBase + i * 4);
                            uint16_t start = rom.u16(bank.def.pools[0] - kRomBase + i * 4 + 2);
                            char label[96];
                            std::snprintf(label, sizeof(label), "动画 %-4d  %u 帧  (ins %u)", i, len,
                                          start);
                            if (ImGui::Selectable(label, i == spriteAnimSel)) {
                                spriteAnimSel = i;
                                spritePlaying = false;
                                spriteAnimClock = 0.0;
                                SpriteAnimation anim = readAnimation(rom, bank.def, i);
                                if (anim.ok && !anim.frames.empty()) spriteFrameSel = anim.frames[0];
                            }
                        }
                    }
                    ImGui::EndChild();
                    ImGui::EndTabItem();
                }
                if (ImGui::BeginTabItem("帧")) {
                    drawSpriteGrid(bankIndex, bank.def.frameCount(), spriteFrameSel, 64.0f);
                    ImGui::EndTabItem();
                }
                ImGui::EndTabBar();
            }
        } else {
            drawSpriteGrid(bankIndex, bank.def.frameCount(), spriteFrameSel, 64.0f);
        }
        ImGui::EndChild();

        ImGui::SameLine();
        ImGui::BeginChild("##right", ImVec2(previewWidth, 0), ImGuiChildFlags_Borders);
        SpriteFrameInfo info;
        if (readFrameInfo(rom, bank.def, spriteFrameSel, info)) {
            ImGui::Text("帧 %d", spriteFrameSel);
            ImGui::TextDisabled("OAM %u+%u   图块 %u+%u", info.oamStart, info.oamLen, info.tileStart,
                                info.tileLen);
            ImGui::TextDisabled("调色板 %u+%u   旋转 %u+%u", info.colStart, info.colLen, info.affStart,
                                info.affLen);
        }
        int width = 0;
        int height = 0;
        GLuint texture = spriteTexture(bankIndex, spriteFrameSel, width, height);
        // Fixed anchor: the canvas is the union of all frames of the current
        // animation, so playing it does not make the sprite jump around.
        SpriteAnimation previewAnim;
        if (spriteTab == kSpriteCharacters) previewAnim = readAnimation(rom, bank.def, spriteAnimSel);
        int boxX0 = 0, boxY0 = 0, boxX1 = 0, boxY1 = 0;
        bool haveBox = spriteFrameBounds(rom, bank.def, spriteFrameSel, boxX0, boxY0, boxX1, boxY1);
        if (previewAnim.ok && previewAnim.frames.size() > 1) {
            for (uint16_t index : previewAnim.frames) {
                int fx0 = 0, fy0 = 0, fx1 = 0, fy1 = 0;
                if (!spriteFrameBounds(rom, bank.def, index, fx0, fy0, fx1, fy1)) continue;
                if (!haveBox) {
                    boxX0 = fx0; boxY0 = fy0; boxX1 = fx1; boxY1 = fy1; haveBox = true;
                } else {
                    boxX0 = std::min(boxX0, fx0);
                    boxY0 = std::min(boxY0, fy0);
                    boxX1 = std::max(boxX1, fx1);
                    boxY1 = std::max(boxY1, fy1);
                }
            }
        }
        int frameX0 = 0, frameY0 = 0, frameX1 = 0, frameY1 = 0;
        spriteFrameBounds(rom, bank.def, spriteFrameSel, frameX0, frameY0, frameX1, frameY1);

        if (texture && width > 0 && haveBox) {
            int boxWidth = std::max(1, boxX1 - boxX0);
            int boxHeight = std::max(1, boxY1 - boxY0);
            float scale = std::min(previewWidth / boxWidth, 380.0f / boxHeight);
            scale = std::max(1.0f, std::min(scale, 6.0f));
            if (scale > 1.0f) scale = std::floor(scale);
            static int debugCounter = 0;
            if (debugCounter++ % 120 == 0) {
            std::fprintf(stderr, "PREVIEW box=%dx%d frame=%dx%d tex=%dx%d scale=%.2f\n", boxWidth,
                         boxHeight, frameX1 - frameX0, frameY1 - frameY0, width, height, scale);
            }
            ImVec2 base = ImGui::GetCursorScreenPos();
            ImGui::Dummy(ImVec2(boxWidth * scale, boxHeight * scale));
            ImDrawList* draw = ImGui::GetWindowDrawList();
            float offsetX = (frameX0 - boxX0) * scale;
            float offsetY = (frameY0 - boxY0) * scale;
            draw->AddImage(static_cast<ImTextureID>(texture),
                           ImVec2(base.x + offsetX, base.y + offsetY),
                           ImVec2(base.x + offsetX + width * scale,
                                  base.y + offsetY + height * scale));
        } else {
            ImGui::TextDisabled("该帧没有可绘制内容");
        }

        if (spriteTab == kSpriteCharacters) {
            SpriteAnimation anim = readAnimation(rom, bank.def, spriteAnimSel);
            if (anim.ok && !anim.frames.empty()) {
                ImGui::Separator();
                if (ImGui::Button(spritePlaying ? "暂停" : "播放")) spritePlaying = !spritePlaying;
                ImGui::SameLine();
                if (ImGui::Button("重置")) {
                    spriteAnimClock = 0.0;
                    spriteFrameSel = anim.frames[0];
                }
                if (spritePlaying) {
                    spriteAnimClock += ImGui::GetIO().DeltaTime * 60.0;  // 60 units per second
                    double total = 0.0;
                    for (uint16_t time : anim.times) total += std::max<uint16_t>(time, 1);
                    if (total > 0.0) {
                        double cursor = std::fmod(spriteAnimClock, total);
                        double acc = 0.0;
                        for (size_t i = 0; i < anim.frames.size(); ++i) {
                            acc += std::max<uint16_t>(anim.times[i], 1);
                            if (cursor < acc) {
                                spriteFrameSel = anim.frames[i];
                                break;
                            }
                        }
                    }
                }
                char label[128];
                std::snprintf(label, sizeof(label), "动画 %d: %zu 帧", spriteAnimSel, anim.frames.size());
                ImGui::TextDisabled("%s", label);
            }
        }
        ImGui::EndChild();
        ImGui::End();
    }

    // ----------------------------------------------------------- schedules
    void loadSchedules() { scheduleGroups = parseSchedules(rom); }

    void reloadScripts() {
        scriptDb.load(rom, scripts);
        readableFor_ = -1;
        commandsFor_ = -1;
    }

    // Dropdown / picker widgets for the event editor (stage 7 section 1.2).
    bool drawActorCombo(const char* id, uint32_t& value) {
        bool changed = false;
        char preview[64];
        const char* name = cnActorName(value);
        if (name) {
            std::snprintf(preview, sizeof(preview), "%s (%u)", name, value);
        } else {
            std::snprintf(preview, sizeof(preview), "%u", value);
        }
        ImGui::SetNextItemWidth(180.0f);
        if (ImGui::BeginCombo(id, preview)) {
            for (const auto& entry : actorNameList()) {
                char label[64];
                std::snprintf(label, sizeof(label), "%s (%u)", entry.second.c_str(), entry.first);
                if (ImGui::Selectable(label, entry.first == value)) {
                    value = entry.first;
                    changed = true;
                }
            }
            ImGui::EndCombo();
        }
        return changed;
    }

    bool drawMapCombo(const char* id, uint32_t& value) {
        bool changed = false;
        char preview[96];
        std::snprintf(preview, sizeof(preview), "%u  %s", value, defaultMapName(static_cast<int>(value)));
        ImGui::SetNextItemWidth(200.0f);
        if (ImGui::BeginCombo(id, preview)) {
            int count = table.found ? static_cast<int>(table.entries.size()) : 66;
            for (int i = 0; i < count; ++i) {
                char label[96];
                std::snprintf(label, sizeof(label), "%d  %s", i, defaultMapName(i));
                if (ImGui::Selectable(label, static_cast<uint32_t>(i) == value)) {
                    value = static_cast<uint32_t>(i);
                    changed = true;
                }
            }
            ImGui::EndCombo();
        }
        return changed;
    }

    bool drawStringCombo(const char* id, const Script& script, uint32_t& value) {
        bool changed = false;
        char preview[128];
        const std::string* current = value < script.texts.size() ? &script.texts[value] : nullptr;
        std::snprintf(preview, sizeof(preview), "[%u] %s", value,
                      current ? current->c_str() : "<越界>");
        ImGui::SetNextItemWidth(320.0f);
        if (ImGui::BeginCombo(id, preview)) {
            for (size_t i = 0; i < script.texts.size(); ++i) {
                char label[160];
                std::snprintf(label, sizeof(label), "[%zu] %s", i, script.texts[i].c_str());
                if (ImGui::Selectable(label, i == value)) {
                    value = static_cast<uint32_t>(i);
                    changed = true;
                }
            }
            ImGui::EndCombo();
        }
        return changed;
    }

    bool drawFacingCombo(const char* id, uint32_t& value) {
        static const char* kNames[4] = {"0 下", "1 上", "2 左", "3 右"};
        bool changed = false;
        uint32_t clamped = value < 4 ? value : 0;
        ImGui::SetNextItemWidth(120.0f);
        if (ImGui::BeginCombo(id, value < 4 ? kNames[value] : "?")) {
            for (uint32_t i = 0; i < 4; ++i) {
                if (ImGui::Selectable(kNames[i], i == clamped)) {
                    value = i;
                    changed = true;
                }
            }
            ImGui::EndCombo();
        }
        return changed;
    }

    // Portrait picker: inline grid of thumbnails from the sprite browser cache.
    bool drawPortraitPicker(uint32_t& value) {
        bool changed = false;
        int portraitBank = firstBankOfCategory(kSpritePortraits);
        char label[64];
        std::snprintf(label, sizeof(label), portraitPickerOpen_ ? "收起立绘列表" : "选立绘 (%u)",
                      value);
        if (ImGui::Button(label)) portraitPickerOpen_ = !portraitPickerOpen_;
        if (!portraitPickerOpen_) return false;
        if (portraitBank < 0) {
            ImGui::TextDisabled("没有立绘数据");
            return false;
        }
        int count = spriteBanks[static_cast<size_t>(portraitBank)].def.frameCount();
        float cell = 52.0f;
        int columns = 10;
        ImGui::BeginChild("##portraitgrid", ImVec2(columns * cell + 8, 260.0f), ImGuiChildFlags_Borders);
        ImDrawList* draw = ImGui::GetWindowDrawList();
        int rows = (count + columns - 1) / columns;
        ImGui::Dummy(ImVec2(columns * cell, rows * cell));
        ImVec2 origin = ImGui::GetItemRectMin();
        float scrollY = ImGui::GetScrollY();
        float viewH = ImGui::GetWindowHeight();
        int firstRow = std::max(0, static_cast<int>((scrollY - cell) / cell));
        int lastRow = std::min(rows - 1, static_cast<int>((scrollY + viewH) / cell) + 1);
        ImGuiIO& io = ImGui::GetIO();
        for (int row = firstRow; row <= lastRow; ++row) {
            for (int column = 0; column < columns; ++column) {
                int index = row * columns + column;
                if (index >= count) break;
                ImVec2 pos(origin.x + column * cell, origin.y + row * cell);
                ImVec2 end(pos.x + cell - 3, pos.y + cell - 3);
                bool hovered = io.MousePos.x >= pos.x && io.MousePos.x < end.x &&
                               io.MousePos.y >= pos.y && io.MousePos.y < end.y;
                if (hovered && ImGui::IsMouseClicked(ImGuiMouseButton_Left)) {
                    value = static_cast<uint32_t>(index);
                    changed = true;
                }
                bool active = static_cast<uint32_t>(index) == value;
                draw->AddRectFilled(pos, end, active ? IM_COL32(60, 90, 130, 255)
                                                     : IM_COL32(30, 32, 36, 255));
                int width = 0;
                int height = 0;
                GLuint texture = spriteTexture(portraitBank, index, width, height);
                if (texture && width > 0) {
                    float scale = std::min((cell - 10) / width, 34.0f / height);
                    if (scale > 0.1f) {
                        ImVec2 size(width * scale, height * scale);
                        ImVec2 at(pos.x + 2, pos.y + 2);
                        draw->AddImage(static_cast<ImTextureID>(texture), at,
                                       ImVec2(at.x + size.x, at.y + size.y));
                    }
                }
                char tag[16];
                std::snprintf(tag, sizeof(tag), "%d", index);
                draw->AddText(ImVec2(pos.x + 3, pos.y + 36), IM_COL32(220, 225, 235, 255), tag);
                if (hovered) draw->AddRect(pos, end, IM_COL32(200, 220, 255, 255));
            }
        }
        ImGui::EndChild();
        return changed;
    }

    void drawEventCommands(const Script& script) {
        if (commandsFor_ != script.index) {
            commands_ = buildEventCommands(script);
            commandsFor_ = script.index;
            commandsDirty_ = false;
            commandSel_ = commands_.empty() ? -1 : 0;
            for (size_t a = 0; a < commands_.size() && a < 8; ++a) commandValues_[a] = 0;
            if (!commands_.empty()) {
                for (size_t a = 0; a < commands_[0].args.size() && a < 8; ++a) {
                    commandValues_[a] = commands_[0].args[a].value;
                }
            }
        }
        if (!ImGui::CollapsingHeader("事件指令（RPG Maker 风格）", ImGuiTreeNodeFlags_DefaultOpen)) {
            return;
        }
        float bodyHeight = ImGui::GetContentRegionAvail().y;
        if (commandsDirty_) {
            ImGui::TextColored(ImVec4(1.0f, 0.75f, 0.3f, 1.0f), "有未保存的修改");
            ImGui::SameLine();
            if (ImGui::Button("保存到 ROM")) showSaveConfirm_ = true;
            ImGui::SameLine();
            if (ImGui::Button("撤销全部修改")) {
                reloadScripts();
                commandsFor_ = -1;
                commandsDirty_ = false;
            }
            ImGui::SameLine();
            ImGui::TextDisabled("CODE %zu 字节（保存不改变长度）", script.code.size());
        }
        ImGui::BeginChild("##commands", ImVec2(0, bodyHeight * 0.34f), ImGuiChildFlags_Borders);
        for (size_t i = 0; i < commands_.size(); ++i) {
            const EventCommand& command = commands_[static_cast<size_t>(i)];
            ImGui::PushID(static_cast<int>(i));
            bool selected = static_cast<int>(i) == commandSel_;
            std::string label(static_cast<size_t>(command.depth) * 4, ' ');
            label += "◆ " + command.text;
            if (ImGui::Selectable(label.c_str(), selected)) {
                commandSel_ = static_cast<int>(i);
                for (int a = 0; a < 8; ++a) commandValues_[a] = 0;
                for (size_t a = 0; a < command.args.size() && a < 8; ++a) {
                    commandValues_[a] = command.args[a].value;
                }
                portraitPickerOpen_ = (command.kind == kCmdPortrait);
                commandText_[0] = 0;
                if (command.kind == kCmdText && !command.args.empty()) {
                    uint32_t textIndex = command.args[0].value;
                    const Script* current = scriptDb.at(selectedScript);
                    if (current && textIndex < current->texts.size()) {
                        std::snprintf(commandText_, sizeof(commandText_), "%s",
                                      current->texts[textIndex].c_str());
                    }
                }
            }
            for (const std::string& option : command.options) {
                ImGui::TextDisabled("     ▸ %s", option.c_str());
            }
            ImGui::PopID();
        }
        ImGui::EndChild();

        if (commandSel_ >= 0 && commandSel_ < static_cast<int>(commands_.size())) {
            EventCommand& command = commands_[static_cast<size_t>(commandSel_)];
            bool editableNow = command.editable && (!command.advancedOnly || advancedMode_);
            if (editableNow) {
                ImGui::Separator();
                ImGui::Text("编辑：%s", command.text.c_str());
                bool changed = false;
                int count = editableArgCount(command);
                for (int a = 0; a < count && a < 8; ++a) {
                    ImGui::PushID(a);
                    ImGui::AlignTextToFramePadding();
                    ImGui::TextUnformatted(editableArgName(command, a));
                    ImGui::SameLine();
                    uint32_t pick = commandValues_[a];
                    bool edited = false;
                    switch (argWidget(command, a)) {
                        case kArgActor: edited = drawActorCombo("##arg", pick); break;
                        case kArgPortrait: edited = drawPortraitPicker(pick); break;
                        case kArgMap: edited = drawMapCombo("##map", pick); break;
                        case kArgString: edited = drawStringCombo("##str", script, pick); break;
                        case kArgFacing: edited = drawFacingCombo("##face", pick); break;
                        default: {
                            ImGui::SetNextItemWidth(110.0f);
                            int value = static_cast<int>(commandValues_[a]);
                            char field[16];
                            std::snprintf(field, sizeof(field), "##arg%d", a);
                            if (ImGui::InputInt(field, &value, 1, 10)) {
                                if (value < 0) value = 0;
                                pick = static_cast<uint32_t>(value);
                                edited = true;
                            }
                            break;
                        }
                    }
                    if (edited) {
                        uint32_t maxValue = editableArgMax(command, a);
                        if (pick > maxValue) pick = maxValue;
                        commandValues_[a] = pick;
                        changed = true;
                    }
                    if (command.kind == kCmdText && a == 0) {
                        // keep the text box in sync with the chosen string
                        uint32_t index = commandValues_[0];
                        const Script* current = scriptDb.at(selectedScript);
                        if (current && index < current->texts.size()) {
                            std::snprintf(commandText_, sizeof(commandText_), "%s",
                                          current->texts[index].c_str());
                        }
                    }
                    if (a + 1 < count) ImGui::SameLine();
                    ImGui::PopID();
                }
                if (command.kind == kCmdText) {
                    ImGui::Spacing();
                    ImGui::TextUnformatted("文本内容");
                    ImGui::SetNextItemWidth(-120.0f);
                    ImGui::InputText("##textcontent", commandText_, sizeof(commandText_));
                    ImGui::SameLine();
                    if (ImGui::Button("应用文本")) {
                        Script* editable = scriptDb.mutableAt(selectedScript);
                        std::string error;
                        if (!editable) {
                            notify("没有选中脚本", "error");
                        } else if (!applyTextEdit(*editable, scriptDb, command, commandText_, error)) {
                            notify("文本未修改: " + error, "error");
                        } else {
                            commandsDirty_ = true;
                            commands_ = buildEventCommands(*editable);
                            readableFor_ = -1;
                            notify("文本已修改（保存后写入 ROM）", "info");
                        }
                    }
                    ImGui::TextDisabled("只能改短或等长（STR 块长度不变）");
                }

                if (changed) {
                    bool ok = true;
                    for (int a = 0; a < count; ++a) {
                        Script* mutableScript = scriptDb.mutableAt(selectedScript);
                        if (!mutableScript || !applyCommandEdit(*mutableScript, command, a, commandValues_[a])) ok = false;
                    }
                    if (ok) {
                        commandsDirty_ = true;
                        Script* mutableScript = scriptDb.mutableAt(selectedScript);
                        if (mutableScript) commands_ = buildEventCommands(*mutableScript);
                        readableFor_ = -1;
                    }
                }
            } else if (command.editable) {
                ImGui::TextDisabled("只读，需在「视图 → 高级模式」中开启");
            } else {
                ImGui::TextDisabled("该指令只读");
            }
        }
    }

    void drawScheduleWindow() {
        if (!showSchedules) return;
        ImGui::SetNextWindowSize(ImVec2(920, 640), ImGuiCond_FirstUseEver);
        if (!ImGui::Begin("角色日程", &showSchedules)) {
            ImGui::End();
            return;
        }
        if (scheduleGroups.empty()) {
            ImGui::TextDisabled("未找到日程数据");
            ImGui::End();
            return;
        }
        if (scheduleGroup < 0 || scheduleGroup >= static_cast<int>(scheduleGroups.size())) {
            scheduleGroup = 0;
        }
        // left: group + variant list
        ImGui::BeginChild("##schedleft", ImVec2(260, 0), ImGuiChildFlags_Borders);
        int pendingGroup = -1;
        for (size_t g = 0; g < scheduleGroups.size(); ++g) {
            int count = 0;
            for (const ScheduleVariant& variant : scheduleGroups[g].variants) {
                if (variant.present) ++count;
            }
            char label[96];
            std::snprintf(label, sizeof(label), "组 %zu   %d 个变体", g, count);
            if (ImGui::Selectable(label, static_cast<int>(g) == scheduleGroup)) {
                pendingGroup = static_cast<int>(g);
            }
        }
        // apply the new group *before* touching the variant: the old code kept a
        // reference to the previous group and indexed it with the reset variant (-1)
        if (pendingGroup >= 0 && pendingGroup != scheduleGroup) {
            scheduleGroup = pendingGroup;
            scheduleVariant = -1;
            scheduleEntrySel = -1;
        }
        const ScheduleGroup& group = scheduleGroups[static_cast<size_t>(scheduleGroup)];
        auto firstPresent = [](const ScheduleGroup& target) {
            for (size_t i = 0; i < target.variants.size(); ++i) {
                if (target.variants[i].present) return static_cast<int>(i);
            }
            return 0;
        };
        if (scheduleVariant < 0 || scheduleVariant >= static_cast<int>(group.variants.size()) ||
            !group.variants[static_cast<size_t>(scheduleVariant)].present) {
            scheduleVariant = firstPresent(group);
        }
        ImGui::Separator();
        for (size_t v = 0; v < group.variants.size(); ++v) {
            const ScheduleVariant& variant = group.variants[v];
            char label[96];
            if (!variant.present) {
                std::snprintf(label, sizeof(label), "变体 %zu   无", v);
            } else {
                std::snprintf(label, sizeof(label), "变体 %zu   %zu 条", v, variant.entries.size());
            }
            if (!variant.present) {
                ImGui::BeginDisabled();
                ImGui::Selectable(label, false);
                ImGui::EndDisabled();
                continue;
            }
            if (ImGui::Selectable(label, static_cast<int>(v) == scheduleVariant)) {
                scheduleVariant = static_cast<int>(v);
            }
        }
        ImGui::EndChild();
        ImGui::SameLine();

        ImGui::BeginChild("##schedright", ImVec2(0, 0), ImGuiChildFlags_Borders);
        if (group.variants.empty()) {
            ImGui::TextDisabled("该组没有变体数据");
            ImGui::EndChild();
            ImGui::End();
            return;
        }
        const ScheduleVariant& variant = group.variants[static_cast<size_t>(scheduleVariant)];
        ImGui::Text("组 %d / 变体 %d   0x%08X   %zu 条", scheduleGroup, scheduleVariant,
                    variant.address, variant.entries.size());
        ImGui::Separator();
        if (ImGui::BeginTable("##entries", 5,
                              ImGuiTableFlags_Borders | ImGuiTableFlags_RowBg |
                                  ImGuiTableFlags_ScrollY)) {
            ImGui::TableSetupColumn("时间", ImGuiTableColumnFlags_WidthFixed, 60.0f);
            ImGui::TableSetupColumn("位置", ImGuiTableColumnFlags_WidthFixed, 110.0f);
            ImGui::TableSetupColumn("脚本", ImGuiTableColumnFlags_WidthFixed, 110.0f);
            ImGui::TableSetupColumn("路径点", ImGuiTableColumnFlags_WidthFixed, 60.0f);
            ImGui::TableSetupColumn("标志", ImGuiTableColumnFlags_WidthFixed, 80.0f);
            ImGui::TableHeadersRow();
            for (size_t i = 0; i < variant.entries.size(); ++i) {
                const ScheduleEntry& entry = variant.entries[i];
                ScheduleScript script;
                readScheduleScript(rom, entry.script, script);
                ImGui::TableNextRow();
                ImGui::TableNextColumn();
                bool selectedRow = static_cast<int>(i) == scheduleEntrySel;
                if (ImGui::Selectable(scheduleTimeLabel(entry.time).c_str(), selectedRow,
                                      ImGuiSelectableFlags_SpanAllColumns)) {
                    scheduleEntrySel = static_cast<int>(i);
                }
                ImGui::TableNextColumn();
                ImGui::Text("(%u, %u)", script.x, script.y);
                ImGui::TableNextColumn();
                ImGui::Text("0x%X", entry.script);
                ImGui::TableNextColumn();
                ImGui::Text("%u", script.pointCount);
                ImGui::TableNextColumn();
                ImGui::Text("A%02X B%02X", script.flagsA, script.flagsB);
            }
            ImGui::EndTable();
        }
        ImGui::EndChild();
        ImGui::End();
    }

    static std::string hexPart(uint32_t value) {
        char buffer[16];
        std::snprintf(buffer, sizeof(buffer), "%03X", value);
        return buffer;
    }

    static std::string opcodeText(uint8_t opcode) {
        static const char* kNames[0x25] = {
            "nop",   "equ",   "addequ", "subequ", "mulequ", "divequ", "modequ", "add",
            "sub",   "mul",   "div",    "mod",    "and",    "or",     "inc",    "dec",
            "neg",   "not",   "cmp",    "pushm",  "popm",   "dup",    "pop",    "push",
            "b",     "blt",   "ble",    "beq",    "bne",    "bge",    "bgt",    "bi",
            "end",   "call",  "push16", "push8",  "select",
        };
        if (opcode <= 0x24) return kNames[opcode];
        char buffer[8];
        std::snprintf(buffer, sizeof(buffer), "?%02X", opcode);
        return buffer;
    }

    static std::string tupleText(const std::vector<uint32_t>& values) {
        if (values.empty()) return "()";
        std::string out = "(";
        for (size_t i = 0; i < values.size(); ++i) {
            if (i) out += ", ";
            out += std::to_string(values[i]);
        }
        out += ")";
        return out;
    }

    static const CallSite* findCall(const Script& script, uint32_t offset) {
        for (const CallSite& call : script.calls) {
            if (call.offset == offset) return &call;
        }
        return nullptr;
    }

    void drawDisassembly() {
        if (!showDisasm) return;
        ImGui::SetNextWindowSize(ImVec2(920, 720), ImGuiCond_FirstUseEver);
        if (!ImGui::Begin("脚本详情", &showDisasm)) {
            ImGui::End();
            return;
        }
        const Script* script = scriptDb.at(selectedScript);
        if (!script) {
            ImGui::TextDisabled("未选择脚本（在事件列表里点击一条，或在格子详情里点\u201c查看反汇编\u201d）");
            ImGui::End();
            return;
        }
        if (readableFor_ != selectedScript) {
            readable_ = renderReadable(*script);
            readableFor_ = selectedScript;
            highlightOffset_ = 0xFFFFFFFFu;
        }

        ImGui::Text("#%d   事件 0x%04X   %s   CODE %zu 字节", script->index, script->eventId,
                    formatAddress(script->address).c_str(), script->code.size());
        if (script->setMap.present) {
            char spawn[64];
            std::snprintf(spawn, sizeof(spawn), "(%d, %d)", script->setMap.x, script->setMap.y);
            ImGui::TextColored(ImVec4(0.55f, 0.85f, 1.0f, 1.0f), "切图: location %d %s",
                               script->setMap.location,
                               setMapText(script->setMap.location, spawn).c_str());
        }
        if (script->truncated) {
            ImGui::TextColored(ImVec4(1.0f, 0.5f, 0.5f, 1.0f), "警告：字节码在末尾被截断");
        }

        // in-place byte patch: same length only, ideal for neutralising a guard
        ImGui::Separator();
        ImGui::TextUnformatted("字节补丁（原地，长度不变）");
        ImGui::SetNextItemWidth(90);
        ImGui::InputInt("偏移", &patchOffset_);
        // decode the instruction that covers the offset so a wrong byte is obvious
        {
            const int sizes[0x25] = {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,5,5,1,1,5,
                                     5,5,5,5,5,5,5,1,1,5,3,2,5};
            int position = 0;
            const char* info = "偏移超出代码范围";
            static char line[96];
            while (position < static_cast<int>(script->code.size())) {
                const int size = sizes[script->code[static_cast<size_t>(position)] & 0x7F];
                if (patchOffset_ >= position && patchOffset_ < position + size) {
                    const unsigned op = script->code[static_cast<size_t>(position)] & 0x7F;
                    if (patchOffset_ == position) {
                        std::snprintf(line, sizeof(line),
                                      "⚠ 这是指令 %s 的操作码字节（起始 %d）—— 改它会把指令变成别的指令",
                                      opcodeText(static_cast<uint8_t>(op)).c_str(), position);
                    } else {
                        std::snprintf(line, sizeof(line), "是指令 %s 的操作数（起始 %d，长度 %d）",
                                      opcodeText(static_cast<uint8_t>(op)).c_str(), position, size);
                    }
                    info = line;
                    break;
                }
                position += size;
            }
            ImGui::SameLine();
            ImGui::TextDisabled("%s", info);
        }
        ImGui::SameLine();
        ImGui::SetNextItemWidth(90);
        ImGui::InputInt("新值", &patchValue_, 0, 0, ImGuiInputTextFlags_CharsHexadecimal);
        ImGui::SameLine();
        if (ImGui::Button("应用补丁")) {
            Script* target = scriptDb.mutableAt(script->index);
            if (target && target->ok && patchOffset_ >= 0 &&
                patchOffset_ < static_cast<int>(target->code.size())) {
                patchBefore_ = target->code[static_cast<size_t>(patchOffset_)];
                target->code[static_cast<size_t>(patchOffset_)] = static_cast<uint8_t>(patchValue_);
                std::string saveError;
                if (saveScriptToRom(rom, rom.path(), *target, saveError)) {
                    std::snprintf(patchMessage_, sizeof(patchMessage_),
                                  "code[%d]: 0x%02X -> 0x%02X 已保存", patchOffset_, patchBefore_,
                                  patchValue_ & 0xFF);
                    readable_ = renderReadable(*target);
                    readableFor_ = selectedScript;
                } else {
                    std::snprintf(patchMessage_, sizeof(patchMessage_), "保存失败: %s",
                                  saveError.c_str());
                }
            } else {
                std::snprintf(patchMessage_, sizeof(patchMessage_), "偏移超出范围");
            }
        }
        ImGui::SameLine();
        ImGui::TextDisabled("常改 push8 的立即数来禁用某个检查，例如 offset+1");
        if (patchMessage_[0] != '\0') {
            ImGui::TextColored(ImVec4(0.95f, 0.85f, 0.45f, 1.0f), "%s", patchMessage_);
        }
        ImGui::Separator();
        ImGui::Separator();

        float bodyHeight = ImGui::GetContentRegionAvail().y - 6.0f;
        if (bodyHeight < 240.0f) bodyHeight = 240.0f;
        drawEventCommands(*script);

        if (ImGui::CollapsingHeader("伪代码", ImGuiTreeNodeFlags_DefaultOpen)) {
            ImGui::BeginChild("##readable_list", ImVec2(0, bodyHeight * 0.50f), ImGuiChildFlags_Borders);
            for (const ReadableLine& line : readable_.lines) {
                ImGui::PushID(static_cast<int>(line.offset) * 8 + line.kind);
                std::string text(static_cast<size_t>(line.indent) * 4, ' ');
                text += line.text;
                bool selected = (line.offset == highlightOffset_);
                if (line.kind == ReadableLine::Condition) {
                    ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.95f, 0.85f, 0.55f, 1.0f));
                } else if (line.kind == ReadableLine::Branch) {
                    ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.85f, 0.7f, 0.7f, 1.0f));
                } else if (line.kind == ReadableLine::Comment) {
                    ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.65f, 0.65f, 0.7f, 1.0f));
                }
                if (ImGui::Selectable(text.c_str(), selected)) highlightOffset_ = line.offset;
                if (line.kind == ReadableLine::Condition || line.kind == ReadableLine::Branch ||
                    line.kind == ReadableLine::Comment) {
                    ImGui::PopStyleColor();
                }
                ImGui::PopID();
            }
            ImGui::EndChild();
        }

        if (!readable_.dialogue.empty() &&
            ImGui::CollapsingHeader("剧本", ImGuiTreeNodeFlags_DefaultOpen)) {
            ImGui::BeginChild("##dialogue_list", ImVec2(0, bodyHeight * 0.22f), ImGuiChildFlags_Borders);
            int portraitBank = firstBankOfCategory(kSpritePortraits);
            for (const DialogueLine& line : readable_.dialogue) {
                ImGui::PushID(static_cast<int>(line.offset));
                if (portraitBank >= 0 && line.portrait >= 0) {
                    int width = 0;
                    int height = 0;
                    GLuint texture = spriteTexture(portraitBank, line.portrait, width, height);
                    if (texture && height > 0) {
                        float scale = 54.0f / height;
                        if (scale > 1.0f) scale = std::floor(scale);
                        ImGui::Image(static_cast<ImTextureID>(texture),
                                     ImVec2(width * scale, height * scale));
                        if (ImGui::IsItemClicked()) {
                            showSprites = true;
                            spriteTab = kSpritePortraits;
                            spriteFrameSel = line.portrait;
                        }
                        ImGui::SameLine();
                    }
                }
                char head[64];
                std::snprintf(head, sizeof(head), "[%d/%d] ", line.speaker, line.portrait);
                ImGui::TextWrapped("%s%s", head, line.text.c_str());
                ImGui::PopID();
            }
            ImGui::EndChild();
        }

        if (ImGui::CollapsingHeader("反汇编")) {
            std::vector<DecodedIns> decoded = decodeInstructions(script->code);
            ImGui::BeginChild("##asm_list", ImVec2(0, bodyHeight * 0.42f), ImGuiChildFlags_Borders);
            char label[320];
            for (const DecodedIns& ins : decoded) {
                const char* name = nullptr;
                std::string payload;
                switch (ins.op) {
                    case 0x21: {
                        name = cnFuncName(ins.operand);
                        payload = "call 0x" + hexPart(ins.operand) + " " + (name ? name : "?");
                        const CallSite* call = findCall(*script, ins.offset);
                        if (call && !call->args.empty()) payload += " " + tupleText(call->args);
                        break;
                    }
                    case 0x22: payload = "push16 " + std::to_string(ins.operand); break;
                    case 0x23: payload = "push8  " + std::to_string(ins.operand); break;
                    case 0x13: payload = "pushm  mem[" + std::to_string(ins.operand) + "]"; break;
                    case 0x14: payload = "popm   mem[" + std::to_string(ins.operand) + "]"; break;
                    case 0x17: payload = "push   " + std::to_string(ins.operand); break;
                    case 0x24: payload = "select " + std::to_string(ins.operand); break;
                    case 0x18:
                    case 0x19:
                    case 0x1A:
                    case 0x1B:
                    case 0x1C:
                    case 0x1D:
                    case 0x1E:
                        payload = opcodeText(ins.op) + " " + std::to_string(ins.operand);
                        break;
                    default: payload = opcodeText(ins.op); break;
                }
                if (ins.relative) payload += " *";
                std::snprintf(label, sizeof(label), "%6u  %s", ins.offset, payload.c_str());
                bool isHighlight = (ins.offset == highlightOffset_);
                if (isHighlight) ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(1.0f, 0.85f, 0.35f, 1.0f));
                ImGui::PushID(static_cast<int>(ins.offset));
                if (ImGui::Selectable(label, isHighlight)) highlightOffset_ = ins.offset;
                ImGui::PopID();
                if (isHighlight) ImGui::PopStyleColor();
            }
            ImGui::EndChild();
        }
        ImGui::End();
    }


    void drawAdvancedWarning() {
        if (advancedWarnPending_) {
            ImGui::OpenPopup("启用高级模式");
            advancedWarnPending_ = false;
            advancedWarnOpen_ = true;
        }
        ImVec2 viewport = ImGui::GetMainViewport()->Pos;
        ImGui::SetNextWindowPos(ImVec2(viewport.x + 420, viewport.y + 220), ImGuiCond_Appearing);
        if (!ImGui::BeginPopupModal("启用高级模式", nullptr, ImGuiWindowFlags_AlwaysAutoResize)) {
            return;
        }
        ImGui::TextColored(ImVec4(1.0f, 0.6f, 0.4f, 1.0f),
                           "修改未命名指令可能导致游戏崩溃或存档损坏。");
        ImGui::TextDisabled("仅建议在理解指令语义时使用。");
        ImGui::Spacing();
        if (ImGui::Button("我了解，启用", ImVec2(140, 0))) {
            advancedMode_ = true;
            advancedWarned_ = true;
            advancedWarnOpen_ = false;
            ImGui::CloseCurrentPopup();
        }
        ImGui::SameLine();
        if (ImGui::Button("取消", ImVec2(100, 0))) {
            advancedWarnOpen_ = false;
            ImGui::CloseCurrentPopup();
        }
        ImGui::EndPopup();
    }

    void drawSaveConfirm() {
        if (showSaveConfirm_) {
            ImGui::OpenPopup("保存事件脚本");
            showSaveConfirm_ = false;
        }
        ImVec2 viewport = ImGui::GetMainViewport()->Pos;
        ImGui::SetNextWindowPos(ImVec2(viewport.x + 380, viewport.y + 140), ImGuiCond_Appearing);
        if (!ImGui::BeginPopupModal("保存事件脚本", nullptr, ImGuiWindowFlags_AlwaysAutoResize)) return;

        const Script* script = scriptDb.at(selectedScript);
        if (!script) {
            ImGui::TextDisabled("没有选中脚本");
            if (ImGui::Button("关闭")) ImGui::CloseCurrentPopup();
            ImGui::EndPopup();
            return;
        }
        ImGui::Text("当前事件: #%d  0x%08X", script->index, script->address);
        ImGui::Separator();
        ImGui::Text("CODE : %zu 字节", script->code.size());
        ImGui::Text("STR  : %s", script->hasStr ? "有文本块" : "无文本块");
        ImGui::Spacing();
        ImGui::TextColored(ImVec4(1.0f, 0.8f, 0.4f, 1.0f),
                           "保存会就地覆盖 ROM 中的这段字节码（长度不变）。");
        ImGui::TextDisabled("原 ROM 会自动备份为 .bak");
        ImGui::Spacing();
        if (ImGui::Button("保存", ImVec2(120, 0))) {
            std::string error;
            if (!validateScriptCode(*script, error)) {
                notify("校验失败: " + error, "error");
            } else if (!saveScriptToRom(rom, rom.path(), *script, error)) {
                notify("保存失败: " + error, "error");
            } else {
                commandsDirty_ = false;
                notify("已保存到 ROM（原文件备份为 .bak）", "info");
            }
            ImGui::CloseCurrentPopup();
        }
        ImGui::SameLine();
        if (ImGui::Button("取消", ImVec2(120, 0))) ImGui::CloseCurrentPopup();
        ImGui::EndPopup();
    }

    void drawDialogs() {
        if (showAbout) {
            ImGui::OpenPopup("关于");
            showAbout = false;
        }
        if (ImGui::BeginPopupModal("关于", nullptr, ImGuiWindowFlags_AlwaysAutoResize)) {
            if (ImGui::IsKeyPressed(ImGuiKey_Escape, false)) ImGui::CloseCurrentPopup();
            ImGui::TextUnformatted("Harvest Moon FOTM 地图编辑器");
            ImGui::Separator();
            ImGui::TextDisabled("C++17 / Dear ImGui / GLFW / OpenGL3");
            ImGui::TextDisabled("解压算法移植自 ref/fomt/tools/scripts/decompress.py");
            ImGui::Spacing();
            ImGui::TextUnformatted("快捷键: 滚轮缩放 / 中键或右键拖拽平移 / 双击格子查看详情 / F 适应窗口");
            ImGui::Spacing();
            if (ImGui::Button("确定", ImVec2(120, 0))) ImGui::CloseCurrentPopup();
            ImGui::EndPopup();
        }

        if (showScriptInfo) {
            ImGui::OpenPopup("脚本表");
            showScriptInfo = false;
        }
        if (ImGui::BeginPopupModal("脚本表", nullptr, ImGuiWindowFlags_AlwaysAutoResize)) {
            if (ImGui::IsKeyPressed(ImGuiKey_Escape, false)) ImGui::CloseCurrentPopup();
            if (scripts.found) {
                ImGui::Text("脚本表: %s", formatAddress(scripts.table).c_str());
                ImGui::Text("条目数: %d", scripts.count);
                ImGui::Text("检测方式: %s", scripts.source.c_str());
                ImGui::TextDisabled("scriptPtr = readU32(table + (eventId/2)*4)");
            } else {
                ImGui::TextUnformatted("未找到脚本表");
                ImGui::TextDisabled("%s", scripts.error.c_str());
            }
            if (ImGui::Button("确定", ImVec2(120, 0))) ImGui::CloseCurrentPopup();
            ImGui::EndPopup();
        }

        if (showAddressPopup) {
            ImGui::OpenPopup("手动输入表地址");
            showAddressPopup = false;
        }
        if (ImGui::BeginPopupModal("手动输入表地址", nullptr, ImGuiWindowFlags_AlwaysAutoResize)) {
            if (ImGui::IsKeyPressed(ImGuiKey_Escape, false)) ImGui::CloseCurrentPopup();
            ImGui::TextUnformatted("十六进制地址，例如 08105A24");
            ImGui::SetNextItemWidth(220);
            ImGui::InputText("##address", addressInput, sizeof(addressInput));
            if (ImGui::Button("确定", ImVec2(110, 0))) {
                char* end = nullptr;
                unsigned long parsed = std::strtoul(addressInput, &end, 16);
                uint32_t address = static_cast<uint32_t>(parsed);
                if (address < kRomBase) address += kRomBase;
                MapTable manual = mapTableAt(rom, address);
                if (manual.found) {
                    table = manual;
                    cache.assign(table.entries.size(), MapBlocks{});
                    cacheTried.assign(table.entries.size(), false);
                    names.resize(table.entries.size());
                    selected = 0;
                    imageDirty = true;
                    writeConfig();
                    notify("使用手动表地址 " + formatAddress(table.base) + "，共 " +
                               std::to_string(table.entries.size()) + " 条",
                           "ok");
                } else {
                    notify("该地址没有有效地图表: " + manual.error, "error");
                }
                ImGui::CloseCurrentPopup();
            }
            ImGui::SameLine();
            if (ImGui::Button("取消", ImVec2(110, 0))) ImGui::CloseCurrentPopup();
            ImGui::EndPopup();
        }

        if (renamePopup) {
            ImGui::OpenPopup("重命名地图");
            renamePopup = false;
        }
        if (ImGui::BeginPopupModal("重命名地图", nullptr, ImGuiWindowFlags_AlwaysAutoResize)) {
            if (ImGui::IsKeyPressed(ImGuiKey_Escape, false)) ImGui::CloseCurrentPopup();
            ImGui::Text("地图 id %d", renameTarget);
            ImGui::SetNextItemWidth(320);
            if (ImGui::IsWindowAppearing()) ImGui::SetKeyboardFocusHere();
            bool submitted = ImGui::InputText("##name", renameBuffer, sizeof(renameBuffer),
                                              ImGuiInputTextFlags_EnterReturnsTrue);
            if (submitted || ImGui::Button("保存", ImVec2(110, 0))) {
                if (renameTarget >= 0 && renameTarget < static_cast<int>(names.size())) {
                    names[static_cast<size_t>(renameTarget)] = renameBuffer;
                    saveNames();
                }
                ImGui::CloseCurrentPopup();
            }
            ImGui::SameLine();
            if (ImGui::Button("取消", ImVec2(110, 0))) ImGui::CloseCurrentPopup();
            ImGui::EndPopup();
        }
    }

    void drawWelcome() {
        ImGui::SetCursorPos(ImVec2(ImGui::GetWindowWidth() * 0.5f - 120, 120));
        ImGui::BeginGroup();
        ImGui::TextUnformatted("未打开 ROM");
        ImGui::Spacing();
        if (ImGui::Button("打开 ROM...", ImVec2(240, 34))) openRomDialog();
        ImGui::Spacing();
        ImGui::TextDisabled("也可以把 .gba 文件拖进窗口");
        ImGui::EndGroup();
    }

    void handleShortcuts() {
        ImGuiIO& io = ImGui::GetIO();
        if (io.WantTextInput) return;
        if (io.KeyCtrl && ImGui::IsKeyPressed(ImGuiKey_O, false)) openRomDialog();
        if (io.KeyCtrl && ImGui::IsKeyPressed(ImGuiKey_S, false) && image.width > 0) exportPngDialog();
        if (ImGui::IsKeyPressed(ImGuiKey_F5, false) && hasRom) loadRom(rom.path());
        if (ImGui::IsKeyPressed(ImGuiKey_F, false)) fitPending = true;
    }

    void frame() {
        if (openInspectOnLoad[0] >= 0 && openInspectOnLoad[1] >= 0 && hasRom && table.found) {
            if (++pendingInspectFrames > 3) {
                openInspect(openInspectOnLoad[0], openInspectOnLoad[1]);
                openInspectOnLoad[0] = openInspectOnLoad[1] = -1;
            }
        }
        ImGui::SetNextWindowPos(ImGui::GetMainViewport()->Pos);
        ImGui::SetNextWindowSize(ImGui::GetMainViewport()->Size);
        ImGui::Begin("##root", nullptr,
                     ImGuiWindowFlags_NoTitleBar | ImGuiWindowFlags_NoResize |
                         ImGuiWindowFlags_NoMove | ImGuiWindowFlags_NoCollapse |
                         ImGuiWindowFlags_NoBringToFrontOnFocus | ImGuiWindowFlags_MenuBar |
                         ImGuiWindowFlags_NoSavedSettings);

        drawMenuBar();

        if (!g_droppedPath.empty()) {
            loadRom(g_droppedPath);
            g_droppedPath.clear();
        }
        handleShortcuts();
        stepDecompressAll(4);

        ImVec2 available = ImGui::GetContentRegionAvail();
        const float spacing = ImGui::GetStyle().ItemSpacing.y;
        const float sidebarWidth = 268.0f;
        const float bottomHeight = 46.0f;
        const float statusHeight = 26.0f;
        const float contentHeight =
            available.y - bottomHeight - statusHeight - spacing * 2.0f;
        const float canvasWidth = available.x - sidebarWidth - ImGui::GetStyle().ItemSpacing.x;

        if (!hasRom) {
            drawWelcome();
        } else {
            drawSidebar(sidebarWidth, contentHeight);
            ImGui::SameLine();
            drawCanvas(canvasWidth, contentHeight);
            drawBottomBar(available.x, bottomHeight);
            drawStatusBar(statusHeight);
        }

        drawInspectPopup();
        drawSaveConfirm();
        drawAdvancedWarning();
        drawDisassembly();
        drawPieceWindow();
        drawSpriteWindow();
        drawScheduleWindow();
        drawTileWindow();
        drawDialogs();
        ImGui::End();
    }
};

void applyStyle() {
    ImGuiStyle& style = ImGui::GetStyle();
    ImGui::StyleColorsDark();
    style.WindowRounding = 0.0f;
    style.ChildRounding = 4.0f;
    style.FrameRounding = 4.0f;
    style.GrabRounding = 4.0f;
    style.WindowPadding = ImVec2(8, 8);
    style.FramePadding = ImVec2(8, 4);
    style.ItemSpacing = ImVec2(8, 6);
    ImVec4* colours = style.Colors;
    colours[ImGuiCol_WindowBg] = ImVec4(0.10f, 0.11f, 0.13f, 1.00f);
    colours[ImGuiCol_ChildBg] = ImVec4(0.13f, 0.14f, 0.16f, 1.00f);
    colours[ImGuiCol_FrameBg] = ImVec4(0.18f, 0.19f, 0.22f, 1.00f);
    colours[ImGuiCol_Header] = ImVec4(0.24f, 0.42f, 0.62f, 1.00f);
    colours[ImGuiCol_Button] = ImVec4(0.22f, 0.25f, 0.31f, 1.00f);
    colours[ImGuiCol_ButtonHovered] = ImVec4(0.30f, 0.36f, 0.45f, 1.00f);
}

void loadFonts() {
    ImGuiIO& io = ImGui::GetIO();
    ImFontConfig config;
    config.FontNo = 0;
    config.OversampleH = 1;
    config.OversampleV = 1;
    config.PixelSnapH = true;
    // ChineseFull plus the CJK compatibility block (the OCR table uses ㎎ and friends).
    static const ImWchar kRanges[] = {
        0x0020, 0x00FF,  // Latin
        0x2000, 0x206F,  // General punctuation
        0x2190, 0x21FF,  // Arrows (→)
        0x25A0, 0x25FF,  // Geometric shapes (◆ ▸)
        0x3000, 0x30FF,  // CJK symbols, Hiragana, Katakana
        0x31F0, 0x31FF,  // Katakana extensions
        0x3300, 0x33FF,  // CJK compatibility
        0xFF00, 0xFFEF,  // Half-width forms
        0xFFFD, 0xFFFD,
        0x4E00, 0x9FAF,  // CJK ideographs
        0,
    };
    const char* candidates[] = {
        "C:/Windows/Fonts/msyh.ttc",
        "C:/Windows/Fonts/msyh.ttf",
        "C:/Windows/Fonts/simhei.ttf",
        "C:/Windows/Fonts/msjh.ttc",
        "C:/Windows/Fonts/Deng.ttf",
        "C:/Windows/Fonts/simsun.ttc",
    };
    for (const char* path : candidates) {
        if (!fileExists(path)) continue;
        if (io.Fonts->AddFontFromFileTTF(path, 17.0f, &config, kRanges) != nullptr) {
            return;
        }
    }
    io.Fonts->AddFontDefault();
}

}  // namespace

int runGui(int argc, char** argv) {
    glfwSetErrorCallback([](int code, const char* description) {
        std::fprintf(stderr, "glfw error %d: %s\n", code, description);
    });
    if (!glfwInit()) {
        std::fprintf(stderr, "glfwInit failed\n");
        return 1;
    }
    glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
    glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 0);
    g_window = glfwCreateWindow(1420, 880, "Harvest Moon FOTM 地图编辑器", nullptr, nullptr);
    if (!g_window) {
        glfwTerminate();
        std::fprintf(stderr, "cannot create window\n");
        return 1;
    }
    glfwMakeContextCurrent(g_window);
    glfwSwapInterval(1);
    glfwSetDropCallback(g_window, dropCallback);

    IMGUI_CHECKVERSION();
    ImGui::CreateContext();
    ImGuiIO& io = ImGui::GetIO();
    io.ConfigFlags |= ImGuiConfigFlags_NavEnableKeyboard;
    io.IniFilename = nullptr;  // keep the working directory clean
    applyStyle();
    loadFonts();

    ImGui_ImplGlfw_InitForOpenGL(g_window, true);
    ImGui_ImplOpenGL3_Init("#version 130");

    App app;
    for (int i = 1; i < argc; ++i) {
        if (std::strcmp(argv[i], "--sprites") == 0) app.openSpritesOnLoad = true;
        if (std::strcmp(argv[i], "--schedules") == 0) app.openSchedulesOnLoad = true;
        if (std::strcmp(argv[i], "--tiles") == 0) app.openTilesOnLoad = true;
        if (std::strcmp(argv[i], "--pieces") == 0) app.openPiecesOnLoad = true;
        if (std::strcmp(argv[i], "--sched-group") == 0 && i + 1 < argc) {
            app.scheduleGroupOnLoad = std::atoi(argv[i + 1]);
            ++i;
        }
        if (std::strcmp(argv[i], "--script") == 0 && i + 1 < argc) {
            app.openScriptOnLoad = std::atoi(argv[i + 1]);
            ++i;
        }
        if (std::strcmp(argv[i], "--cell") == 0 && i + 2 < argc) {
            app.openInspectOnLoad[0] = std::atoi(argv[i + 1]);
            app.openInspectOnLoad[1] = std::atoi(argv[i + 2]);
            i += 2;
        }
    }
    if (argc > 1 && argv[1][0] != '-') {
        app.loadRom(argv[1]);
    }

    while (!glfwWindowShouldClose(g_window)) {
        glfwPollEvents();
        ImGui_ImplOpenGL3_NewFrame();
        ImGui_ImplGlfw_NewFrame();
        ImGui::NewFrame();

        app.frame();

        ImGui::Render();
        int width = 0, height = 0;
        glfwGetFramebufferSize(g_window, &width, &height);
        glViewport(0, 0, width, height);
        glClearColor(0.07f, 0.08f, 0.09f, 1.0f);
        glClear(GL_COLOR_BUFFER_BIT);
        ImGui_ImplOpenGL3_RenderDrawData(ImGui::GetDrawData());
        glfwSwapBuffers(g_window);
    }

    if (app.texture) glDeleteTextures(1, &app.texture);
    if (app.tileTexture) glDeleteTextures(1, &app.tileTexture);

    ImGui_ImplOpenGL3_Shutdown();
    ImGui_ImplGlfw_Shutdown();
    ImGui::DestroyContext();
    glfwDestroyWindow(g_window);
    glfwTerminate();
    return 0;
}

}  // namespace hm
