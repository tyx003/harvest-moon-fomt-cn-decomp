#pragma once

#include <cstdint>
#include <string>
#include <vector>

#include "rom.hpp"

namespace hm {

// ActorSchedule (stage 5, section 10): 10 groups, each with a variant array.
struct SchedulePoint {
    uint16_t time = 0;   // relative time when this waypoint must be reached
    uint16_t coord = 0;  // x or y value
    bool isY = false;
};

struct ScheduleScript {
    uint32_t address = 0;
    uint16_t pointCount = 0;
    uint16_t x = 0;
    uint16_t y = 0;
    uint8_t flagsA = 0;
    uint8_t flagsB = 0;
    std::vector<SchedulePoint> points;
};

struct ScheduleEntry {
    uint16_t time = 0;    // minutes after 06:00
    uint32_t script = 0;  // ScriptHeader address
};

struct ScheduleVariant {
    uint32_t address = 0;
    bool present = false;
    std::vector<ScheduleEntry> entries;
};

struct ScheduleGroup {
    uint32_t header = 0;
    uint32_t fn = 0;
    uint32_t array = 0;
    int slotCount = 0;
    std::vector<ScheduleVariant> variants;
};

std::vector<ScheduleGroup> parseSchedules(const Rom& rom);
bool readScheduleScript(const Rom& rom, uint32_t address, ScheduleScript& script);

// Reproduces analysis/schedules.txt byte for byte.
std::string renderSchedulesText(const Rom& rom, const std::vector<ScheduleGroup>& groups);

// "06:00" style label for an entry time (minutes after 06:00).
std::string scheduleTimeLabel(uint16_t minutes);

}  // namespace hm
