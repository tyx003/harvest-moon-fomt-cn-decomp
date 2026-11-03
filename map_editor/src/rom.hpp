#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace hm {

std::string sha1Hex(const uint8_t* data, size_t size);

inline constexpr uint32_t kRomBase = 0x08000000;

class Rom {
public:
    bool load(const std::string& path, std::string& error);

    // Writable access for in-place patching (stage 6 event editor).
    uint8_t* mutableData() { return data_.data(); }

    // Writes data_ back to `path` (a .bak copy of the previous file is kept).
    bool save(const std::string& path, std::string& error) const;

    const uint8_t* data() const { return data_.data(); }
    size_t size() const { return data_.size(); }
    bool empty() const { return data_.empty(); }

    uint8_t u8(size_t offset) const { return data_[offset]; }

    uint16_t u16(size_t offset) const {
        return static_cast<uint16_t>(data_[offset] | (data_[offset + 1] << 8));
    }

    uint32_t u32(size_t offset) const {
        return static_cast<uint32_t>(data_[offset]) | (static_cast<uint32_t>(data_[offset + 1]) << 8) |
               (static_cast<uint32_t>(data_[offset + 2]) << 16) |
               (static_cast<uint32_t>(data_[offset + 3]) << 24);
    }

    // True when [addr, addr+n) lies inside the addressable ROM window.
    bool rangeOk(uint32_t addr, size_t n) const {
        if (addr < kRomBase || addr >= kRomBase + data_.size()) return false;
        size_t offset = addr - kRomBase;
        return offset + n <= data_.size();
    }

    uint32_t u32at(uint32_t addr) const { return u32(addr - kRomBase); }
    uint16_t u16at(uint32_t addr) const { return u16(addr - kRomBase); }
    uint8_t u8at(uint32_t addr) const { return u8(addr - kRomBase); }

    std::string addrFor(uint32_t addr) const;

    const std::string& path() const { return path_; }
    const std::string& fileName() const { return fileName_; }
    const std::string& sha1() const { return sha1_; }
    const std::string& title() const { return title_; }  // 12-byte GBA header title, trimmed

private:
    std::string path_;
    std::string fileName_;
    std::string sha1_;
    std::string title_;
    std::vector<uint8_t> data_;
};

}  // namespace hm
