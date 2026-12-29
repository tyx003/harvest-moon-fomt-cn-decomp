#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_0809AA50(void *p, u32 i) {
    u8 *base = (u8 *)p + 8;
    u32 count = *(u32 *)((u8 *)p + 8);
    u32 t;

    if (i < count) {
        t = i + 1;
        return base + ((count - t) * 8 + 4);
    }

    return (u8 *)p + 0xC;
}

void *func_0809AA70(void *p, u32 i);
