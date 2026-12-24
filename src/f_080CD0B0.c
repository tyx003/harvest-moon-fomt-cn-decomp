/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#include "prelude.h"
#undef EC

i32 func_08050AC0(void **arg0);
i32 func_08050AC8(void **p, i32 a, i32 b, i32 c, i32 d, i32 e, void *f);
i32 SceneContext_GetInput(void *arg0);
i32 SceneContext_GetDisplayRegs(void *arg0);
i32 SceneContext_GetResourceQueue(void *arg0);
i32 SceneContext_GetTaskQueue(void *arg0);
i32 SceneContext_GetEvents(void *arg0);
void func_080CBD9C(void *arg0, void *arg1);

void func_080CD0B0(void *arg0) {
    void **p80;
    i32 v88F0, v8934, v892C, v8954, v8960;
    void *p, *q, *p0C;
    p80 = (void **)(arg0 + 0x80);
    *(i32 *)(arg0 + 0x84) = func_08050AC0(p80);
    v88F0 = SceneContext_GetInput(arg0);
    v8934 = SceneContext_GetResourceQueue(arg0);
    v892C = SceneContext_GetDisplayRegs(arg0);
    v8954 = SceneContext_GetTaskQueue(arg0);
    v8960 = SceneContext_GetEvents(arg0);
    p0C = arg0 + 0x0C;
    *(i32 *)(arg0 + 0x88) = func_08050AC8(p80, v88F0, v8934, v892C, v8954, v8960, p0C);
    p = *(void **)(arg0 + 0x78);
    if (p) {
        void **vt = *(void ***)(p + 0x210);
        ((void (*)(void *))vt[3])(p);
    }
    q = *(void **)(arg0 + 0x7C);
    if (q) {
        func_080CBD9C(q, (void *)SceneContext_GetResourceQueue(arg0));
    }
}
