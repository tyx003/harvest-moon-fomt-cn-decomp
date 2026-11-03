#include "rom.hpp"

#include <cstdio>
#include <cstring>

#include "util.hpp"

namespace hm {
namespace {

inline uint32_t rotl(uint32_t value, int bits) {
    return (value << bits) | (value >> (32 - bits));
}

}  // namespace

bool Rom::save(const std::string& path, std::string& error) const {
    if (data_.empty()) {
        error = "ROM 为空";
        return false;
    }
    std::string backup = path + ".bak";
    if (copyFile(path, backup, error)) {
        // best effort: a missing backup must not block the save
    }
    if (!writeFile(path, data_.data(), data_.size(), error)) return false;
    return true;
}

std::string sha1Hex(const uint8_t* data, size_t size) {
    uint32_t h0 = 0x67452301, h1 = 0xEFCDAB89, h2 = 0x98BADCFE, h3 = 0x10325476, h4 = 0xC3D2E1F0;

    uint64_t bitLength = static_cast<uint64_t>(size) * 8;
    size_t padded = ((size + 8) / 64 + 1) * 64;
    std::vector<uint8_t> buffer(padded, 0);
    std::memcpy(buffer.data(), data, size);
    buffer[size] = 0x80;
    for (int i = 0; i < 8; ++i) {
        buffer[padded - 1 - i] = static_cast<uint8_t>((bitLength >> (8 * i)) & 0xFF);
    }

    for (size_t chunk = 0; chunk < padded; chunk += 64) {
        uint32_t w[80];
        for (int i = 0; i < 16; ++i) {
            const uint8_t* p = &buffer[chunk + i * 4];
            w[i] = (static_cast<uint32_t>(p[0]) << 24) | (static_cast<uint32_t>(p[1]) << 16) |
                   (static_cast<uint32_t>(p[2]) << 8) | p[3];
        }
        for (int i = 16; i < 80; ++i) {
            w[i] = rotl(w[i - 3] ^ w[i - 8] ^ w[i - 14] ^ w[i - 16], 1);
        }

        uint32_t a = h0, b = h1, c = h2, d = h3, e = h4;
        for (int i = 0; i < 80; ++i) {
            uint32_t f, k;
            if (i < 20) {
                f = (b & c) | ((~b) & d);
                k = 0x5A827999;
            } else if (i < 40) {
                f = b ^ c ^ d;
                k = 0x6ED9EBA1;
            } else if (i < 60) {
                f = (b & c) | (b & d) | (c & d);
                k = 0x8F1BBCDC;
            } else {
                f = b ^ c ^ d;
                k = 0xCA62C1D6;
            }
            uint32_t temp = rotl(a, 5) + f + e + k + w[i];
            e = d;
            d = c;
            c = rotl(b, 30);
            b = a;
            a = temp;
        }
        h0 += a;
        h1 += b;
        h2 += c;
        h3 += d;
        h4 += e;
    }

    uint32_t digest[5] = {h0, h1, h2, h3, h4};
    char out[41];
    for (int i = 0; i < 5; ++i) {
        std::snprintf(out + i * 8, 9, "%08x", digest[i]);
    }
    return std::string(out, 40);
}

bool Rom::load(const std::string& path, std::string& error) {
    if (!readFile(path, data_, error)) {
        return false;
    }

    path_ = path;
    size_t slash = path.find_last_of("/\\");
    fileName_ = slash == std::string::npos ? path : path.substr(slash + 1);
    sha1_ = sha1Hex(data_.data(), data_.size());

    title_.clear();
    if (data_.size() >= 0xAC) {
        for (size_t i = 0xA0; i < 0xA0 + 12; ++i) {
            char c = static_cast<char>(data_[i]);
            if (c >= 0x20 && c < 0x7F) title_.push_back(c);
        }
        while (!title_.empty() && title_.back() == ' ') title_.pop_back();
    }
    return true;
}

std::string Rom::addrFor(uint32_t addr) const {
    char buffer[32];
    std::snprintf(buffer, sizeof(buffer), "0x%08X", addr);
    return buffer;
}

}  // namespace hm
