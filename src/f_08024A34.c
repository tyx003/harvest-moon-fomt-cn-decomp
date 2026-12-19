#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D30C8(void *, i32);

i32 func_08024A34(void *p) {
    i32 c;
    if ((func_080D30C8(p, *(i32 *)((u8 *)*(void **)((u8 *)p + 0x14) + 0x28)) << 0x18) == 0) {
        c = *(u8 *)((u8 *)p + 0x3C);
        switch (c) {
        case 0x24 ... 0x2A:
            return 1;
        }
    }
    return 0;
}
