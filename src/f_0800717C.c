// 0x0800717C —— AddRef（US 0x08007188，CN -0xC）。
// 寄存器钉桩解（DSHworkspace p19d8）：pool 常量→r1、单例指针→r2、
// 计数值复用 r1 —— 各临时量 register asm("rN") 钉到 ROM 实际寄存器，
// 嵌套块控制存活期。曾试：表达式形状 ×8、声明排列 ×120、独立/合并 TU、
// agbcc+agbcp、未用 this/args、GCSE 桶 bump ×32、预留 r0 式钉桩——均 r0 起点差 5B。
// 注意：f4c 字段位于 +0x4C（RefCounted 用 pad[0x4C] 表达）。
#include "prelude.h"
#include "gbaio.h"
#undef EC
#define EC

typedef struct {
    u8 pad[0x4C];
    u32 f4c;
} RefCounted;

EC void func_0800717C(void)
{
    register RefCounted *h asm("r2");
    {
        register RefCounted **pp asm("r1");
        pp = (RefCounted **)(MEM_IWRAM + 0x404);
        h = *pp;
    }
    {
        register u32 v asm("r1");
        v = h->f4c + 1;
        h->f4c = v;
    }
}
