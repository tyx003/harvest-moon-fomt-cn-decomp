#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef volatile u8 vu8;
typedef volatile u16 vu16;
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C9EE4(void) {
    u8 v;
    vu16 *p;
    vu16 *q;
    u32 x;
    u16 a;
    u16 b;
    u32 c1;
    u32 y1;
    u32 c2;
    u32 y2;
    v = *(vu8 *)&REG_VCOUNT;
    if (v == 23) goto first;
    if (v == 159) goto second;
    goto end;
first:
    q = (vu16 *)&REG_DISPSTAT;
    x = *q;
    a = x & 2;
    if (a) goto skip;
    b = 2;
    do {
        x = *q;
        a = x & b;
    } while (!a);
skip:
    REG_BG2CNT = 0x3E43;
    p = (vu16 *)&REG_DISPSTAT;
    x = *p;
    *p = x & 255;
    c1 = 0x9F << 8;
    y1 = *p;
    *p = c1 | y1;
    goto end;
second:
    REG_BG2CNT = 0x3E41;
    p = (vu16 *)&REG_DISPSTAT;
    x = *p;
    *p = x & 255;
    c2 = 0xB8 << 5;
    y2 = *p;
    *p = c2 | y2;
end:
    return;
}
