// 0x08003C40 —— 对话框窗口转发（cn_fill_011 第 4 函数），中文版
// 来源：美版 src/sub_08003C3C.c（美版 0x08003C3C，88B 同长）
// 映射：GetSceneInput->func_080088E4, GetSceneResQueue->func_08008928,
//   GetDisplayRegs->func_08008920, GetSceneTaskQueue->func_08008948,
//   GetSceneEvents->func_08008954, UpdateDialogWindow->func_08050AC8
#include "prelude.h"
#undef EC
#define EC

extern i32 func_080088E4(void *);
extern i32 func_08008928(void *);
extern i32 func_08008920(void *);
extern i32 func_08008948(void *);
extern i32 func_08008954(void *);
EC void func_08050AC8(void *, i32, i32, i32, i32, i32, void *);

EC void func_08003C40(void *p)
{
    i32 a, b, c, d2;
    a = func_080088E4(p);
    b = func_08008928(p);
    c = func_08008920(p);
    d2 = func_08008948(p);
    {
        i32 e = func_08008954(p);
        void *x = (u8 *)p + 16;
        void *y = (u8 *)p + 20;
        func_08050AC8(x, a, b, c, d2, e, y);
    }
}
