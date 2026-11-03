#pragma once

#include <string>

#include "maps.hpp"
#include "render.hpp"
#include "rom.hpp"

namespace hm {

// Metadata + terrain event list for one map, as pretty-printed JSON.
std::string buildMapJson(const Rom& rom, const MapTable& table, int mapId, const std::string& name,
                         const ScriptInfo& scripts);

}  // namespace hm
