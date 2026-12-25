/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_Run func_08004588
#define DiaryMenu_SceneRun func_08004C24
// 0x08004C24 —— 场景节点转移（cn_fill_011 第 16 函数），中文版
// 来源：美版 src/sub_08004C20.c（美版 0x08004C20，60B 同长）
// DiaryScene 虚表 0x080E4EA8：+0x08 析构函数 0x08004BF4，
// +0x0C 为本函数。SceneMain 通过 Run() 调用本函数，后者运行
// 0x08004588 的菜单循环并转交返回的场景切换命令。
// 下一组从 0x08004C60 开始：虚表 0x080E4EC8 的 +0x08 为
// 0x08004C6C（析构），+0x0C 为 0x08004C80（新游戏档案创建）。
// ROM 中这两个 Thumb 函数指针分别为 0x08004C6D 和 0x08004C81。
#include "prelude.h"
#undef EC
#define EC

EC void DiaryMenu_Run(void *, void *);

typedef struct Transfer3760 { void **from; void *value; } Transfer3760;

static inline void *take3760(Transfer3760 *t)
{
    void *v = t->value;
    *t->from = 0;
    return v;
}

EC void ** DiaryMenu_SceneRun(void **dest, void **src)
{
    void *tmp;
    void *v;
    Transfer3760 t;
    void **vt;

    DiaryMenu_Run(&tmp, src[1]);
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
