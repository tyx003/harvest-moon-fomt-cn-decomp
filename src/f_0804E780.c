#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 func_0804E3D4(u32 a, void *b, u32 c, void *d, u32 e, i32 f, i32 g);

void func_0804E780(u32 self, void *arg1, u32 offset, void *arg3, u8 *chars, i32 arg5, i32 arg6) {
    u32 limit;
    u32 acc;
    u8 c;
    limit = (self << 16) >> 13;
    acc = 0;
    c = *chars;
    while (c != 0 && offset < limit) {
        acc |= c;
        switch (func_0804E3D4(self, arg1, offset, arg3, acc, arg5, arg6)) {
        case 1:
            acc = 0;
            offset += 8;
            break;
        case 2:
            acc = 0;
            offset += 0x10;
            break;
        case 0:
            break;
        default:
            return;
        }
        chars++;
        c = *chars;
        acc <<= 8;
    }
}
