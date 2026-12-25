/* HMcn semantic names: generated ABI aliases */
#define EntryName_LayoutStatusCounter func_080067A8
// 0x080067A8 —— 状态数字读数布局（cn_fill_011 第 40 函数），中文版
// 来源：美版 src/sub_080068E0.c（美版 0x080068E0，296B；CN 300B +4）
// CN 真实代码差（按 ROM 精读重建，非美版原样）：
//   1. 首读数：CN = obj[0x4550]*16 + 0x90（US 为 *8 + 0x90）；
//   2. then 分支：CN 0x454B = (x&0x3F)|0x40、0x4549 = x&0x3F
//      （US 为 0x460B 平与、0x4609 = |0x80——标志位与字节对调）；
//   3. 偏移 -0xC0 全表。
#include "prelude.h"
#undef EC
#define EC

typedef struct {
    u16 v : 9;
    u16 pad : 7;
} Bit9;

EC void EntryName_LayoutStatusCounter(u8 *obj)
{
    u8 count;
    u8 v;

    {
        i32 t = *(u8 *)(obj + 0x4550) * 16 + 0x90;
        ((Bit9 *)(obj + 0x4556))->v = t;
    }
    *(u8 *)(obj + 0x4554) = 8;
    if (*(i8 *)(obj + 0x4545) <= 5) {
        {
            i32 t = *(i8 *)(obj + 0x4544) * 16;
            ((Bit9 *)(obj + 0x454A))->v = t;
        }
        {
            i32 t = *(i8 *)(obj + 0x4545) * 16 + 0x20;
            *(u8 *)(obj + 0x4548) = t;
        }
        *(u8 *)(obj + 0x454B) = (*(u8 *)(obj + 0x454B) & 0x3F) | 0x40;
        *(u8 *)(obj + 0x4549) = *(u8 *)(obj + 0x4549) & 0x3F;
    } else {
        count = 0;
        v = *(u8 *)(obj + 0x4544);
        while (v > 4) {
            v -= 5;
            count++;
        }
        {
            i32 t = count * 0x50 + 0x18;
            ((Bit9 *)(obj + 0x454A))->v = t;
        }
        *(u8 *)(obj + 0x4548) = 0x88;
        *(u8 *)(obj + 0x454B) = (*(u8 *)(obj + 0x454B) & 0x3F) | 0x80;
        *(u8 *)(obj + 0x4549) = (*(u8 *)(obj + 0x4549) & 0x3F) | 0x40;
    }
}
