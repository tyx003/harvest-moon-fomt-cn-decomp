#include "util.hpp"

#include <cctype>
#include <cstdio>
#include <cstring>
#include <filesystem>
#include <fstream>

#include <zlib.h>

namespace hm {

bool readFile(const std::string& path, std::vector<uint8_t>& out, std::string& error) {
    std::error_code ec;
    std::filesystem::path fsPath = std::filesystem::u8path(path);
    if (!std::filesystem::is_regular_file(fsPath, ec)) {
        error = "not a file: " + path;
        return false;
    }
    std::ifstream stream(fsPath, std::ios::binary);
    if (!stream) {
        error = "cannot open " + path;
        return false;
    }
    stream.seekg(0, std::ios::end);
    std::streamoff length = stream.tellg();
    stream.seekg(0, std::ios::beg);
    if (length <= 0) {
        error = "empty file " + path;
        return false;
    }
    out.resize(static_cast<size_t>(length));
    stream.read(reinterpret_cast<char*>(out.data()), length);
    if (!stream) {
        error = "short read on " + path;
        return false;
    }
    return true;
}

bool copyFile(const std::string& from, const std::string& to, std::string& error) {
    std::vector<uint8_t> bytes;
    if (!readFile(from, bytes, error)) return false;
    return writeFile(to, bytes.data(), bytes.size(), error);
}

bool writeFile(const std::string& path, const void* data, size_t size, std::string& error) {
    std::filesystem::path fsPath = std::filesystem::u8path(path);
    std::ofstream stream(fsPath, std::ios::binary | std::ios::trunc);
    if (!stream) {
        error = "cannot write " + path;
        return false;
    }
    stream.write(static_cast<const char*>(data), static_cast<std::streamsize>(size));
    if (!stream) {
        error = "short write on " + path;
        return false;
    }
    return true;
}

bool fileExists(const std::string& path) {
    std::error_code ec;
    return std::filesystem::is_regular_file(std::filesystem::u8path(path), ec);
}

namespace {

void appendU32(std::vector<uint8_t>& out, uint32_t value) {
    out.push_back(static_cast<uint8_t>(value >> 24));
    out.push_back(static_cast<uint8_t>((value >> 16) & 0xFF));
    out.push_back(static_cast<uint8_t>((value >> 8) & 0xFF));
    out.push_back(static_cast<uint8_t>(value & 0xFF));
}

void appendChunk(std::vector<uint8_t>& out, const char type[4], const std::vector<uint8_t>& data) {
    appendU32(out, static_cast<uint32_t>(data.size()));
    size_t start = out.size();
    out.insert(out.end(), type, type + 4);
    out.insert(out.end(), data.begin(), data.end());
    uint32_t crc = static_cast<uint32_t>(crc32(0, out.data() + start, static_cast<uInt>(out.size() - start)));
    appendU32(out, crc);
}

}  // namespace

bool writePng(const std::string& path, const uint8_t* rgba, int width, int height,
              std::string& error) {
    if (width <= 0 || height <= 0) {
        error = "empty image";
        return false;
    }

    const size_t stride = static_cast<size_t>(width) * 4;
    std::vector<uint8_t> raw((stride + 1) * static_cast<size_t>(height));
    for (int y = 0; y < height; ++y) {
        uint8_t* row = raw.data() + static_cast<size_t>(y) * (stride + 1);
        row[0] = 0;  // filter: none
        std::memcpy(row + 1, rgba + static_cast<size_t>(y) * stride, stride);
    }

    uLongf compressedSize = compressBound(static_cast<uLong>(raw.size()));
    std::vector<uint8_t> compressed(compressedSize);
    if (compress2(compressed.data(), &compressedSize, raw.data(), static_cast<uLong>(raw.size()), 6) !=
        Z_OK) {
        error = "deflate failed";
        return false;
    }
    compressed.resize(compressedSize);

    std::vector<uint8_t> png = {0x89, 'P', 'N', 'G', 0x0D, 0x0A, 0x1A, 0x0A};

    std::vector<uint8_t> ihdr;
    appendU32(ihdr, static_cast<uint32_t>(width));
    appendU32(ihdr, static_cast<uint32_t>(height));
    ihdr.push_back(8);  // bit depth
    ihdr.push_back(6);  // colour type: RGBA
    ihdr.push_back(0);  // compression
    ihdr.push_back(0);  // filter
    ihdr.push_back(0);  // interlace
    appendChunk(png, "IHDR", ihdr);
    appendChunk(png, "IDAT", compressed);
    appendChunk(png, "IEND", {});

    return writeFile(path, png.data(), png.size(), error);
}

std::string jsonEscape(const std::string& text) {
    std::string out;
    for (unsigned char c : text) {
        switch (c) {
            case '"': out += "\\\""; break;
            case '\\': out += "\\\\"; break;
            case '\n': out += "\\n"; break;
            case '\r': out += "\\r"; break;
            case '\t': out += "\\t"; break;
            default:
                if (c < 0x20) {
                    char buffer[8];
                    std::snprintf(buffer, sizeof(buffer), "\\u%04x", c);
                    out += buffer;
                } else {
                    out.push_back(static_cast<char>(c));
                }
        }
    }
    return out;
}

bool parseFlatStringMap(const std::string& text, std::vector<std::pair<int, std::string>>& out) {
    size_t i = 0;
    auto skipSpace = [&]() {
        while (i < text.size() && std::isspace(static_cast<unsigned char>(text[i]))) ++i;
    };
    auto parseString = [&](std::string& value) {
        if (i >= text.size() || text[i] != '"') return false;
        ++i;
        value.clear();
        while (i < text.size() && text[i] != '"') {
            char c = text[i++];
            if (c == '\\' && i < text.size()) {
                char escape = text[i++];
                switch (escape) {
                    case 'n': value.push_back('\n'); break;
                    case 't': value.push_back('\t'); break;
                    case 'r': value.push_back('\r'); break;
                    case 'u': {
                        if (i + 4 <= text.size()) {
                            unsigned code = 0;
                            for (int k = 0; k < 4; ++k) {
                                char h = text[i + k];
                                code <<= 4;
                                if (h >= '0' && h <= '9') code |= static_cast<unsigned>(h - '0');
                                else if (h >= 'a' && h <= 'f') code |= static_cast<unsigned>(h - 'a' + 10);
                                else if (h >= 'A' && h <= 'F') code |= static_cast<unsigned>(h - 'A' + 10);
                            }
                            i += 4;
                            if (code < 0x80) {
                                value.push_back(static_cast<char>(code));
                            } else if (code < 0x800) {
                                value.push_back(static_cast<char>(0xC0 | (code >> 6)));
                                value.push_back(static_cast<char>(0x80 | (code & 0x3F)));
                            } else {
                                value.push_back(static_cast<char>(0xE0 | (code >> 12)));
                                value.push_back(static_cast<char>(0x80 | ((code >> 6) & 0x3F)));
                                value.push_back(static_cast<char>(0x80 | (code & 0x3F)));
                            }
                        }
                        break;
                    }
                    default: value.push_back(escape); break;
                }
            } else {
                value.push_back(c);
            }
        }
        if (i >= text.size()) return false;
        ++i;
        return true;
    };

    skipSpace();
    if (i >= text.size() || text[i] != '{') return false;
    ++i;
    skipSpace();
    if (i < text.size() && text[i] == '}') return true;

    while (i < text.size()) {
        skipSpace();
        std::string key;
        if (!parseString(key)) return false;
        skipSpace();
        if (i >= text.size() || text[i] != ':') return false;
        ++i;
        skipSpace();
        std::string value;
        if (!parseString(value)) return false;
        int id = -1;
        try {
            id = std::stoi(key);
        } catch (...) {
            id = -1;
        }
        if (id >= 0) out.emplace_back(id, value);
        skipSpace();
        if (i < text.size() && text[i] == ',') {
            ++i;
            continue;
        }
        break;
    }
    return true;
}

}  // namespace hm
