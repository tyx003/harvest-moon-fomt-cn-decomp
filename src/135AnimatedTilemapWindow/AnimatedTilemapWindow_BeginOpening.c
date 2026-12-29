/* HMcn semantic names: generated ABI aliases */
#define IntrusiveTaskList_Append func_08009948
#include "prelude.h"

#define AnimatedTilemapWindow_BeginOpening func_0803BA8C
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 IntrusiveTaskList_Append(void *, void *);

void AnimatedTilemapWindow_BeginOpening(u8 *p) {
    i32 t;
    u32 c;
    i32 v;
    u8 *q;
    i32 m;
    i32 u;
    u32 d;
    i32 w;
    i32 mask;
    i32 c2;

    t = p[0xB] >> 7;
    c = p[0xC];
    v = ((c & 0x7F) << 1) | t;
    if (v == 0) {
        m = ((u32)(*(u16 *)(p + 0xA)) << 0x11) >> 0x18;
        q = p + 0x10;
        if (m != 1) {
            IntrusiveTaskList_Append(q, p + 0x2C);
        }
        IntrusiveTaskList_Append(q, p + 0x44);
        p[0xD] = v;
    }
    u = p[0xB] >> 7;
    d = p[0xC];
    w = ((d & 0x7F) << 1) | u;
    if (w >= 0) {
        if (w <= 2) {
            p[0xB] |= 0x80;
            c2 = *(volatile u8 *)(p + 0xC);
            mask = ~0x7F;
            p[0xC] = c2 & mask;
        }
    }
}
