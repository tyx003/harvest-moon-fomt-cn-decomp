#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0809BE58(u8 *arg0, i32 arg1);

typedef struct __attribute__((packed)) {
    u16 a;
    u8 pad[0x11];
    u8 d:4;
    i8 flag:1;
} RecB;

i32 func_0809A50C(u8 *arg0) {
    u8 *base = arg0;
    i32 count = 0;
    u8 n = base[0xA06];
    if (count < n) {
        i32 i = n;
        do {
            if (*(u16 *)base <= 0xAB && ((RecB *)base)->flag < 0)
                count++;
            base += 0x14;
            i--;
        } while (i);
    }
    return count;
}

i32 func_0809A460(u8 *arg0);
