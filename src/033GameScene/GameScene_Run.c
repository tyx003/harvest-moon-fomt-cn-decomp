/* HMcn semantic names: generated ABI aliases */
#define SceneContext_AuxiliaryContainerConstruct func_08008988
#define SceneContext_AuxiliaryContainerDestroy func_08008A70
#define SceneController_Construct func_08011DA4
#define GameScene_Run sub_08010060
// 0x801002c + 0xA4  —— 场景对象创建/销毁（美版 0x08010060）
// 移植自美版 harvest-moon-fomt-decomp: sub_08010060.c（美版地址 = CN + 0x34）
// 改动：common.h -> prelude.h、s32/s16/s8 -> i32/i16/i8、
//       美版调用符号 -> 中文版地址（见文件内注释）、数据指针 0x080E5C44 -> 0x080E5038。

#include "prelude.h"

typedef struct {
    void *volatile slot;
    u32 b, c;
} Pl10060;

typedef struct {
    u32 hdr;
    void *volatile p;
    Pl10060 pl;
} Own10060;

typedef struct {
    void **ptr;
    u32 flag;
} Rec10060;

void SceneContext_AuxiliaryContainerConstruct(Own10060 *);
void SceneContext_AuxiliaryContainerDestroy(Own10060 *, i32);
void *func_080005D4(u32);
void *SceneController_Construct(void *, void *, Pl10060 *);
void func_0800082C(void * volatile *);
void func_080D30CC(void *, i32, void *);

void **GameScene_Run(void **out, u8 *arg1)
{
    Own10060 own;
    Rec10060 rec;
    Rec10060 *rp;
    Pl10060 *tp;
    void *result;
    void *old;
    void * volatile *q;
    void *tmp2;
    void *tmp3;
    void *tmp4;

    SceneContext_AuxiliaryContainerConstruct(&own);
    own.p = 0;
    if (arg1[0x364] != 0) {
        tp = &own.pl;
        own.pl.slot = 0;
    } else {
        tp = &own.pl;
        own.pl.slot = (void *)1;
    }
    do{result = SceneController_Construct(func_080005D4(8), *(void **)(arg1 + 4), tp);}while(0);
    old = own.p;
    q = (void * volatile *)tp;
    if (result != old && old != 0)
        func_080D30CC(old, 3, (*(void ***)old)[2]);
    own.p = result;
    { void *t = own.p;
    own.p = 0;
    own.pl.slot = t; }
    func_0800082C(q);
    own.pl.slot = 0;
    rp = &rec;
    rec.ptr = (void **)q;
    rp->flag = 0;
    *q = 0;
    *out = 0;
    tmp3 = own.pl.slot;
    if (tmp3 != 0)
        func_080D30CC(tmp3, 3, (*(void ***)tmp3)[2]);
    tmp4 = own.p;
    if (tmp4 != 0)
        func_080D30CC(tmp4, 3, (*(void ***)tmp4)[2]);
    SceneContext_AuxiliaryContainerDestroy(&own, 2);
    return out;
}
