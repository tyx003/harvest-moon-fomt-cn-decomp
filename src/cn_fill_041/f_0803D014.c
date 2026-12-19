#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0803D014(void *obj, i32 idx) {
    u8 *p = *(u8 **)obj;
    u8 v = p[0x2CC];
    switch (idx) {
    case 0: v = 0; break;
    case 1: v = 1; break;
    case 2: v = 2; break;
    case 3: v = 3; break;
    case 4: v = 4; break;
    }
    if (v != p[0x2CC]) {
        p[0x2CC] = v;
        p[0x2F0] = 1;
    }
}
