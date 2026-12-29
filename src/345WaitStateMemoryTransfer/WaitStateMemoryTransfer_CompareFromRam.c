#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 a; } Reg16;

extern void func_080D2FF8(u8 *a, u8 *b, i32 n);

i32 func_080D3028(i32 a, i32 b, i32 c) {
    u16 buf[0x60];
    u16 *src;
    u16 *dst;
    u16 n;
    u32 p;
    u32 v;

    v = ((Reg16 *)&REG_WAITCNT)->a;
    v &= 0xFFFC;
    v |= 3;
    ((Reg16 *)&REG_WAITCNT)->a = v;
    src = (u16 *)((u32)func_080D2FF8 + 1);
    src = (u16 *)((u32)src - ((u32)src & 1));
    dst = buf;
    n = (((u32)func_080D3028 + 1) - ((u32)func_080D2FF8 + 1)) / 2;
    goto test;
body:
    *dst++ = *src++;
    n--;
test:
    if (n != 0) goto body;
    p = (u32)buf - (u32)dst + (u32)dst;
    p += 1;
    return ((i32 (*)(i32, i32, i32))p)(a, b, c);
}
