// Popuri writer — emits a literal-only stream (lzss4 + raw atoms + no diff).
// The result is larger than the original block but always valid, which is what a
// map editor needs: relocate the block and repoint the map table.

namespace popuri {

class BitWriter {
public:
    void write(uint32_t value, int count) {
        for (int i = count - 1; i >= 0; --i) {
            bits_ = (bits_ << 1) | ((value >> i) & 1u);
            if (++filled_ == 32) flushWord();
        }
    }

    void flush() { flushWord(); }

    std::vector<uint8_t> bytes;

private:
    void flushWord() {
        if (filled_ == 0) return;
        uint32_t word = bits_ << (32 - filled_);
        for (int b = 0; b < 4; ++b) {
            bytes.push_back(static_cast<uint8_t>((word >> (8 * b)) & 0xFF));
        }
        bits_ = 0;
        filled_ = 0;
    }

    uint32_t bits_ = 0;
    int filled_ = 0;
};

}  // namespace popuri
