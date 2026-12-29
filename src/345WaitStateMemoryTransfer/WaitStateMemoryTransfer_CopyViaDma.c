#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D2FB8(u8 *src, u8 *dst, u32 n)
{
    u16 v = *(u16 *)&REG_WAITCNT;
    v = (v & 0xFFFC) | 3;
    *(u16 *)&REG_WAITCNT = v;
    while (n--) { *dst = *src; src++; dst++; }
}
