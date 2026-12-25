/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
// 0x0800718C —— Release / ~Unk_hardware_H（美版 src/sub_08007198.c，US 0x08007198，CN -0xC）
// 引用计数 -1，归零则 delete 单例并清 0x03000404；arg1&1 时额外 delete arg0。
// 注意：func_0800717C 的引用计数 +1 与本函数 -1 操作的是 f4c 字段。
#include "prelude.h"
#undef EC
#define EC

EC void func_08000608(void *);
extern u8 gUnk_03000404[];

typedef struct {
    void *vt;
    u8 buf[0x40];
    i32 f44;
    i16 f48;
    i16 f4a;
    i32 f4c;
    u8 f50;
    u8 f51;
} Work0713C;

EC void TilePaletteManager_PalettePool_Release(void *arg0, i32 arg1)
{
    Work0713C **pp = (Work0713C **)gUnk_03000404;
    Work0713C *temp_r1 = *pp;
    i32 temp_r4 = temp_r1->f4c - 1;

    temp_r1->f4c = temp_r4;
    if (temp_r4 == 0) {
        if (temp_r1 != NULL) {
            func_08000608(temp_r1);
        }
        *pp = NULL;
    }
    if (1 & arg1) {
        func_08000608(arg0);
    }
}
