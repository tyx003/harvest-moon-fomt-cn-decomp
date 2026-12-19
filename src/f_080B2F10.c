#include "prelude.h"
#undef EC

void func_080B2F10(u8 *p) {
    i32 i;
    for (i = 0; i <= 4; i++) {
        if (p[0x8E0] == *(u8 *)(0x0810737B + i)) {
            *(i32 *)(p + 0x884) = i;
            return;
        }
    }
    *(i32 *)(p + 0x884) = 5;
}

i32 UpdateSceneFrame(void *);
i16 *GetDisplayRegs();
i32 MusicPlaySongById(void *, i32);
i32 UpdateSceneSprites(void *);

void func_080B1768(u8 *p);

void func_080B03A4(u8 *p);
