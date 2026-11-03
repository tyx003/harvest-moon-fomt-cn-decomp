#include "popuri.hpp"

#include "popuri_pack.inc"

#include <cstring>

namespace popuri {
namespace {

constexpr uint32_t kMaxDecompressed = 0x40000;
// Valid streams stop exactly at the expected size; anything beyond is corrupt.
// The slack only exists so we can report an "overflew" error instead of dying.
constexpr size_t kOverrunSlack = 0x1000;

class BitReader {
public:
    BitReader(const uint8_t* data, size_t size, size_t offset)
        : data_(data), size_(size), offset_(offset), start_(offset) {}

    uint32_t read(int numBits) {
        uint32_t value = numBits == 0 ? 0u : (word_ >> (32 - numBits));
        bits_ -= numBits;
        if (bits_ < 0) {
            uint32_t newWord = nextWord();
            word_ = static_cast<uint32_t>(newWord << (-bits_));
            bits_ += 32;
            return value | (newWord >> bits_);
        }
        word_ = static_cast<uint32_t>(word_ << numBits);
        return value;
    }

    bool overran() const { return overran_; }

    // bytes of the bit stream consumed so far (excluding the 4-byte header)
    size_t consumed() const { return offset_ - start_; }

private:
    uint32_t nextWord() {
        uint32_t value = 0;
        for (int i = 0; i < 4; ++i) {
            if (offset_ + static_cast<size_t>(i) < size_) {
                value |= static_cast<uint32_t>(data_[offset_ + i]) << (8 * i);
            } else {
                overran_ = true;
            }
        }
        offset_ += 4;
        return value;
    }

    const uint8_t* data_;
    size_t size_;
    size_t offset_;
    size_t start_ = 0;
    uint32_t word_ = 0;
    int bits_ = 0;
    bool overran_ = false;
};

// Same tree layout the Python reference uses: node = low16 child0 | high16 child1,
// leaves are flagged with 0x80000000 and carry the decoded value.
bool buildHuffmanTree(BitReader& read, int bits, std::vector<uint32_t>& tree) {
    tree.clear();
    tree.push_back(0xFFFFFFFFu);

    uint32_t currentPath = 0;
    long totalCount = 0;

    for (int pathBits = 0; pathBits < bits * 2; ++pathBits) {
        uint32_t count = read.read(bits);
        totalCount += static_cast<long>(count);
        if (totalCount > (1L << bits)) {
            return false;
        }
        currentPath <<= 1;

        for (uint32_t j = 0; j < count; ++j) {
            uint32_t node = 0;  // root

            for (int p = 0; p < pathBits; ++p) {
                if (node >= tree.size()) return false;  // corrupt tree from garbage input
                uint32_t huffBit = (currentPath >> (pathBits - p)) & 1u;
                uint32_t shift = huffBit * 16;
                uint32_t child = (tree[node] >> shift) & 0xFFFFu;
                if (child == 0xFFFFu) {
                    child = static_cast<uint32_t>(tree.size());
                    tree.push_back(0xFFFFFFFFu);
                    tree[node] = (tree[node] & ~(0xFFFFu << shift)) | (child << shift);
                } else if (child >= tree.size()) {
                    return false;
                }
                node = child;
            }
            if (node >= tree.size() || tree.size() > 0xFFFFu) return false;

            uint32_t huffBit = currentPath & 1u;
            uint32_t shift = huffBit * 16;
            uint32_t leaf = static_cast<uint32_t>(tree.size());
            tree.push_back(0x80000000u | read.read(bits));
            tree[node] = (tree[node] & ~(0xFFFFu << shift)) | (leaf << shift);
            currentPath += 1;
        }
    }

    for (uint32_t node : tree) {
        if ((node & 0xFFFF0000u) == 0xFFFF0000u || (node & 0x0000FFFFu) == 0x0000FFFFu) {
            return false;
        }
    }
    return true;
}

bool huffmanDecode(BitReader& read, const std::vector<uint32_t>& tree, uint32_t& value) {
    uint32_t node = 0;
    for (int guard = 0; guard < 4096; ++guard) {
        if (tree[node] & 0x80000000u) {
            value = tree[node] & 0x7FFFFFFu;
            return true;
        }
        uint32_t huffBit = read.read(1);
        node = (tree[node] >> (huffBit * 16)) & 0xFFFFu;
        if (node >= tree.size()) {
            return false;
        }
    }
    return false;
}

// Reads "atoms" (bytes) either raw or through a Huffman tree.
class AtomReader {
public:
    virtual ~AtomReader() = default;
    virtual bool readByte(uint8_t& out) = 0;
};

class RawReader : public AtomReader {
public:
    explicit RawReader(BitReader& read) : read_(read) {}
    bool readByte(uint8_t& out) override {
        out = static_cast<uint8_t>(read_.read(8));
        return true;
    }

private:
    BitReader& read_;
};

class HuffReader {
public:
    HuffReader(BitReader& read, int bits) : read_(read), bits_(bits) {}

