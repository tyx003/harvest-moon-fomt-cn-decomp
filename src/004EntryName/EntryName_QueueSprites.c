/* HMcn semantic names: generated ABI aliases */
#define EntryName_QueueSprites func_08006734
#define SceneContext_GetResourceQueue func_08008928
// 0x08006734 —— 名牌描画入队（cn_fill_011 第 39 函数），中文版
// 来源：美版 src/sub_0800686C.c（美版 0x0800686C，116B 同长）
// 偏移 -0xC0：0x463C->0x457C, 0x4608->0x4548, 0x460C->0x454C, 0x4614->0x4554
#include "prelude.h"
#undef EC
#define EC

extern u8 * SceneContext_GetResourceQueue(u8 *);

static inline void append(u8 *b, u32 *p, u8 *base)
{
    u32 n;
    u8 *e;
    n = *b;
    if (n <= 127) {
        e = b + (n * 8 + 4);
        *(u32 *)e = *p;
        *(u16 *)(e + 4) = *(u16 *)(base + 0x454C);
        *b = n + 1;
    }
}

EC void EntryName_QueueSprites(u8 *arg0)
{
    if (*(i32 *)(arg0 + 0x457C) == 0)
        append(SceneContext_GetResourceQueue(arg0), (u32 *)(arg0 + 0x4548), arg0);
    append(SceneContext_GetResourceQueue(arg0), (u32 *)(arg0 + 0x4554), arg0 + 12);
}
