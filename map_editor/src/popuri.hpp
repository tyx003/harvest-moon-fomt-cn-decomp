// Popuri decompressor — C++17 port of ref/fomt/tools/scripts/decompress.py
// Format: 4-byte header (0x70 magic | decompressed size << 8), then a bit stream
// consumed from the MSB of each little-endian 32-bit word.
#pragma once

#include <cstddef>
#include <cstdint>
#include <string>
#include <vector>

namespace popuri {

struct Result {
    bool ok = false;
    std::string error;
    std::vector<uint8_t> data;
    size_t packedSize = 0;  // bytes the stream actually occupies (header included)
    std::string format;  // "<atom><lzss><diff>", e.g. "041"
    std::string ladder;  // distance-bit ladder, for debugging
};

// Returns true if the 4 bytes at `offset` look like a popuri header.
bool looksCompressed(const uint8_t* rom, size_t romSize, size_t offset);

// Decompress the block starting at `offset` (file offset, not a GBA address).
Result unpack(const uint8_t* rom, size_t romSize, size_t offset);

// Compresses `data` into a literal-only popuri stream (lzss4, raw atoms, no diff).
// Bigger than the original but always valid, so the caller can relocate the block
// and repoint whatever refers to it.
Result packBinary(const std::vector<uint8_t>& data);

// Same, but the block is also decompressed again to prove the stream is readable.
Result pack(const std::vector<uint8_t>& data);

}  // namespace popuri
