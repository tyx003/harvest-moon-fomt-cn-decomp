#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u8 func_0809DA64(u8 *arg0) {
    u8 f = arg0[0x624];
    u8 n = ((u32)f << 30) >> 31;
    if (f << 29 < 0) n += 1;
    if (f << 28 < 0) n += 1;
    if (f << 27 < 0) n += 1;
    if (f << 26 < 0) n += 1;
    if (f << 25 < 0) n += 1;
    if (f >> 7) n += 1;
    f = (u8)arg0[0x625];
    if (f << 31 != 0) n += 1;
    if (f << 30 < 0) n += 1;
    return n;
}
