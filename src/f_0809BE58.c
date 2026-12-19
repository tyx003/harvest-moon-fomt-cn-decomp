#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0809BE58(u8 *arg0, i32 arg1) {
    u8 *p = arg0;
    u8 *q;
    if (p[arg1] != 0) {
        if (arg1 == 0 || arg1 == 3) {
            q = p;
            q = q + 0xC;
            q = q + arg1;
            *q = 0;
        }
    }
}
