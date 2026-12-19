#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_0804EEEC (matched), with its names changed by decompdecomp */
u8 func_08050CD8(void *arg0) {
    u8 v;
    u8 r;

    v = *(u8 *)((u8 *)arg0 + 4);
    r = v;
    if (v != 0) {
        r = 1;
    }
    return (r + v) - v;
}
