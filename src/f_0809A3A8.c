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

i32 func_0809A50C(u8 *arg0);

i32 func_0809A460(u8 *arg0);

typedef struct __attribute__((packed)) {
    u16 c:12;
    i8 e:1;
} Bits;

typedef struct {
    u16 a;
    u16 b[8];
    Bits bits;
} Rec;

void func_0809A3A8(u8 *arg0, u8 *arg1, i32 arg2) {
    Rec *src = (Rec *)(arg0 + arg2 * 0x14);
    Rec *dst = (Rec *)arg1;
    dst->a = src->a;
    dst->bits.c = src->bits.c;
    dst->bits.e = src->bits.e;
    {
        u8 *s = (u8 *)src + 2;
        u8 *d = (u8 *)dst + 2;
        i32 i = 7;
        do {
            *(u16 *)d = *(u16 *)s;
            s += 2;
            d += 2;
            i--;
        } while (i >= 0);
    }
}
