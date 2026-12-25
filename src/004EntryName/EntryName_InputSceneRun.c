/* HMcn semantic names: generated ABI aliases */
#define EntryName_InputRun func_08005A3C
#define EntryName_InputSceneRun func_080070DC
// 0x080070DC —— 名牌场景转移（cn_fill_011 第 49 函数），中文版
// 来源：美版 src/sub_080070E8.c（美版 0x080070E8，60B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void EntryName_InputRun(void *, void *);

typedef struct Transfer3760 { void **from; void *value; } Transfer3760;

static inline void *take3760(Transfer3760 *t)
{
    void *v = t->value;
    *t->from = 0;
    return v;
}

EC void ** EntryName_InputSceneRun(void **dest, void **src)
{
    void *tmp;
    void *v;
    Transfer3760 t;
    void **vt;

    EntryName_InputRun(&tmp, src[1]);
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
