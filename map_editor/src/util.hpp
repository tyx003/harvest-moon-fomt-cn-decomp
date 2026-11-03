#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace hm {

// UTF-8 aware file helpers (Windows paths may contain non-ASCII characters).
bool readFile(const std::string& path, std::vector<uint8_t>& out, std::string& error);
bool writeFile(const std::string& path, const void* data, size_t size, std::string& error);
bool copyFile(const std::string& from, const std::string& to, std::string& error);
bool fileExists(const std::string& path);

// Writes an RGBA8 buffer as PNG (deflate via zlib).
bool writePng(const std::string& path, const uint8_t* rgba, int width, int height,
              std::string& error);

// Minimal flat JSON object helpers: {"0": "name", "5": "town"}
std::string jsonEscape(const std::string& text);
bool parseFlatStringMap(const std::string& text, std::vector<std::pair<int, std::string>>& out);

}  // namespace hm
