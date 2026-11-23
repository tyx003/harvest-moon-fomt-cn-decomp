// 0x0800717C —— AddRef（美版同位置小函数 US 0x08007188，CN -0xC）
// hardware 句柄池单例引用计数 +1。
#include "prelude.h"
#undef EC
#define EC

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

EC void func_0800717C(void)
{
    Work0713C **pp = (Work0713C **)gUnk_03000404;

    (*pp)->f4c = (*pp)->f4c + 1;
}
