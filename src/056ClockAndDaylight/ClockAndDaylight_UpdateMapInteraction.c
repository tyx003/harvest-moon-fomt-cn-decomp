/* HMcn semantic names: generated ABI aliases */
#define ClockAndDaylight_UpdateMapInteraction func_08019924
#include "prelude.h"

void *sub_080D3960(void **,i32,i32);
i32 sub_080D395C(void *,i32);
void sub_08016F74(void *p);

i32 sub_0800C090(void *);
void sub_080A638C(void *);
void sub_0801DB6C(void *);
u8 sub_0800E06C(void *);
u8 sub_0800DF68(u8 *);
void __7ArticleUi(u8 *, i32);
i32 sub_0800BC04(void *, i32, void *);
i32 sub_0801DE68(void *arg, i32 arg1);

void *GetMapHeader(void *);
void sub_0801A150(void *, i32, i32, i32);
void ClockAndDaylight_UpdateMapInteraction(void *p) {
    void *obj = *(void **)((u8 *)p + 4);
    void **table = *(void ***)((u8 *)obj + 0x90);
    void *a2 = *(void **)((u8 *)p + 0x1048);
    u8 n = *(u8 *)((u8 *)p + 0x104C);
    ((void (*)(void *, void *, u8, i32))table[5])(obj, a2, n, 0x1E - n);
    if (*(u8 *)(GetMapHeader(*(void **)(*(void **)((u8 *)p + 4) + 4)) + 0x24) == 0) {
        u32 w = **(u32 **)((u8 *)p + 0x1040);
        sub_0801A150(p, (w << 11) >> 27, (w << 5) >> 26, 1);
    }
}

typedef struct { i16 a, b, c, d; } Rect;
Rect MakeRectAroundPosition(i16 *p);
