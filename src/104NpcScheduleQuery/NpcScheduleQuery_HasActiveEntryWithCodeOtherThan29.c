#define NpcScheduleQuery_HasActiveEntryWithCodeOtherThan29 func_080349F8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 count; u16 pad; u8 *data; } Entry34;
typedef struct { u8 pad[0xA]; u16 v:10; u16 r:6; } Stat34;

i32 func_080D30C8(void *, i32);
i32 func_080D7684(void *, void *, i32 *, i32, i32);
extern u32 D_080F221C[];

u32 NpcScheduleQuery_HasActiveEntryWithCodeOtherThan29(void *arg0, u16 *arg1)
{
    u32 w;
    i32 t;
    i32 key;
    u8 *entry;
    u8 *base;
    u8 *res;
    u32 k;
    Entry34 *e;
    Stat34 *st;

    entry = *(u8 **)(D_080F221C[2] + func_080D30C8(arg0, D_080F221C[0]) * 4);
    if (entry == NULL)
        return 0;

    w = *arg1;
    t = ((w << 0x1B) >> 0x1B) - 6;
    if (t < 0)
        t += 0x18;
    key = t * 0x3C + ((w << 0x15) >> 0x1A);

    e = (Entry34 *)entry;
    base = e->data;
    res = (u8 *)func_080D7684(base, base + e->count * 8, &key, 0, 0);
    k = (u32)((res - base) >> 3) - 1;
    if (k >= e->count)
        return 0;
    st = *(Stat34 **)(e->data + k * 8 + 4);
    if (st == NULL)
        return 0;
    {u32 value;value=st->v;value^=29;return ((0-value)|value)>>31;}
}
