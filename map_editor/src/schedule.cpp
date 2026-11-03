#include "schedule.hpp"

#include <cstdio>

namespace hm {
namespace {

bool isSchedulePointer(uint32_t address) {
    return address >= 0x080F1200u && address <= 0x080F4000u;
}

bool isValidVariant(const Rom& rom, uint32_t address) {
    if (!isSchedulePointer(address)) return false;
    if (address + 8 > kRomBase + rom.size()) return false;
    size_t offset = address - kRomBase;
    uint32_t count = rom.u32(offset);
    uint32_t entries = rom.u32(offset + 4);
    if (count < 1 || count > 64) return false;
    if (entries < 0x080F1300u || entries > 0x080F3400u) return false;
    return true;
}

}  // namespace

std::string scheduleTimeLabel(uint16_t minutes) {
    int total = static_cast<int>(minutes) + 6 * 60;
    char buffer[16];
    std::snprintf(buffer, sizeof(buffer), "%02d:%02d", (total / 60) % 24, total % 60);
    return buffer;
}

bool readScheduleScript(const Rom& rom, uint32_t address, ScheduleScript& script) {
    script = ScheduleScript{};
    if (address < kRomBase || address + 12 > kRomBase + rom.size()) return false;
    size_t offset = address - kRomBase;
    uint32_t points = rom.u32(offset);
    script.address = address;
    script.pointCount = rom.u16(offset + 4);
    script.x = rom.u16(offset + 6);
    script.y = rom.u16(offset + 8);
    script.flagsA = rom.u8(offset + 10);
    script.flagsB = rom.u8(offset + 11);
    if (script.pointCount > 64) script.pointCount = 0;
    for (int i = 0; i < script.pointCount; ++i) {
        uint32_t at = points + static_cast<uint32_t>(i) * 4;
        if (at < kRomBase || at + 4 > kRomBase + rom.size()) break;
        size_t pointOffset = at - kRomBase;
        SchedulePoint point;
        point.time = rom.u16(pointOffset);
        point.coord = rom.u16(pointOffset + 2);
        point.isY = rom.u8(pointOffset + 3) != 0;
        script.points.push_back(point);
    }
    return true;
}

std::vector<ScheduleGroup> parseSchedules(const Rom& rom) {
    std::vector<ScheduleGroup> groups;
    for (uint32_t address = 0x080F0000u; address < 0x080F3400u; address += 4) {
        if (address + 12 > kRomBase + rom.size()) break;
        size_t offset = address - kRomBase;
        uint32_t fn = rom.u32(offset);
        uint32_t array = rom.u32(offset + 8);
        if (fn < 0x08000000u || fn > 0x080D0000u) continue;
        if (!isSchedulePointer(array)) continue;

        int slots = 0;
        int real = 0;
        while (slots < 32) {
            uint32_t slotAddress = array - kRomBase + static_cast<size_t>(slots) * 4;
            if (slotAddress + 4 > rom.size()) break;
            uint32_t pointer = rom.u32(slotAddress);
            if (pointer == 0) {
                ++slots;
                continue;
            }
            if (!isValidVariant(rom, pointer)) break;
            ++real;
            ++slots;
        }
        if (real < 1) continue;

        ScheduleGroup group;
        group.header = address;
        group.fn = fn;
        group.array = array;
        group.slotCount = slots;
        for (int i = 0; i < slots; ++i) {
            ScheduleVariant variant;
            uint32_t pointer = rom.u32(array - kRomBase + static_cast<size_t>(i) * 4);
            if (pointer != 0 && isValidVariant(rom, pointer)) {
                variant.address = pointer;
                variant.present = true;
                size_t variantOffset = pointer - kRomBase;
                uint32_t count = rom.u32(variantOffset);
                uint32_t entries = rom.u32(variantOffset + 4);
                if (count > 64) count = 64;
                for (uint32_t k = 0; k < count; ++k) {
                    uint32_t at = entries + k * 8;
                    if (at < kRomBase || at + 8 > kRomBase + rom.size()) break;
                    size_t entryOffset = at - kRomBase;
                    ScheduleEntry entry;
                    entry.time = rom.u16(entryOffset);
                    entry.script = rom.u32(entryOffset + 4);
                    variant.entries.push_back(entry);
                }
            }
            group.variants.push_back(variant);
        }
        groups.push_back(group);
    }
    return groups;
}

std::string renderSchedulesText(const Rom& rom, const std::vector<ScheduleGroup>& groups) {
    std::string out;
    char line[256];
    auto add = [&out](const std::string& text) {
        if (!out.empty()) out += static_cast<char>(10);
        out += text;
    };
    add("# 角色日程（ActorSchedule）完整导出");
    add("");
    std::snprintf(line, sizeof(line), "共 %zu 组，每组一个函数指针 + 一个日程指针数组。",
                  groups.size());
    add(line);
    add("时间 = 从早上 6:00 起的分钟数。");
    add("");
    for (size_t g = 0; g < groups.size(); ++g) {
        const ScheduleGroup& group = groups[g];
        std::snprintf(line, sizeof(line), "## 组 %zu  header=0x%X  fn=0x%X  数组=0x%X  %d 项", g,
                      group.header, group.fn, group.array, group.slotCount);
        add(line);
        for (size_t i = 0; i < group.variants.size(); ++i) {
            const ScheduleVariant& variant = group.variants[i];
            if (!variant.present) {
                std::snprintf(line, sizeof(line), "  - 变体 %zu: 无", i);
                add(line);
                continue;
            }
            std::snprintf(line, sizeof(line), "  - 变体 %zu: 0x%X  %zu 条", i, variant.address,
                          variant.entries.size());
            add(line);
            for (const ScheduleEntry& entry : variant.entries) {
                ScheduleScript script;
                uint16_t x = 0;
                uint16_t y = 0;
                uint16_t pointCount = 0;
                if (readScheduleScript(rom, entry.script, script)) {
                    x = script.x;
                    y = script.y;
                    pointCount = script.pointCount;
                }
                std::snprintf(line, sizeof(line), "      %s  pos(%u, %u)  script=0x%X  points=%u",
                              scheduleTimeLabel(entry.time).c_str(), x, y, entry.script, pointCount);
                add(line);
            }
        }
        add("");
    }
    while (!out.empty() && out.back() == static_cast<char>(10)) out.pop_back();
    out += static_cast<char>(10);
    return out;
}

}  // namespace hm
