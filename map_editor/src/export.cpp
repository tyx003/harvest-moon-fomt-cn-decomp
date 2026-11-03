#include "export.hpp"

#include <cstdio>

#include "util.hpp"

namespace hm {
namespace {

std::string addressText(uint32_t address) {
    char buffer[32];
    std::snprintf(buffer, sizeof(buffer), "0x%08X", address);
    return buffer;
}

}  // namespace

std::string buildMapJson(const Rom& rom, const MapTable& table, int mapId, const std::string& name,
                         const ScriptInfo& scripts) {
    std::string text = "{\n";
    text += "  \"rom\": \"" + jsonEscape(rom.fileName()) + "\",\n";
    text += "  \"sha1\": \"" + rom.sha1() + "\",\n";
    text += "  \"table\": \"" + addressText(table.base) + "\",\n";
    text += "  \"entries\": " + std::to_string(table.entries.size()) + ",\n";

    if (mapId < 0 || mapId >= static_cast<int>(table.entries.size())) {
        text += "  \"map\": null\n}\n";
        return text;
    }

    const MapEntry& entry = table.entries[static_cast<size_t>(mapId)];
    text += "  \"map\": {\n";
    text += "    \"id\": " + std::to_string(mapId) + ",\n";
    text += "    \"name\": \"" + jsonEscape(name) + "\",\n";
    text += "    \"width\": " + std::to_string(entry.width) + ",\n";
    text += "    \"height\": " + std::to_string(entry.height) + ",\n";
    text += "    \"tiles\": \"" + addressText(entry.tiles) + "\",\n";
    text += "    \"palette\": \"" + addressText(entry.palette) + "\",\n";
    text += "    \"palette2\": \"" + addressText(entry.palette2) + "\",\n";
    text += "    \"layer1\": \"" + addressText(entry.layer[0]) + "\",\n";
    text += "    \"layer2\": \"" + addressText(entry.layer[1]) + "\",\n";
    text += "    \"layer3\": \"" + addressText(entry.layer[2]) + "\",\n";
    text += "    \"terrainData\": \"" + addressText(entry.terrainData) + "\",\n";
    text += "    \"terrainMap\": \"" + addressText(entry.terrainMap) + "\",\n";
    text += "    \"unk24\": " + std::to_string(entry.unk24) + "\n";
    text += "  },\n";

    text += "  \"events\": [";
    bool first = true;
    for (int y = 0; y < entry.height; ++y) {
        for (int x = 0; x < entry.width; ++x) {
            TerrainInfo info = terrainAt(rom, entry, x, y);
            if (!info.hasEvent) continue;
            if (!first) text += ",";
            first = false;
            text += "\n    {\"x\": " + std::to_string(x) + ", \"y\": " + std::to_string(y) +
                    ", \"type\": \"" + (info.edgeExit ? "exit" : "door") +
                    "\", \"terrainIndex\": " + std::to_string(info.index) + ", \"attribute\": " +
                    std::to_string(info.attribute) + ", \"eventId\": " + std::to_string(info.eventId);
            if (info.eventId != 0 && scripts.found) {
                text += ", \"scriptIndex\": " + std::to_string(info.eventId / 2);
                size_t index = info.eventId / 2;
                if (index < static_cast<size_t>(scripts.count)) {
                    uint32_t address = rom.u32at(scripts.table + static_cast<uint32_t>(index) * 4);
                    if (address != 0) text += ", \"scriptAddress\": \"" + addressText(address) + "\"";
                }
            }
            text += "}";
        }
    }
    text += first ? "]\n" : "\n  ]\n";
    text += "}\n";
    return text;
}

}  // namespace hm