    bool init() { return buildHuffmanTree(read_, bits_, tree_); }

    uint32_t readSymbol() {
        uint32_t value = 0;
        ok_ = ok_ && huffmanDecode(read_, tree_, value);
        return value;
    }

    bool ok() const { return ok_; }

private:
    BitReader& read_;
    int bits_;
    std::vector<uint32_t> tree_;
    bool ok_ = true;
};

class Huff4Reader : public AtomReader {
public:
    explicit Huff4Reader(BitReader& read) : huff_(read, 4) {}
    bool init() { return huff_.init(); }
    bool ok() const { return huff_.ok(); }
    bool readByte(uint8_t& out) override {
        uint32_t hi = huff_.readSymbol();
        uint32_t lo = huff_.readSymbol();
        out = static_cast<uint8_t>((hi << 4) | lo);
        return huff_.ok();
    }

private:
    HuffReader huff_;
};

class Huff8Reader : public AtomReader {
public:
    explicit Huff8Reader(BitReader& read) : huff_(read, 8) {}
    bool init() { return huff_.init(); }
    bool ok() const { return huff_.ok(); }
    bool readByte(uint8_t& out) override {
        out = static_cast<uint8_t>(huff_.readSymbol());
        return huff_.ok();
    }

private:
    HuffReader huff_;
};

struct Stream {
    explicit Stream(size_t expectedSize) : expected(expectedSize) { out.reserve(expectedSize); }

    size_t expected;
    std::vector<uint8_t> out;
    bool overrun = false;
    bool failed = false;
    std::string ladder;

    bool complete() const { return out.size() >= expected; }

    bool room(size_t count) {
        if (out.size() + count > expected + kOverrunSlack) {
            overrun = true;
            return false;
        }
        return true;
    }

    void putLiteral(uint8_t value) {
        if (!room(1)) return;
        out.push_back(value);
    }

    void putLookup(uint32_t distance, uint32_t length) {
        if (distance == 0 || distance > out.size() || !room(length)) {
            failed = true;
            return;
        }
        for (uint32_t i = 0; i < length; ++i) {
            uint8_t value = out[out.size() - distance];
            out.push_back(value);
        }
    }

