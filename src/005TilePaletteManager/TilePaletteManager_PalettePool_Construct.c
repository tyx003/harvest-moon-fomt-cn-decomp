/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
// 0x08007130 —— EnsureHandlePoolAllocated（美版 src/EnsureHandlePoolAllocated.c，US 0x0800713C，CN -0xC）
// 0x03000404 持有 hardware 句柄池单例（0x54 字节）；未分配则 __builtin_new 分配并
// 由 func_080D6550(buf,0x10,0)（美版 sub_080D6DE4）初始化 vt，各字段清零后引用计数 +1。
// 结构布局见 f_080071D0.cc 的 Unk_hardware_03000404（vt=unk_00, buf=unk_04, f44=unk_44,
// f48=unk_48, f4c=unk_4C, f50/f51=unk_50/51）。
#include "prelude.h"
#undef EC
#define EC

EC void * func_080D6550(void *, i32, i32);
EC void * __builtin_new(u32);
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

EC i32 TilePaletteManager_PalettePool_Construct(i32 arg0)
{
    Work0713C **pp = (Work0713C **)gUnk_03000404;
    Work0713C *old = *pp;
    Work0713C *p;

    if (old == NULL) {
        p = __builtin_new(0x54);
        p->vt = func_080D6550(p->buf, 0x10, 0);
        p->f44 = (i32)old;
        p->f48 = (i32)old;
        p->f4c = (i32)old;
        p->f50 = 0;
        p->f51 = 0;
        p->f44 = (i32)old;
        *pp = p;
    }
    (*pp)->f4c = (*pp)->f4c + 1;
    return arg0;
}
