#include "prelude.h"
#include "gbaio.h"
#undef EC

extern const i16 gHalfwidthGlyphIndex[256];
extern const i16 gFullwidthGlyphIndex[7850];
extern u8 D_087515A8[];
extern u8 D_08752E7C[];
extern u8 D_08118D00[];
void sub_080D30CC(void *, i32, void *);
i32 func_080D0558(i32);

i32 func_080D05AC(void *dest, i32 charId) {
    i32 kind, glyphIndex, sjisIndex;
    void *copyGlyph;
    copyGlyph = (void *)(MEM_IWRAM + 0x714);
    kind = 0;
    glyphIndex = -1;
    if (charId == 0x81CD) {
        sub_080D30CC(D_08118D00, (i32)dest, copyGlyph);
        return 2;
    }
    if (charId > 0) {
        if (charId <= 255) {
            glyphIndex = gHalfwidthGlyphIndex[charId];
            kind = 1;
        } else if (charId <= 65535) {
            sjisIndex = func_080D0558(charId);
            if (sjisIndex >= 0) {
                glyphIndex = gFullwidthGlyphIndex[sjisIndex];
                kind = 2;
            }
        }
    }
    if (dest) {
        void *copyFullwidth = (void *)(MEM_IWRAM + 0x714);
        void *copyHalf = (void *)(MEM_IWRAM + 0x85C);
        if (glyphIndex >= 0) {
            if (kind != 1) {
                sub_080D30CC(D_08752E7C + glyphIndex * 24, (i32)dest, copyFullwidth);
            } else {
                sub_080D30CC(D_087515A8 + glyphIndex * 12, (i32)dest, copyHalf);
            }
        } else {
            memset(dest, 0, 128);
        }
    }
    return glyphIndex >= 0 ? kind : 0;
}

