/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileConfirmRun func_08005168
#define EntryName_ProfileConfirmSceneRun func_080058D4
// 0x080058D4 —— 窗口节点转移（cn_fill_011 第 29 函数），中文版
// 来源：美版 src/sub_08005A14.c（美版 0x08005A14，60B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void EntryName_ProfileConfirmRun(void *, void *);

typedef struct Transfer3760 { void **from; void *value; } Transfer3760;

static inline void *take3760(Transfer3760 *t)
{
    void *v = t->value;
    *t->from = 0;
    return v;
}

EC void ** EntryName_ProfileConfirmSceneRun(void **dest, void **src)
{
    void *tmp;
    void *v;
    Transfer3760 t;
    void **vt;

    EntryName_ProfileConfirmRun(&tmp, src[1]);
    v = tmp;
    t.from = &tmp;
    t.value = v;
    *dest = take3760(&t);
    if (tmp != 0) {
        vt = *(void ***)tmp;
        ((void (*)(void *, u32))vt[2])(tmp, 3);
    }
    return dest;
}
