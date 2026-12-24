/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_UpdateTextWindow func_08003C40
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
//UpdateTextWindow
//每帧把场景的输入、资源、显示、任务队列和事件转给文本窗口更新
#include "prelude.h"
#undef EC
#define EC

extern i32 SceneContext_GetInput(void *);
extern i32 SceneContext_GetResourceQueue(void *);
extern i32 SceneContext_GetDisplayRegs(void *);
extern i32 SceneContext_GetTaskQueue(void *);
extern i32 SceneContext_GetEvents(void *);
EC void func_08050AC8(void *, i32, i32, i32, i32, i32, void *);

EC void DiaryMenu_UpdateTextWindow(void *p)
{
    i32 a, b, c, d2;
    a = SceneContext_GetInput(p);
    b = SceneContext_GetResourceQueue(p);
    c = SceneContext_GetDisplayRegs(p);
    d2 = SceneContext_GetTaskQueue(p);
    {
        i32 e = SceneContext_GetEvents(p);
        void *x = (u8 *)p + 16;
        void *y = (u8 *)p + 20;
        func_08050AC8(x, a, b, c, d2, e, y);
    }
}
