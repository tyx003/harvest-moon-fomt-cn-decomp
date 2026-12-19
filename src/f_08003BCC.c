// 0x08003BCC —— 声音任务停止（cn_fill_011 第 3 函数），中文版
// 来源：美版 src/sub_08003BC8.c（美版 0x08003BC8，116B 同长）
// 与 0x08003B58 同形，StopSoundEffect->func_08009380
#include "prelude.h"
#undef EC
#define EC

typedef struct Obj { i32 a; i32 b; void *vptr; void *m; } Obj;

extern void * func_08008920(void *);
extern void * func_08008948(void *);
EC void func_08009308(void *, void *);
EC void func_08009380(void *, i32, i32, i32);
EC void func_080087D0(void *);
EC void func_080094C0(void *, i32);
extern void *vtable_unk_080E5B80[];

static inline void Obj_ctor(Obj *this_, void *p) {
    this_->a = 0;
    this_->b = 0;
    this_->vptr = vtable_unk_080E5B80;
    func_08009308(&this_->m, p);
}

EC void func_08003BCC(void *obj) {
    u16 v;
    u16 *pv = &v;
    Obj o;
    i32 *q;
    u8 *w;
    i32 x;
    w = func_08008920(obj);
    v = 0x3F;
    *(u16 *)(w + 0x50) = 0x3F;
    Obj_ctor(&o, func_08008920(obj));
    { i32 id = 0x889; func_08009380(&o.m, id, 1, 1); }
    q = func_08008948(obj);
    ((void (*)(void *, void *))(*(void **)((u8 *)q[2] + 0x10)))(q, &o);
    while ((x = o.a, (-x | x) < 0)) {
        func_080087D0(obj);
    }
    func_080094C0(&o, 2);
}
