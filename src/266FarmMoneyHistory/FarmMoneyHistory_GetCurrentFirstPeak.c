#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Select the larger word by address, preserving the selected value's final load. */
static inline const u32 *SelectLargerValue(const u32 *a, const u32 *b)
{
    if (*a >= *b) return a;
    return b;
}

u32 func_0809AA94(void *a)
{
    u32 *p = (u32 *)a;
    u32 *q;
    p += 2;
    p = (u32 *)((u8 *)p + ((*p - 1) * 8 + 4));
    q = (u32 *)((u8 *)a + 0x120);
    return *SelectLargerValue(q, p);
}