    void putRun(uint8_t value, uint32_t length) {
        if (!room(length)) return;
        out.insert(out.end(), length, value);
    }
};

struct LookupFormat {
    uint32_t startOffset = 0;
    uint32_t distanceBits = 0;
    uint32_t readDistance(BitReader& read) const {
        return startOffset + read.read(static_cast<int>(distanceBits));
    }
};

bool decodeLadder(BitReader& read, int numEntries, std::vector<LookupFormat>& out) {
    uint32_t offset = 1;
    out.clear();
    for (int i = 0; i < numEntries; ++i) {
        uint32_t bits = read.read(4) + 1;
        out.push_back(LookupFormat{offset, bits});
        offset += 1u << bits;
    }
    return true;
}

bool readVli(BitReader& read, int bitsPerAtom, uint32_t& result) {
    result = 0;
    for (int guard = 0; guard < 64; ++guard) {
        uint32_t atom = read.read(bitsPerAtom);
        result = (result << (bitsPerAtom - 1)) + (atom >> 1);
        if ((atom & 1) == 0) {
            return true;
        }
    }
    return false;
}

bool lzss0(BitReader& read, AtomReader& atoms, Stream& stream) {
    std::vector<LookupFormat> ladder;
    decodeLadder(read, 2, ladder);
    stream.ladder = std::to_string(ladder[0].distanceBits) + std::to_string(ladder[1].distanceBits);

    while (!stream.complete()) {
        uint32_t method = read.read(2);
        if (method == 2) {
            uint32_t size = 1 + read.read(6);
            for (uint32_t i = 0; i < size; ++i) {
                uint8_t value = 0;
                if (!atoms.readByte(value)) return false;
                stream.putLiteral(value);
            }
        } else if (method == 3) {
            uint32_t size = 2 + read.read(6);
            uint8_t value = static_cast<uint8_t>(read.read(8));
            stream.putRun(value, size);
        } else {
            uint32_t distance = ladder[method].readDistance(read);
            uint32_t size = 3 + read.read(6);
            if (distance > stream.out.size()) return false;
            stream.putLookup(distance, size);
        }
        if (stream.failed || stream.overrun) return false;
    }
    return true;
}

bool lzss1(BitReader& read, AtomReader& atoms, Stream& stream) {
    std::vector<LookupFormat> ladder;
    decodeLadder(read, 4, ladder);
    for (auto& e : ladder) stream.ladder += std::to_string(e.distanceBits);

    while (!stream.complete()) {
        if (read.read(1) == 0) {
            uint8_t value = 0;
            if (!atoms.readByte(value)) return false;
            stream.putLiteral(value);
        } else {
            uint32_t idx = read.read(2);
            uint32_t distance = ladder[idx].readDistance(read);
            uint32_t size = 3 + read.read(4);
            if (distance > stream.out.size()) return false;
            stream.putLookup(distance, size);
        }
        if (stream.failed || stream.overrun) return false;
    }
    return true;
}

bool lzss2(BitReader& read, AtomReader& atoms, Stream& stream) {
    std::vector<LookupFormat> ladder;
    decodeLadder(read, 7, ladder);
    for (auto& e : ladder) stream.ladder += std::to_string(e.distanceBits);

    while (!stream.complete()) {
        if (read.read(1) == 0) {
            uint8_t value = 0;
            if (!atoms.readByte(value)) return false;
            stream.putLiteral(value);
        } else {
            uint32_t idx = read.read(3);
            if (idx < 7) {
                uint32_t distance = ladder[idx].readDistance(read);
                uint32_t size = 3 + read.read(4);
                if (distance > stream.out.size()) return false;
                stream.putLookup(distance, size);
            } else {
                uint32_t count = 0;
                if (!readVli(read, 4, count)) return false;
                if (read.read(1) == 0) {
                    for (uint32_t i = 0; i < count + 1; ++i) {
                        uint8_t value = 0;
                        if (!atoms.readByte(value)) return false;
                        stream.putLiteral(value);
                    }
                } else {
                    uint32_t idx2 = read.read(3);
                    if (idx2 == 7) return false;
                    uint32_t distance = ladder[idx2].readDistance(read);
                    uint32_t size = read.read(4) + (count << 4) + 3;
                    if (distance > stream.out.size()) return false;
                    stream.putLookup(distance, size);
                }
            }
        }
        if (stream.failed || stream.overrun) return false;
    }
    return true;
}

bool lzss3(BitReader& read, AtomReader& atoms, Stream& stream) {
    std::vector<LookupFormat> ladder;
    decodeLadder(read, 3, ladder);
    for (auto& e : ladder) stream.ladder += std::to_string(e.distanceBits);

    while (!stream.complete()) {
        if (read.read(1) == 0) {
            for (int i = 0; i < 2; ++i) {
                uint8_t value = 0;
                if (!atoms.readByte(value)) return false;
                stream.putLiteral(value);
            }
        } else {
            uint32_t idx = read.read(2);
            if (idx < 3) {
                uint32_t distance = ladder[idx].readDistance(read);
                uint32_t size = 2 + read.read(3);
                if (distance * 2 > stream.out.size()) return false;
                stream.putLookup(distance * 2, size * 2);
            } else {
                uint32_t count = 0;
                if (!readVli(read, 3, count)) return false;
                if (read.read(1) == 0) {
                    for (uint32_t i = 0; i < count + 1; ++i) {
                        for (int k = 0; k < 2; ++k) {
                            uint8_t value = 0;
                            if (!atoms.readByte(value)) return false;
                            stream.putLiteral(value);
                        }
                    }
                } else {
                    uint32_t idx2 = read.read(2);
                    if (idx2 == 3) return false;
                    uint32_t distance = ladder[idx2].readDistance(read);
                    uint32_t size = read.read(3) + (count << 3) + 2;
                    if (distance * 2 > stream.out.size()) return false;
                    stream.putLookup(distance * 2, size * 2);
                }
            }
        }
        if (stream.failed || stream.overrun) return false;
    }
    return true;
}

bool lzss4(BitReader& read, AtomReader& atoms, Stream& stream) {
    while (!stream.complete()) {
        uint8_t value = 0;
        if (!atoms.readByte(value)) return false;
        stream.putLiteral(value);
        if (stream.overrun) return false;
    }
    return true;
}

void diff0(std::vector<uint8_t>&) {}

void diff1(std::vector<uint8_t>& data) {
    uint32_t accumulator = 0;
    for (auto& byte : data) {
        uint32_t lo = byte & 0xF;
        uint32_t hi = (byte >> 4) & 0xF;
        accumulator = (hi + accumulator) & 0xF;
        hi = accumulator;
        accumulator = (lo + accumulator) & 0xF;
        lo = accumulator;
        byte = static_cast<uint8_t>(lo | (hi << 4));
    }
}

void diff2(std::vector<uint8_t>& data) {
    uint32_t accumulator = 0;
    for (auto& byte : data) {
        accumulator = (byte + accumulator) & 0xFF;
        byte = static_cast<uint8_t>(accumulator);
    }
}

void diff3(std::vector<uint8_t>& data) {
    uint32_t accumulator = 0;
    for (size_t i = 0; i + 1 < data.size(); i += 2) {
        uint32_t value = data[i] | (data[i + 1] << 8);
        value = (value + accumulator) & 0xFFFF;
        accumulator = value;
        data[i] = static_cast<uint8_t>(value & 0xFF);
        data[i + 1] = static_cast<uint8_t>((value >> 8) & 0xFF);
    }
}

void diff4(std::vector<uint8_t>& data) {
    uint32_t evenAccumulator = 0;
    uint32_t oddAccumulator = 0;
    for (size_t i = 0; i + 1 < data.size(); i += 2) {
        uint32_t even = data[i];
        uint32_t odd = data[i + 1];
        evenAccumulator = (even + evenAccumulator) & 0xFF;
        even = evenAccumulator;
        oddAccumulator = (odd + oddAccumulator) & 0xFF;
        odd = oddAccumulator;
        data[i] = static_cast<uint8_t>(even);
        data[i + 1] = static_cast<uint8_t>(odd);
    }
}

}  // namespace

bool looksCompressed(const uint8_t* rom, size_t romSize, size_t offset) {
    if (offset + 4 > romSize) return false;
    uint32_t head = rom[offset] | (rom[offset + 1] << 8) | (rom[offset + 2] << 16) |
                    (static_cast<uint32_t>(rom[offset + 3]) << 24);
    return (head & 0xFF) == 0x70 && (head >> 8) <= kMaxDecompressed;
}

Result unpack(const uint8_t* rom, size_t romSize, size_t offset) {
    Result result;
    if (offset + 4 > romSize) {
        result.error = "offset out of range";
        return result;
    }

    uint32_t head = rom[offset] | (rom[offset + 1] << 8) | (rom[offset + 2] << 16) |
                    (static_cast<uint32_t>(rom[offset + 3]) << 24);

    if ((head & 0xFF) != 0x70 || (head >> 8) > kMaxDecompressed) {
        result.error = "invalid popuri header";
        return result;
    }

    const uint32_t expectedSize = head >> 8;
    BitReader read(rom, romSize, offset + 4);

    uint32_t formatSpec = read.read(8);
    uint32_t lzssFormat = formatSpec & 7;
    uint32_t atomFormat = (formatSpec >> 3) & 3;
    uint32_t diffFormat = (formatSpec >> 5) & 7;

    if (atomFormat > 2 || lzssFormat > 4 || diffFormat > 4) {
        result.error = "invalid header";
        return result;
    }

    RawReader raw(read);
    Huff4Reader huff4(read);
    Huff8Reader huff8(read);
    AtomReader* atoms = &raw;

    if (atomFormat == 1) {
        if (!huff4.init()) {
            result.error = "invalid or corrupt Huffman tree";
            return result;
        }
        atoms = &huff4;
    } else if (atomFormat == 2) {
        if (!huff8.init()) {
            result.error = "invalid or corrupt Huffman tree";
            return result;
        }
        atoms = &huff8;
    }

    Stream stream(expectedSize);

    bool ok = false;
    switch (lzssFormat) {
        case 0: ok = lzss0(read, *atoms, stream); break;
        case 1: ok = lzss1(read, *atoms, stream); break;
        case 2: ok = lzss2(read, *atoms, stream); break;
        case 3: ok = lzss3(read, *atoms, stream); break;
        case 4: ok = lzss4(read, *atoms, stream); break;
        default: ok = false; break;
    }

    if (!ok || stream.failed || stream.overrun) {
        result.error = stream.overrun ? "LZSS stream overflew" : "invalid or corrupt LZSS stream";
        return result;
    }

    if ((atomFormat == 1 && !huff4.ok()) || (atomFormat == 2 && !huff8.ok()) || read.overran()) {
        result.error = "invalid or corrupt LZSS stream";
        return result;
    }

    if (stream.out.size() != expectedSize) {
        result.error = "decompressed size mismatch";
        return result;
    }

    if ((diffFormat == 3 || diffFormat == 4) && (stream.out.size() % 2) != 0) {
        result.error = "invalid odd-sized diff stream";
        return result;
    }

    switch (diffFormat) {
        case 0: diff0(stream.out); break;
        case 1: diff1(stream.out); break;
        case 2: diff2(stream.out); break;
        case 3: diff3(stream.out); break;
        case 4: diff4(stream.out); break;
        default: break;
    }

    result.packedSize = 4 + read.consumed();
    result.format = std::to_string(atomFormat) + std::to_string(lzssFormat) + std::to_string(diffFormat);
    result.ladder = stream.ladder;
    result.data = std::move(stream.out);
    result.ok = true;
    return result;
}

Result packBinary(const std::vector<uint8_t>& data) {
    Result result;
    if (data.size() > kMaxDecompressed) {
        result.error = "block too large";
        return result;
    }
    BitWriter writer;
    // format byte: atom=0 (raw), lzss=4 (literals), diff=0
    writer.write(4u, 8);
    for (uint8_t value : data) writer.write(value, 8);
    writer.flush();

    const uint32_t head = 0x70u | (static_cast<uint32_t>(data.size()) << 8);
    result.data.reserve(4 + writer.bytes.size());
    for (int i = 0; i < 4; ++i) {
        result.data.push_back(static_cast<uint8_t>((head >> (8 * i)) & 0xFF));
    }
    result.data.insert(result.data.end(), writer.bytes.begin(), writer.bytes.end());
    result.format = "041";
    result.ok = true;
    return result;
}

Result pack(const std::vector<uint8_t>& data) {
    Result packed = packBinary(data);
    if (!packed.ok) return packed;

    const Result check = unpack(packed.data.data(), packed.data.size(), 0);
    if (!check.ok) {
        packed.ok = false;
        packed.error = "self check failed: " + check.error;
        return packed;
    }
    if (check.data != data) {
        packed.ok = false;
        packed.error = "self check mismatch";
        return packed;
    }
    return packed;
}

}  // namespace popuri
